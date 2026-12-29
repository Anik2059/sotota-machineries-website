-- Apply once to the existing PostgreSQL database before deploying this release.
-- Safe, non-destructive changes only. Take a pg_dump before running.
ALTER TABLE IF EXISTS prebookings
  ALTER COLUMN order_number TYPE VARCHAR(64);
ALTER TABLE IF EXISTS preorders
  ALTER COLUMN order_number TYPE VARCHAR(64);

CREATE INDEX IF NOT EXISTS ix_products_category_active
  ON products (category_id, is_active);
CREATE INDEX IF NOT EXISTS ix_prebookings_order_number
  ON prebookings (order_number);
CREATE INDEX IF NOT EXISTS ix_preorders_order_number
  ON preorders (order_number);
CREATE INDEX IF NOT EXISTS ix_reviews_approval_created
  ON reviews (is_approved, created_at DESC);
CREATE INDEX IF NOT EXISTS ix_videos_approval_created
  ON videos (is_approved, created_at DESC);
