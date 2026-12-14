"""status page columns (components in one or two columns)

Revision ID: 3e8a5c1f7b92
Revises: 9b4e7d2c5a10
Create Date: 2026-12-14 12:00:00.000000
"""

from collections.abc import Sequence

import sqlalchemy as sa
from alembic import op

revision: str = "3e8a5c1f7b92"
down_revision: str | None = "9b4e7d2c5a10"
branch_labels: str | Sequence[str] | None = None
depends_on: str | Sequence[str] | None = None


def upgrade() -> None:
    op.add_column(
        "status_pages", sa.Column("columns", sa.Integer(), server_default=sa.text("1"), nullable=False)
    )


def downgrade() -> None:
    op.drop_column("status_pages", "columns")
