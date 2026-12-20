"""Comment generation endpoints.

Two endpoints:
- ``POST /comments/game-analysis`` — stateless long-form analysis of one finished game,
                                  in one of nine voices and ten languages. Also served at
                                  the legacy path ``/comments/zapzap-analysis``.
- ``POST /comments/mvp``       — stateless MVP (Jalon 4). Accepts a full game payload
                                  inline. No groups, no memory, no budget, no rate limit
                                  beyond a basic per-IP throttle. This is what the mobile
                                  app calls before groups exist.
- ``POST /groups/me/games/{game_id}/comments``  — full version (Jalon 7) with memory,
                                  rate-limit, budget, prompt caching. Wired to authed
                                  groups. With an ``analysis`` body it is also how the
                                  app analyses a *shared* game: the game-analysis prompt,
                                  billed to the group, in the group's language.
"""

from __future__ import annotations

import hashlib
import json
import logging
import uuid

from fastapi import APIRouter, Depends, HTTPException, Query, Request, Response, status
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession
from sqlmodel import col

from app.auth import AuthContext, require_device
from app.config import get_settings
from app.db import get_session
from app.models import Comment, Game, GamePlayer, Player, Round, Score
from app.schemas.comments import (
    CommentPayload,
    CommentStyle,
    GameAnalysisPayload,
    GameAnalysisResponse,
    GenerateCommentRequest,
    MvpCommentResponse,
    MvpGamePayload,
)
from app.services.access_log import mark_refusal
from app.services.analysis import build_analysis_prompt, persona_for_group_style
from app.services.anthropic_client import calculate_cost_cents, get_anthropic_client
from app.services.budget import (
    WeeklyDecision,
    charge_budget,
    check_budget,
    check_weekly_cap,
    count_weekly_analysis,
)
from app.services.ip_rate_limiter import check_ip_rate_limit, client_ip
from app.services.llm import LLMRateLimitedError, get_llm_provider
from app.services.prompt_builder import (
    GameForPrompt,
    PastCommentSummary,
    build_system_prompt,
    build_user_message,
    compute_prompt_hash,
    compute_scores_hash,
)
from app.services.rate_limiter import check_and_increment

router = APIRouter(tags=["comments"])

# Providers do not say when their quota frees up in a form we can rely on; a minute is
# a polite floor for a client that retries.
_UPSTREAM_RETRY_AFTER_SECONDS = 60
logger = logging.getLogger(__name__)


def _enforce_ip_rate_limit(request: Request, response: Response) -> None:
    """Per-IP throttle for the unauthenticated LLM endpoints (cost-abuse guard)."""
    dec = check_ip_rate_limit(client_ip(request))
    if not dec.allowed:
        mark_refusal(request, "ip")
        response.headers["Retry-After"] = str(dec.retry_after_seconds)
        raise HTTPException(
            status.HTTP_429_TOO_MANY_REQUESTS,
            f"rate-limited at {dec.scope} scope",
            headers={"Retry-After": str(dec.retry_after_seconds)},
        )


# ---------------------------------------------------------------------------
# MVP endpoint — stateless
# ---------------------------------------------------------------------------


@router.post("/comments/mvp", response_model=MvpCommentResponse)
async def generate_mvp_comment(
    body: MvpGamePayload, request: Request, response: Response
) -> MvpCommentResponse:
    """Stateless comment generation — see .llmwiki/Api.md (milestone 4).

    No persistence, no auth. Protected only by a per-IP rate limit (cost-abuse guard)
    since it calls the paid Anthropic API without a device/group budget.
    """
    _enforce_ip_rate_limit(request, response)
    client = get_anthropic_client()
    if not client.available:
        raise HTTPException(status.HTTP_503_SERVICE_UNAVAILABLE, "Anthropic API not configured")

    game = GameForPrompt(
        name=body.game_name,
        game_type=body.game_type,
        is_lowest_score_wins=body.is_lowest_score_wins,
        players=[(p.uuid, p.name) for p in body.players],
        rounds=[(r.n, [(s.player_uuid, s.value) for s in r.scores]) for r in body.rounds],
    )
    system_blocks = build_system_prompt(body.style, body.language, past_comments=[])
    user_message = build_user_message(game)

    try:
        result = await client.generate_comment(system_blocks, user_message)
    except Exception as e:
        raise HTTPException(
            status.HTTP_502_BAD_GATEWAY, f"upstream Anthropic error: {type(e).__name__}"
        ) from e

    return MvpCommentResponse(
        content=result.content,
        model=result.model,
        tokens_in=result.tokens_in,
        tokens_out=result.tokens_out,
    )


