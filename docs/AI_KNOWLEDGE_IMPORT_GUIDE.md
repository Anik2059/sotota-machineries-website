# Sotota AI Knowledge Import Guide

## Important distinction

This package does not fine-tune the internal model weights of Groq or Gemini. It creates a shared, source-linked retrieval corpus and local FAQ set in Neon. The app retrieves the same approved knowledge for provider calls according to the privacy rules:

- Groq receives full approved knowledge only if the owner confirms Global Zero Data Retention.
- Unpaid Gemini receives redacted current-question context and only approved public manufacturer/public-business documents. It does not receive owner-only Q&A, customer details or private admin notes.
- The local FAQ engine uses approved local Q&A entries and remains independent of external APIs.

## Contents

- `backend/data/ai_knowledge_seed.json`: 72 source links, 38 knowledge documents and 44 FAQ pairs.
- `backend/data/AI_KNOWLEDGE_IMPORT_2026-12-30.sql`: idempotent SQL import for an existing Neon database. It inserts missing source/document/FAQ records and preserves reviewed source statuses.
- `backend/scripts/verify_knowledge_seed.py`: offline validation of the seed file.

## Safest import order

1. Keep a Neon backup branch and select it in SQL Editor.
2. Confirm branch is `v32-migration-backup` and database is `neondb`.
3. Open `AI_KNOWLEDGE_IMPORT_2026-12-30.sql`, copy the complete file, paste it into Neon SQL Editor and run once.
4. Run the verification SQL below on that same branch.
5. Only after the backup import succeeds, switch SQL Editor to `production` and run the same import file once.
6. Run the verification SQL on production.

This is a knowledge-data import, not a schema migration. The existing `source_links`, `knowledge_documents` and `knowledge_qas` tables must already exist (they were introduced by the earlier AI/catalogue migration). Do not run `init-db`, drop/recreate tables, or re-run schema migrations 004/005 for this import.

## Verification SQL

```sql
SELECT 'source_links' AS item, COUNT(*) AS row_count FROM source_links
UNION ALL
SELECT 'knowledge_documents', COUNT(*) FROM knowledge_documents
UNION ALL
SELECT 'approved_active_documents', COUNT(*) FROM knowledge_documents WHERE is_active = TRUE AND is_approved = TRUE
UNION ALL
SELECT 'knowledge_qas', COUNT(*) FROM knowledge_qas;
```

Check that new categories of documents are present:

```sql
SELECT title, trust_level, is_active, is_approved, source_url
FROM knowledge_documents
WHERE title ILIKE '%ACI%submersible%'
   OR title ILIKE '%gear oil%'
   OR title ILIKE '%Changfa%'
   OR title ILIKE '%Gazi QB%'
ORDER BY title;
```

Check that the local Pedrollo domain is not active in knowledge retrieval:

```sql
SELECT COUNT(*) AS active_local_pedrollo_documents
FROM knowledge_documents
WHERE source_url LIKE 'https://pedrollo.com.bd/%'
  AND is_active = TRUE AND is_approved = TRUE;
```

Expected for the last query: `0`.

## Re-running safely

The SQL uses `ON CONFLICT(url)` for source links and `NOT EXISTS` checks for document hashes and FAQ questions. It is designed to be safe to run again. It does not delete existing products, customer records, bookings, reviews or Q&As. The one targeted update deactivates older knowledge documents sourced from the local Pedrollo domain flagged for manual review.

## Admin review

After import, open Admin → AI Knowledge Studio. Review source statuses, document titles, source URLs and excerpts. New or corrected references should be re-checked when manufacturers publish new catalogue versions. Only approve material that you have verified.

Facebook pages are not scraped in this package. Upload a public screenshot, PDF, exported post or copied public product text through the admin knowledge studio after checking that you have permission to use it. Do not provide Facebook passwords or session cookies.

## Product inventory separation

The knowledge corpus does not create Product rows or stock. Actual Sotota inventory must continue to be managed in Admin → Products. The AI may describe an external manufacturer reference, but it must explicitly avoid saying Sotota stocks that model unless the live product record proves it.
