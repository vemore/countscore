"""GROUP_ANALYSES_PER_WEEK: a group's analyses are capped per week (Monday 00:00 UTC).

The public instance the app offers as its default server sets the cap to 5; a self-hosted
backend leaves it unset. The clock the budget service reads is fixed here, so the week
boundary is crossed without waiting for one. The LLM provider is mocked as in
test_group_analysis.py.
"""

from __future__ import annotations

from datetime import UTC, datetime
from unittest.mock import AsyncMock

import pytest

from app.config import get_settings
from app.models.group import next_week_start
from app.services import budget
from app.services.llm import LLMRateLimitedError, LLMResult
from tests.test_group_analysis import _analysis, _group, _shared_game

# A Wednesday afternoon; its week ends on Monday 2026-12-14 at 00:00 UTC.
_WEDNESDAY = datetime(2026, 12, 9, 15, 30, tzinfo=UTC)
_NEXT_MONDAY = datetime(2026, 12, 14, tzinfo=UTC)


@pytest.fixture
def provider(monkeypatch) -> AsyncMock:
    fake = AsyncMock()
    fake.available = True
    fake.generate = AsyncMock(
        return_value=LLMResult(content="## Verdict", model="m", tokens_in=2_000, tokens_out=800)
    )
    from app.routes import comments as comments_route

    monkeypatch.setattr(comments_route, "get_llm_provider", lambda: fake)
    return fake


class _Clock:
    def __init__(self, now: datetime) -> None:
        self.now = now

    def __call__(self) -> datetime:
        return self.now


@pytest.fixture
def clock(monkeypatch) -> _Clock:
    fixed = _Clock(_WEDNESDAY)
    monkeypatch.setattr(budget, "utcnow", fixed)
    return fixed


@pytest.fixture
def weekly_cap(monkeypatch):
    """The production setting: 5 a week. The per-device minute limit (6) is raised so
    that the only refusal these tests can meet is the weekly one."""

    def _set(limit: str) -> None:
        monkeypatch.setenv("GROUP_ANALYSES_PER_WEEK", limit)
        monkeypatch.setenv("RL_PER_MINUTE", "100")
        get_settings.cache_clear()

    yield _set
    get_settings.cache_clear()


async def _analyse(client, game_id, headers):
    return await client.post(
        f"/groups/me/games/{game_id}/comments",
        json={"analysis": _analysis(style="bard")},
        headers=headers,
    )


def test_the_week_ends_on_the_next_monday_at_midnight_utc():
    assert next_week_start(_WEDNESDAY) == _NEXT_MONDAY
    assert next_week_start(datetime(2026, 12, 13, 23, 59, tzinfo=UTC)) == _NEXT_MONDAY
    # A Monday's own week ends a week later, not at its midnight just gone.
    assert next_week_start(_NEXT_MONDAY) == datetime(2026, 12, 21, tzinfo=UTC)


async def test_the_sixth_analysis_of_a_week_is_refused_and_the_next_week_goes_through(
    client, session_factory, provider, clock, weekly_cap
):
    weekly_cap("5")
    group_id, headers = await _group(client)
    game_id = await _shared_game(session_factory, group_id)

    for n in range(5):
        r = await _analyse(client, game_id, headers)
        assert r.status_code == 201, f"analysis {n + 1}: {r.text}"

    r = await _analyse(client, game_id, headers)
    assert r.status_code == 402, r.text
    assert r.json()["detail"] == {
        "code": "weekly_analysis_limit",
        "limit": 5,
        "resets_at": "2026-12-14T00:00:00+00:00",
    }
    assert int(r.headers["Retry-After"]) == int((_NEXT_MONDAY - _WEDNESDAY).total_seconds())
    # The refusal reached no provider and charged nothing.
    assert provider.generate.await_count == 5

    # Sunday night is still the same week.
    clock.now = datetime(2026, 12, 13, 23, 59, tzinfo=UTC)
    assert (await _analyse(client, game_id, headers)).status_code == 402

    clock.now = _NEXT_MONDAY
    r = await _analyse(client, game_id, headers)
    assert r.status_code == 201, r.text
    assert provider.generate.await_count == 6


async def test_a_failed_analysis_is_not_counted(
    client, session_factory, provider, clock, weekly_cap
):
    weekly_cap("1")
    group_id, headers = await _group(client)
    game_id = await _shared_game(session_factory, group_id)

    provider.generate.side_effect = LLMRateLimitedError("quota")
    assert (await _analyse(client, game_id, headers)).status_code == 503

    provider.generate.side_effect = None
    assert (await _analyse(client, game_id, headers)).status_code == 201
    assert (await _analyse(client, game_id, headers)).status_code == 402


async def test_the_cap_is_per_group(client, session_factory, provider, clock, weekly_cap):
    weekly_cap("1")
    first_id, first = await _group(client)
    second_id, second = await _group(client)
    first_game = await _shared_game(session_factory, first_id)
    second_game = await _shared_game(session_factory, second_id)

    assert (await _analyse(client, first_game, first)).status_code == 201
    assert (await _analyse(client, first_game, first)).status_code == 402
    assert (await _analyse(client, second_game, second)).status_code == 201


async def test_unset_means_no_cap(client, session_factory, provider, clock, weekly_cap):
    weekly_cap("")  # what docker-compose.prod.yml passes when the variable is unset
    assert get_settings().group_analyses_per_week is None
    group_id, headers = await _group(client)
    game_id = await _shared_game(session_factory, group_id)

    for _ in range(7):
        assert (await _analyse(client, game_id, headers)).status_code == 201


def test_a_cap_below_one_is_refused_at_startup(monkeypatch):
    monkeypatch.setenv("GROUP_ANALYSES_PER_WEEK", "0")
    get_settings.cache_clear()
    try:
        with pytest.raises(ValueError, match="GROUP_ANALYSES_PER_WEEK"):
            get_settings()
    finally:
        monkeypatch.delenv("GROUP_ANALYSES_PER_WEEK")
        get_settings.cache_clear()