# ---------------------------------------------------------------------------
# Game analysis — stateless, any game type, nine voices, ten languages
# ---------------------------------------------------------------------------


@router.post("/comments/game-analysis", response_model=GameAnalysisResponse)
# The published app posts to the old path. Both decorators register the same function, so
# the per-IP limiter inside it counts one bucket for the two of them.
@router.post(
    "/comments/zapzap-analysis",
    response_model=GameAnalysisResponse,
    include_in_schema=False,
)
async def generate_game_analysis(
    body: GameAnalysisPayload, request: Request, response: Response
) -> GameAnalysisResponse:
    """Long-form analysis of one finished game via the configured LLM provider.

    Provider chosen by the LLM_PROVIDER env var (bedrock | gemini | mistral, default
    bedrock). The system prompt and user message are identical across providers — only
    the API call differs, which is what makes scripts/compare_providers.py meaningful.

    Stateless: no persistence, no auth, no budget — protected only by a per-IP rate limit
    (cost-abuse guard). The mobile app caches the response locally in its game_analyses
    table.
    """
    _enforce_ip_rate_limit(request, response)
    provider = get_llm_provider()
    if not provider.available:
        raise HTTPException(
            status.HTTP_503_SERVICE_UNAVAILABLE,
            "LLM provider not configured (API credentials missing)",
        )

    # The schema has already clipped the text and filtered the names; the builder reads
    # the app's camelCase history keys, hence by_alias.
    system_prompt, user_message = build_analysis_prompt(body.model_dump(by_alias=True))

    try:
        result = await provider.generate(system_prompt, user_message)
    except LLMRateLimitedError as e:
        # The provider account is out of quota, not broken. 503 + Retry-After lets the
        # client say "try later" instead of showing an opaque 502; 429 stays reserved for
        # our own per-IP limit above. The detail names no provider (see .llmwiki/Api.md).
        logger.warning("game-analysis upstream LLM rate-limited: %s", e)
        raise HTTPException(
            status.HTTP_503_SERVICE_UNAVAILABLE,
            "upstream LLM rate-limited",
            headers={"Retry-After": str(_UPSTREAM_RETRY_AFTER_SECONDS)},
        ) from e
    except Exception as e:
        logger.exception("game-analysis upstream LLM error")
        raise HTTPException(
            status.HTTP_502_BAD_GATEWAY,
            f"upstream LLM error: {type(e).__name__}",
        ) from e

    return GameAnalysisResponse(
        content=result.content,
        model=result.model,
        tokens_in=result.tokens_in,
        tokens_out=result.tokens_out,
    )


# ---------------------------------------------------------------------------
# Full endpoint — group-scoped
# ---------------------------------------------------------------------------


async def _load_game_for_prompt(
    session: AsyncSession, game_id: uuid.UUID, group_id: uuid.UUID
) -> GameForPrompt:
    game = await session.get(Game, game_id)
    if game is None or game.group_id != group_id or game.deleted_at is not None:
        raise HTTPException(status.HTTP_404_NOT_FOUND, "game not found")

    # Players in this game
    gp_rows = await session.execute(
        select(GamePlayer, Player)
        .join(Player, col(GamePlayer.player_id) == col(Player.id))
        .where(col(GamePlayer.game_id) == game.id)
        .order_by(col(GamePlayer.order_index).asc())
    )
    players: list[tuple[str, str]] = []
    for _gp, p in gp_rows.all():
        if p.deleted_at is None:
            players.append((str(p.id), p.name))

    # Rounds + scores
    rounds_rows = await session.execute(
        select(Round)
        .where(col(Round.game_id) == game.id, col(Round.deleted_at).is_(None))
        .order_by(col(Round.round_number).asc())
    )
    rounds_data: list[tuple[int, list[tuple[str, int]]]] = []
    for r in rounds_rows.scalars().all():
        scores_rows = await session.execute(
            select(Score).where(col(Score.round_id) == r.id, col(Score.deleted_at).is_(None))
        )
        scores = [(str(s.player_id), s.value) for s in scores_rows.scalars().all()]
        rounds_data.append((r.round_number, scores))

    if not rounds_data:
        raise HTTPException(status.HTTP_422_UNPROCESSABLE_CONTENT, "game has no rounds yet")

    # Resolve game_type name (best effort)
    game_type_name = "Unknown"
    if game.game_type_id is not None:
        from app.models import GameType

        gt = await session.get(GameType, game.game_type_id)
        if gt is not None:
            game_type_name = gt.name

    return GameForPrompt(
        name=game.name,
        game_type=game_type_name,
        is_lowest_score_wins=game.is_lowest_score_wins,
        players=players,
        rounds=rounds_data,
    )


