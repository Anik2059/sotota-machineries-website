-- Sotota Machineries V3.3: opt-in AI assistant transcript inbox.
-- Customer transcripts are stored only after an explicit opt-in checkbox.
BEGIN;
CREATE TABLE IF NOT EXISTS assistant_conversations (
    id BIGSERIAL PRIMARY KEY,
    conversation_key VARCHAR(80) NOT NULL UNIQUE,
    language VARCHAR(12) NOT NULL DEFAULT 'en',
    page_path VARCHAR(500),
    transcript TEXT NOT NULL,
    message_count INTEGER NOT NULL DEFAULT 0,
    is_reviewed BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS ix_assistant_conversations_reviewed_created
    ON assistant_conversations (is_reviewed, created_at DESC);
COMMIT;
