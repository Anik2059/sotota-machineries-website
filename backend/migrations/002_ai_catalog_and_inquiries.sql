-- Sotota Machineries: AI knowledge, inquiry inbox, subcategories and galleries.
-- Back up the database before applying. Safe to re-run on PostgreSQL 12+.

CREATE TABLE IF NOT EXISTS subcategories (
    id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(id) ON DELETE CASCADE,
    name VARCHAR(120) NOT NULL,
    slug VARCHAR(140) NOT NULL,
    icon VARCHAR(20),
    banner_url TEXT,
    specification_template TEXT,
    sort_order INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_subcategory_category_slug UNIQUE (category_id, slug)
);
CREATE INDEX IF NOT EXISTS ix_subcategories_category_id ON subcategories(category_id);

ALTER TABLE products ADD COLUMN IF NOT EXISTS subcategory_id INTEGER;
ALTER TABLE products ADD COLUMN IF NOT EXISTS stock_status VARCHAR(30) NOT NULL DEFAULT 'unknown';
ALTER TABLE products ADD COLUMN IF NOT EXISTS availability_note VARCHAR(500);
ALTER TABLE products ADD COLUMN IF NOT EXISTS external_reference_url TEXT;
DO $$ BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'fk_products_subcategory_id') THEN
        ALTER TABLE products ADD CONSTRAINT fk_products_subcategory_id
            FOREIGN KEY (subcategory_id) REFERENCES subcategories(id) ON DELETE SET NULL;
    END IF;
END $$;
CREATE INDEX IF NOT EXISTS ix_products_subcategory_id ON products(subcategory_id);
CREATE INDEX IF NOT EXISTS ix_products_stock_status ON products(stock_status);

CREATE TABLE IF NOT EXISTS product_images (
    id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    image_url TEXT NOT NULL,
    alt_text VARCHAR(250),
    public_id VARCHAR(250),
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS ix_product_images_product_id ON product_images(product_id);

CREATE TABLE IF NOT EXISTS knowledge_documents (
    id SERIAL PRIMARY KEY,
    title VARCHAR(250) NOT NULL,
    source_url TEXT,
    source_type VARCHAR(40) NOT NULL DEFAULT 'manual',
    language VARCHAR(10) DEFAULT 'mixed',
    content TEXT NOT NULL,
    trust_level VARCHAR(30) DEFAULT 'reference',
    is_active BOOLEAN DEFAULT TRUE,
    is_approved BOOLEAN DEFAULT FALSE,
    content_sha256 VARCHAR(64),
    fetched_at TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS ix_knowledge_documents_content_sha256 ON knowledge_documents(content_sha256);

CREATE TABLE IF NOT EXISTS knowledge_qas (
    id SERIAL PRIMARY KEY,
    question VARCHAR(1000) NOT NULL,
    answer TEXT NOT NULL,
    language VARCHAR(10) DEFAULT 'mixed',
    tags VARCHAR(500),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS customer_inquiries (
    id SERIAL PRIMARY KEY,
    customer_name VARCHAR(150) NOT NULL,
    phone VARCHAR(25) NOT NULL,
    location VARCHAR(150),
    requested_products TEXT,
    order_type VARCHAR(30) DEFAULT 'information',
    language VARCHAR(10) DEFAULT 'en',
    conversation_summary TEXT,
    follow_up_priority VARCHAR(10) DEFAULT 'Medium',
    status VARCHAR(20) DEFAULT 'new',
    source VARCHAR(30) DEFAULT 'website',
    admin_notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS ix_customer_inquiries_phone ON customer_inquiries(phone);
CREATE INDEX IF NOT EXISTS ix_customer_inquiries_status ON customer_inquiries(status);
CREATE INDEX IF NOT EXISTS ix_customer_inquiries_created_at ON customer_inquiries(created_at);

CREATE TABLE IF NOT EXISTS source_links (
    id SERIAL PRIMARY KEY,
    url TEXT NOT NULL UNIQUE,
    title VARCHAR(250) NOT NULL,
    source_type VARCHAR(40) NOT NULL DEFAULT 'manufacturer',
    fetch_status VARCHAR(30) DEFAULT 'pending',
    notes VARCHAR(500),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