async def _load_past_comments(
    session: AsyncSession, group_id: uuid.UUID, limit: int
) -> list[PastCommentSummary]:
    rows = await session.execute(
        select(Comment, Game)
        .join(Game, col(Comment.game_id) == col(Game.id))
        .where(col(Comment.group_id) == group_id)
        .order_by(col(Comment.created_at).desc())
        .limit(limit)
    )
    summaries: list[PastCommentSummary] = []
    for c, g in rows.all():
        summaries.append(
            PastCommentSummary(
                game_name=g.name,
                style=c.style,
                winner_name=None,  # could be computed; left None for token economy
                content=c.content,
            )
        )
    summaries.reverse()  # oldest first, most recent last → cleaner reading order
    return summaries


@router.post(
    "/groups/me/games/{game_id}/comments",
    response_model=CommentPayload,
    status_code=status.HTTP_201_CREATED,
)
async def generate_comment(
    game_id: uuid.UUID,
    body: GenerateCommentRequest,
    response: Response,
    auth: AuthContext = Depends(require_device),
    session: AsyncSession = Depends(get_session),
) -> CommentPayload:
    if body.analysis is not None:
        return await _generate_group_analysis(game_id, body.analysis, response, auth, session)

    settings = get_settings()
    client = get_anthropic_client()
    if not client.available:
        raise HTTPException(status.HTTP_503_SERVICE_UNAVAILABLE, "Anthropic API not configured")

    # 1-3. Rate limit (per device), then budget and weekly cap (per group)
    weekly = await _check_rate_and_budget(session, response, auth)

    # 3. Load data
    game = await _load_game_for_prompt(session, game_id, auth.group.id)
    past = await _load_past_comments(session, auth.group.id, settings.comment_memory_size)

    # 4. Build prompt
    style: CommentStyle = body.style_override or auth.group.comment_style  # type: ignore[assignment]
    system_blocks = build_system_prompt(style, auth.group.comment_language, past)
    user_message = build_user_message(game)
    scores_hash = compute_scores_hash(game)
    prompt_hash = compute_prompt_hash(system_blocks, user_message)

    # 5. Call Claude
    try:
        result = await client.generate_comment(system_blocks, user_message)
    except Exception as e:
        await session.rollback()
        raise HTTPException(
            status.HTTP_502_BAD_GATEWAY, f"upstream Anthropic error: {type(e).__name__}"
        ) from e

    # 6. Persist + charge budget
    comment = Comment(
        group_id=auth.group.id,
        game_id=game_id,
        created_by_device_id=auth.device.id,
        content=result.content,
        style=style,
        language=auth.group.comment_language,
        scores_hash=scores_hash,
        prompt_hash=prompt_hash,
        model=result.model,
        tokens_in=result.tokens_in,
        tokens_out=result.tokens_out,
        cost_cents=result.cost_cents,
    )
    session.add(comment)
    await charge_budget(session, auth.group.id, result.cost_cents)
    await count_weekly_analysis(session, auth.group.id, weekly.resets_at)
    await session.commit()
    await session.refresh(comment)

    return _comment_payload(comment)


def _comment_payload(c: Comment) -> CommentPayload:
    return CommentPayload(
        id=c.id,
        game_id=c.game_id,
        content=c.content,
        style=c.style,
        language=c.language,
        model=c.model,
        scores_hash=c.scores_hash,
        tokens_in=c.tokens_in,
        tokens_out=c.tokens_out,
        cost_cents=c.cost_cents,
        created_at=c.created_at,
    )


async def _check_rate_and_budget(
    session: AsyncSession, response: Response, auth: AuthContext
) -> WeeklyDecision:
    """Per-device rate limit (429), the group's monthly budget (409), its weekly cap (402)."""
    rl = await check_and_increment(session, auth.device.id)
    if not rl.allowed:
        response.headers["Retry-After"] = str(rl.retry_after_seconds)
        raise HTTPException(
            status.HTTP_429_TOO_MANY_REQUESTS,
            f"rate-limited at {rl.scope} scope",
        )

    budget = await check_budget(session, auth.group.id)
    if not budget.allowed:
        await session.rollback()
        raise HTTPException(
            status.HTTP_409_CONFLICT,
            f"monthly budget exhausted ({budget.used_cents}/{budget.budget_cents}¢)",
        )

    weekly = await check_weekly_cap(session, auth.group.id, get_settings().group_analyses_per_week)
    if not weekly.allowed:
        await session.rollback()
        # 402, a status nothing else here answers — not 429 (our per-device and per-IP
        # limits, and a proxy's), not 403 (owner-only routes, and a proxy's block), not 409
        # (the monthly budget) — so the app can name the date without reading prose.
        raise HTTPException(
            status.HTTP_402_PAYMENT_REQUIRED,
            {
                "code": "weekly_analysis_limit",
                "limit": weekly.limit,
                "resets_at": weekly.resets_at.isoformat() if weekly.resets_at else None,
            },
            headers={"Retry-After": str(weekly.retry_after_seconds)},
        )
    return weekly


