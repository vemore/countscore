"""groups.weekly_analyses_used, groups.weekly_analyses_resets_at

A weekly count of each group's analyses, for ``GROUP_ANALYSES_PER_WEEK``: the public
instance the app offers as its default server is shared by every group, on an LLM
provider's free tier. ``app.services.budget.current_week`` rolls the count over once
``weekly_analyses_resets_at`` (the next Monday, 00:00 UTC) has passed.

Additive: the count has a server default of 0 and the reset date is nullable, so every
existing group starts uncounted and the release still serving during the swap never reads
or writes either column.

Revision ID: 0008_group_weekly_analyses
Revises: 0007_game_type_max_rounds
Create Date: 2026-12-09

"""

from __future__ import annotations

from collections.abc import Sequence

import sqlalchemy as sa

from alembic import op

revision: str = "0008_group_weekly_analyses"
down_revision: str | Sequence[str] | None = "0007_game_type_max_rounds"
branch_labels: str | Sequence[str] | None = None
depends_on: str | Sequence[str] | None = None


def upgrade() -> None:
    op.add_column(
        "groups",
        sa.Column("weekly_analyses_used", sa.Integer(), nullable=False, server_default="0"),
    )
    op.add_column(
        "groups",
        sa.Column("weekly_analyses_resets_at", sa.DateTime(timezone=True), nullable=True),
    )


def downgrade() -> None:
    op.drop_column("groups", "weekly_analyses_resets_at")
    op.drop_column("groups", "weekly_analyses_used")
