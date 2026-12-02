"""add user id mappings

Revision ID: da3dfb3e64a3
Revises: c7304de81b42
"""

from typing import Sequence, Union

from alembic import op
import sqlalchemy as sa

revision: str = "da3dfb3e64a3"
down_revision: Union[str, Sequence[str], None] = "c7304de81b42"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    op.create_table(
        "user_id_mappings",
        sa.Column("sql_user_id", sa.Integer(), nullable=False),
        sa.Column("mongo_user_id", sa.Integer(), nullable=False),
        sa.Column("created_at", sa.DateTime(timezone=True), nullable=False),
        sa.ForeignKeyConstraint(
            ["sql_user_id"],
            ["users.id"],
            ondelete="CASCADE",
        ),
        sa.PrimaryKeyConstraint("sql_user_id"),
    )
    op.create_index(
        "ix_user_id_mappings_mongo_user_id",
        "user_id_mappings",
        ["mongo_user_id"],
        unique=True,
    )


def downgrade() -> None:
    op.drop_index(
        "ix_user_id_mappings_mongo_user_id",
        table_name="user_id_mappings",
    )
    op.drop_table("user_id_mappings")