def _analysis_scores_hash(payload: GameAnalysisPayload) -> str:
    """SHA-256 of the rounds and scores the analysis was written from."""
    canonical = [
        (r.number, sorted((s.player_id, s.value) for s in r.scores if s.value is not None))
        for r in payload.rounds
    ]
    return hashlib.sha256(json.dumps(canonical).encode()).hexdigest()


async def _generate_group_analysis(
    game_id: uuid.UUID,
    analysis: GameAnalysisPayload,
    response: Response,
    auth: AuthContext,
    session: AsyncSession,
) -> CommentPayload:
    """The analysis of a shared game, billed to the group.

    The prompt is the one ``/comments/game-analysis`` builds from the same payload — the
    game comes from the device, which holds its local ids and the players' history — with
    two group settings applied: the group's language always, and the voice the group's
    style maps to when the device picked none (``style`` absent from the payload). The
    game must be the group's (404 otherwise), so a device cannot bill a group for a game
    it never shared. See .llmwiki/Api.md.
    """
    provider = get_llm_provider()
    if not provider.available:
        raise HTTPException(
            status.HTTP_503_SERVICE_UNAVAILABLE,
            "LLM provider not configured (API credentials missing)",
        )

    weekly = await _check_rate_and_budget(session, response, auth)

    game = await session.get(Game, game_id)
    if game is None or game.group_id != auth.group.id or game.deleted_at is not None:
        await session.rollback()
        raise HTTPException(status.HTTP_404_NOT_FOUND, "game not found")

    if "style" not in analysis.model_fields_set:
        analysis.style = persona_for_group_style(auth.group.comment_style)
    analysis.language = auth.group.comment_language

    system_prompt, user_message = build_analysis_prompt(analysis.model_dump(by_alias=True))

    try:
        result = await provider.generate(system_prompt, user_message)
    except LLMRateLimitedError as e:
        await session.rollback()
        logger.warning("group analysis upstream LLM rate-limited: %s", e)
        raise HTTPException(
            status.HTTP_503_SERVICE_UNAVAILABLE,
            "upstream LLM rate-limited",
            headers={"Retry-After": str(_UPSTREAM_RETRY_AFTER_SECONDS)},
        ) from e
    except Exception as e:
        await session.rollback()
        logger.exception("group analysis upstream LLM error")
        raise HTTPException(
            status.HTTP_502_BAD_GATEWAY,
            f"upstream LLM error: {type(e).__name__}",
        ) from e

    # Providers report tokens, not money. The budget meters them at the Anthropic path's
    # rates, at least one cent a call — a notional price, so that a group's usage moves
    # whichever provider the operator runs, free tier included.
    cost_cents = calculate_cost_cents(result.tokens_in, result.tokens_out)
    comment = Comment(
        group_id=auth.group.id,
        game_id=game_id,
        created_by_device_id=auth.device.id,
        content=result.content,
        style=analysis.style,
        language=analysis.language[:8],
        scores_hash=_analysis_scores_hash(analysis),
        prompt_hash=hashlib.sha256(f"{system_prompt}|{user_message}".encode()).hexdigest(),
        model=result.model[:64],
        tokens_in=result.tokens_in,
        tokens_out=result.tokens_out,
        cost_cents=cost_cents,
    )
    session.add(comment)
    await charge_budget(session, auth.group.id, cost_cents)
    await count_weekly_analysis(session, auth.group.id, weekly.resets_at)
    await session.commit()
    await session.refresh(comment)
    return _comment_payload(comment)


@router.get(
    "/groups/me/games/{game_id}/comments",
    response_model=list[CommentPayload],
)
async def list_comments(
    game_id: uuid.UUID,
    limit: int = Query(10, ge=1, le=100),
    auth: AuthContext = Depends(require_device),
    session: AsyncSession = Depends(get_session),
) -> list[CommentPayload]:
    # Verify the game belongs to the group
    game = await session.get(Game, game_id)
    if game is None or game.group_id != auth.group.id:
        raise HTTPException(status.HTTP_404_NOT_FOUND, "game not found")

    rows = await session.execute(
        select(Comment)
        .where(col(Comment.game_id) == game_id)
        .order_by(col(Comment.created_at).desc())
        .limit(limit)
    )
    return [_comment_payload(c) for c in rows.scalars().all()]
