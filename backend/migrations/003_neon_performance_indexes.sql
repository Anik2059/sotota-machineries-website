-- Sotota Machineries: query indexes for Neon/PostgreSQL.
-- Apply after 001 and 002 on the direct (unpooled) connection.
-- Safe to re-run; no data is changed.

-- Public product catalogue and category landing pages.
CREATE INDEX IF NOT EXISTS ix_products_active_category_sort_created
    ON products (is_active, category_id, sort_order, created_at DESC);
CREATE INDEX IF NOT EXISTS ix_products_active_sort_created
    ON products (is_active, sort_order, created_at DESC);
CREATE INDEX IF NOT EXISTS ix_products_active_updated
    ON products (is_active, updated_at DESC);

-- Home page feature shelves (partial indexes keep them small).
CREATE INDEX IF NOT EXISTS ix_products_hot_recent
    ON products (created_at DESC) WHERE is_active IS TRUE AND is_hot IS TRUE;
CREATE INDEX IF NOT EXISTS ix_products_new_recent
    ON products (created_at DESC) WHERE is_active IS TRUE AND is_new_arrival IS TRUE;
CREATE INDEX IF NOT EXISTS ix_products_featured_recent
    ON products (created_at DESC) WHERE is_active IS TRUE AND is_featured IS TRUE;

-- Frequently read knowledge and store navigation.
CREATE INDEX IF NOT EXISTS ix_categories_active_sort
    ON categories (is_active, sort_order, name);
CREATE INDEX IF NOT EXISTS ix_subcategories_active_category_sort
    ON subcategories (is_active, category_id, sort_order, name);
CREATE INDEX IF NOT EXISTS ix_knowledge_documents_approved_recent
    ON knowledge_documents (updated_at DESC)
    WHERE is_active IS TRUE AND is_approved IS TRUE;
CREATE INDEX IF NOT EXISTS ix_knowledge_qas_active_recent
    ON knowledge_qas (updated_at DESC)
    WHERE is_active IS TRUE;
CREATE INDEX IF NOT EXISTS ix_source_links_status
    ON source_links (fetch_status, source_type);

ANALYZE products;
ANALYZE categories;
ANALYZE subcategories;
ANALYZE knowledge_documents;
ANALYZE knowledge_qas;
