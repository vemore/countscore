"""Per-group monthly budget enforcement.

The budget is a *soft* cap: the pre-call check uses an estimate (~0.12¢ per Haiku
comment), and we charge the actual cost after the call returns. So a group might
slightly exceed its budget on the call that crosses the threshold, but never by
more than one comment's worth.

Reset: ``current_period`` is the one roll-over rule — once ``budget_resets_at`` has passed,
the counter is 0 and the period ends at the next month start. ``check_budget`` persists it on
each charge; the usage reads apply it without writing.

Weekly cap: ``GROUP_ANALYSES_PER_WEEK`` analyses per group and per week (Monday 00:00 UTC),
counted in ``groups.weekly_analyses_used`` and rolled over by ``current_week`` the same way.
Unset, there is no cap. It sits on top of the monthly budget, which meters cost, because a
public instance on an LLM free tier runs out of calls before any group runs out of cents.
"""

from __future__ import annotations

import uuid
from dataclasses import dataclass
from datetime import UTC, datetime

from sqlalchemy.ext.asyncio import AsyncSession

from app.models import Group
from app.models.group import next_month_start, next_week_start

ESTIMATED_COMMENT_COST_CENTS = 1  # conservative; actual is closer to ~0.1¢


def utcnow() -> datetime:
    """The clock every period here is measured against; tests replace it."""
    return datetime.now(UTC)


async def _locked_group(session: AsyncSession, group_id: uuid.UUID) -> Group | None:
    """The group row, locked and **re-read**.

    ``require_device`` has already loaded the group into the request's session, and a plain
    ``session.get`` hands that cached copy back: it would send ``FOR UPDATE`` yet decide on
    the counters as they were before the lock — two concurrent analyses at 4 of 5 would both
    pass and both write 5. ``populate_existing`` replaces the copy with the locked row.
    """
    return await session.get(Group, group_id, with_for_update=True, populate_existing=True)


def _aware(value: datetime) -> datetime:
    # SQLite hands back naive datetimes; they are stored as UTC.
    return value.replace(tzinfo=UTC) if value.tzinfo is None else value


@dataclass(slots=True)
class BudgetDecision:
    allowed: bool
    used_cents: int = 0
    budget_cents: int = 0
    resets_at: datetime | None = None


def current_period(group: Group, now: datetime) -> tuple[int, datetime]:
    """``(used_cents, resets_at)`` as they stand at ``now``, without writing anything.

    Once ``budget_resets_at`` has passed, the stored counter belongs to an earlier month: the
    period is a fresh one, nothing spent, ending at the next month start. ``check_budget``
    persists that roll-over when a comment is charged; the reads (``GET /groups/me/usage``,
    ``GET /groups/me``) report it without taking the group lock.
    """
    resets_at = _aware(group.budget_resets_at)
    if resets_at <= now:
        return 0, next_month_start(now)
    return group.current_month_used_cents, resets_at


async def check_budget(session: AsyncSession, group_id: uuid.UUID) -> BudgetDecision:
    """Returns whether a comment generation is within budget. Caller must hold a tx."""
    group = await _locked_group(session, group_id)
    if group is None:
        return BudgetDecision(allowed=False)

    # Persist the roll-over, if any, under the lock the charge that follows relies on.
    group.current_month_used_cents, group.budget_resets_at = current_period(group, utcnow())

    if group.current_month_used_cents + ESTIMATED_COMMENT_COST_CENTS > group.monthly_budget_cents:
        return BudgetDecision(
            allowed=False,
            used_cents=group.current_month_used_cents,
            budget_cents=group.monthly_budget_cents,
            resets_at=group.budget_resets_at,
        )

    return BudgetDecision(
        allowed=True,
        used_cents=group.current_month_used_cents,
        budget_cents=group.monthly_budget_cents,
        resets_at=group.budget_resets_at,
    )


async def charge_budget(session: AsyncSession, group_id: uuid.UUID, actual_cost_cents: int) -> None:
    """Increments the group's used_cents by the actual cost. Caller holds the tx."""
    group = await _locked_group(session, group_id)
    if group is None:  # pragma: no cover — defensive
        return
    group.current_month_used_cents += actual_cost_cents


@dataclass(slots=True)
class WeeklyDecision:
    allowed: bool
    used: int = 0
    limit: int | None = None
    resets_at: datetime | None = None
    retry_after_seconds: int = 0


def current_week(group: Group, now: datetime) -> tuple[int, datetime]:
    """``(used, resets_at)`` of the group's weekly analysis count as it stands at ``now``.

    A count whose week has ended, or a group never counted, starts a fresh week: nothing
    used, ending at the next Monday 00:00 UTC.
    """
    resets_at = group.weekly_analyses_resets_at
    if resets_at is None or _aware(resets_at) <= now:
        return 0, next_week_start(now)
    return group.weekly_analyses_used, _aware(resets_at)


async def check_weekly_cap(
    session: AsyncSession, group_id: uuid.UUID, limit: int | None
) -> WeeklyDecision:
    """Whether the group may have one more analysis this week. Caller holds the tx.

    ``limit`` None is no cap, but the week is still worked out: the count is kept either way,
    so that a cap set mid-week starts from the truth. The roll-over is persisted under the
    group lock, as in ``check_budget``; the count itself moves only in
    ``count_weekly_analysis``, after the LLM answered, so a failed call costs nothing.
    """
    group = await _locked_group(session, group_id)
    if group is None:
        return WeeklyDecision(allowed=False)
    now = utcnow()
    used, resets_at = current_week(group, now)
    group.weekly_analyses_used, group.weekly_analyses_resets_at = used, resets_at
    return WeeklyDecision(
        allowed=limit is None or used < limit,
        used=used,
        limit=limit,
        resets_at=resets_at,
        retry_after_seconds=max(1, int((resets_at - now).total_seconds())),
    )


async def count_weekly_analysis(
    session: AsyncSession, group_id: uuid.UUID, week_resets_at: datetime | None
) -> None:
    """Counts one generated analysis in the week ``check_weekly_cap`` allowed it in.

    ``week_resets_at`` is that check's ``resets_at``, not a week worked out again now: an
    analysis checked on Sunday night and answered after midnight belongs to the week that
    allowed it, so the new week starts whole. Caller holds the tx.
    """
    group = await _locked_group(session, group_id)
    if group is None or week_resets_at is None:  # pragma: no cover — defensive
        return
    stored = group.weekly_analyses_resets_at
    if stored is not None and _aware(stored) > week_resets_at:
        return  # a later week is already being counted; this one is over
    if stored is None or _aware(stored) != week_resets_at:
        group.weekly_analyses_used, group.weekly_analyses_resets_at = 0, week_resets_at
    group.weekly_analyses_used += 1
