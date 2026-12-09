"""Group model — a synchronization scope."""

from __future__ import annotations

import uuid
from datetime import UTC, datetime, timedelta

from sqlalchemy import BigInteger, Column, DateTime, Index, Integer
from sqlmodel import Field, SQLModel


def _utcnow() -> datetime:
    return datetime.now(UTC)


def next_month_start(now: datetime) -> datetime:
    """Midnight UTC on the first day of the month after ``now``: when a budget period ends."""
    if now.month == 12:
        return datetime(now.year + 1, 1, 1, tzinfo=UTC)
    return datetime(now.year, now.month + 1, 1, tzinfo=UTC)


def next_week_start(now: datetime) -> datetime:
    """Midnight UTC on the Monday after ``now``: when a weekly analysis count ends."""
    midnight = datetime(now.year, now.month, now.day, tzinfo=UTC)
    return midnight + timedelta(days=7 - midnight.weekday())


def _next_budget_reset() -> datetime:
    return next_month_start(_utcnow())


class Group(SQLModel, table=True):
    __tablename__ = "groups"
    __table_args__ = (Index("ix_groups_share_token", "share_token", unique=True),)

    id: uuid.UUID = Field(default_factory=uuid.uuid4, primary_key=True)
    name: str = Field(max_length=64)
    share_token: uuid.UUID = Field(default_factory=uuid.uuid4)

    # The device allowed to revoke a sibling, rotate the share token and hand this role on:
    # the device that created the group, until it hands over or leaves. No foreign key —
    # devices and groups would reference each other, and a device row is never deleted
    # except with its group. Null only for a group none of whose devices is live.
    owner_device_id: uuid.UUID | None = Field(default=None)

    # The last server_seq handed out in this group. Read under a row lock at the start of
    # every push, so two concurrent pushes cannot mint the same sequence number.
    last_server_seq: int = Field(
        default=0, sa_column=Column(BigInteger, nullable=False, server_default="0")
    )

    # Comment generation settings
    comment_style: str = Field(default="narrative", max_length=16)
    comment_language: str = Field(default="fr", max_length=8)
    monthly_budget_cents: int = Field(default=100)
    current_month_used_cents: int = Field(default=0)
    # The end of the budget period current_month_used_cents counts. A new group starts in the
    # current month; app.services.budget.current_period rolls it over once it has passed.
    budget_resets_at: datetime = Field(
        default_factory=_next_budget_reset,
        sa_column=Column(DateTime(timezone=True), nullable=False),
    )
    # The analyses generated this week, for GROUP_ANALYSES_PER_WEEK, and the end of that
    # week (next Monday, 00:00 UTC). NULL until the group's first analysis is counted;
    # app.services.budget.current_week rolls the count over once the week has passed.
    weekly_analyses_used: int = Field(
        default=0, sa_column=Column(Integer, nullable=False, server_default="0")
    )
    weekly_analyses_resets_at: datetime | None = Field(
        default=None, sa_column=Column(DateTime(timezone=True), nullable=True)
    )

    created_at: datetime = Field(
        default_factory=_utcnow,
        sa_column=Column(DateTime(timezone=True), nullable=False),
    )
    updated_at: datetime = Field(
        default_factory=_utcnow,
        sa_column=Column(DateTime(timezone=True), nullable=False),
    )
