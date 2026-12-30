# M/s Sotota Machineries — Flask business website

Business website for **M/s Sotota Machineries (মেসার্স সততা মেশিনারিজ)**, Station Road, Jamalpur, Bangladesh 2000.

## What this release includes

- Existing Flask/Jinja storefront and pre-book/pre-order workflows, with additional admin security hardening.
- AI sales assistant endpoint and floating public chat widget using Groq → Gemini → Local FAQ. Provider keys stay server-side; the widget discloses external processing and warns customers not to submit personal/order details.
- Retrieval-augmented answers from live active product records, approved knowledge documents and admin-managed Q&A. Retrieval currently uses keyword matching (not vector embeddings and not model fine-tuning).
- A 43-link source register from the supplied master prompt. Public HTML pages on the allowlisted manufacturer domains can be imported one at a time from the Admin Knowledge Studio. Imported pages are held pending human review. Facebook links require manual review/export; PDF references must be uploaded by an admin.
- Selectable-text PDF / pasted-text knowledge ingestion, approval controls, and editable Q&A in `/admin/ai`.
- Customer Send Query and AI callback lead capture, private Admin Inquiry Inbox, status/priority management, WhatsApp follow-up links and authenticated CSV export.
- Admin category/subcategory CRUD and a public database-driven catalogue at `/catalog` and `/catalog/<category-slug>`.
- Product stock status, availability note, manufacturer reference URL and multi-image gallery fields with upload/reorder/delete controls.
- Price-response safeguards: the assistant must never quote or estimate prices. Product prices are not included in AI retrieval context.
- Privacy disclosure for optional AI processing and explicit customer lead submission.

## Important scope limits

This is a retrieval-backed application feature, not model fine-tuning. It does not train or change the underlying model weights. It selects approved material and live products at request time. Current retrieval is lexical/keyword-based; a vector database and embedding pipeline have not been added.

The source register stores all supplied links, but does **not** mean every page has already been imported or fact-checked. Admins must import public pages from the allowlisted domains and approve their contents. Facebook pages and source PDFs need manual review. Manufacturer claims are reference specifications, not evidence of Sotota stock or warranty promises.

The AI assistant uses a privacy-aware provider chain: Groq (only after Global Zero Data Retention is enabled and confirmed), Gemini (redacted prompts and public-only context for unpaid-tier use), then a local FAQ fallback. API keys are supplied only through server environment secrets; no key is included in this repository.

The application does not currently include a payment gateway/webhook, owner email/SMS notifications, antivirus scanning service, automatic Google/Facebook data ingestion, complete translation of every legacy page, or a verified production browser/mobile QA pass. Cloudinary uploads require account credentials; large media storage should be external/persistent. No feature is described as production-live until configured and tested in staging.

## Runtime

- Python 3.10+
- Flask / Flask-SQLAlchemy / SQLAlchemy
- Neon PostgreSQL supported with a pooled `DATABASE_URL` for web requests and a direct `DATABASE_URL_UNPOOLED` for migrations/backups.
- SQLAlchemy connection pool bounded to two persistent connections plus two overflow connections per worker by default, with `pool_pre_ping` to recover from Neon scale-to-zero disconnects.
- Short-lived navigation/API caching, static-asset cache headers, indexed catalog queries and bounded retrieval candidates to reduce repeated database work.
- Redis/Valkey recommended for shared production rate limits
- Cloudinary required for managed product image uploads
- Optional Groq and Gemini API keys for natural-language responses; local FAQ remains available without them
- `pypdf` used for selectable-text PDF knowledge ingestion

## Local setup

```bash
cd backend
python -m venv .venv
. .venv/bin/activate             # Windows: .venv\\Scripts\\activate
pip install -r requirements.txt
cp .env.example .env
```

Set a unique `SECRET_KEY`, a development `DATABASE_URL` or local SQLite URL, and an admin password hash. Generate a hash without placing the clear password in shell history:

```bash
python -c "from werkzeug.security import generate_password_hash; import getpass; print(generate_password_hash(getpass.getpass()))"
```

Set the resulting hash as `ADMIN_PASSWORD_HASH`. Do not configure `ADMIN_PASSWORD`; the application has no default admin password.

For a fresh empty database:

```bash
flask --app app init-db
python app.py
```

`init-db` creates tables, seeds the base navigation categories and registers the supplied AI source links plus owner-provided reference notes. To re-run only the AI seed safely:

```bash
flask --app app seed-ai-knowledge
```

## Existing PostgreSQL database migration

Back up first, then apply migrations in order:

```bash
DATABASE_URL_UNPOOLED="$DATABASE_URL_UNPOOLED" ./scripts/backup_db.sh
DATABASE_URL_UNPOOLED="$DATABASE_URL_UNPOOLED" ./scripts/migrate_neon.sh
flask --app app seed-ai-knowledge
flask --app app check-db
```

Do not run `db.create_all()` as a substitute for altering existing production tables; the SQL migration adds the new columns and tables safely. Verify `/api/health` after deployment.

## Configure the multi-provider AI assistant

The request order is **Groq → Gemini → Local FAQ**.

1. Create a Groq API key and store it as `GROQ_API_KEY` in Render Environment. In Groq Console → Data Controls, enable **Global Zero Data Retention**. Only after confirming that setting is enabled, set `GROQ_ZDR_CONFIRMED=true`. The application deliberately skips Groq until this flag is true.
2. Set `GROQ_MODEL` to a model available on the account's current plan. The default is `openai/gpt-oss-20b`; verify the exact model and free-plan quota in the Groq Console before using it.
3. Create a Gemini API key in Google AI Studio and store it as `GEMINI_API_KEY`. The default model is `gemini-3.8-flash`; verify that it is available to your AI Studio project.
4. Gemini unpaid-tier prompts may be used by Google to improve products and may be reviewed by people. To limit exposure, the application sends Gemini only the current question after common phone/email redaction and public product/manufacturer context. It does not send chat history, internal shop notes, supplier-confidential information, customer records or admin Q&A to Gemini. Do not encourage customers to enter personal/order details in chat.
5. Keep `AI_LOCAL_FAQ_ENABLED=true`. Fixed store answers and high-confidence admin-entered Q&A are handled locally before external calls and remain available as the final fallback.
6. The router does not retry a failed provider automatically. It records a per-process cooldown and tries the next provider. Cooldown state is per Gunicorn worker and resets after worker restart/deploy.
7. Use `python scripts/test_ai_providers.py` for a configuration-only check. Use `python scripts/test_ai_providers.py --live` only when you intend to send a tiny generic `Reply with exactly: OK` prompt and consume provider quota. Groq is skipped unless the ZDR flag is confirmed.
8. Never paste keys into chat, browser code, source files, logs or Git. Store them only in Render Environment.

The shared customer-support rules and retrieval layer are the same across providers, but data scope is intentionally different: Groq gets approved internal shop knowledge only after ZDR confirmation; unpaid Gemini gets public-only context; local FAQ can use approved admin Q&A without an external API.

## Production environment

Set these via the hosting provider's secret manager, not by uploading `.env`:

- `APP_ENV=production`
- `SECRET_KEY` — newly generated random secret; rotate the one exposed in the original archive/history
- `DATABASE_URL` — Neon pooled PostgreSQL URL (host contains `-pooler`) with `sslmode=require`
- `DATABASE_URL_UNPOOLED` — Neon direct PostgreSQL URL (no `-pooler`), used only for migrations and `pg_dump`/`pg_restore`
- `DB_POOL_SIZE=2`, `DB_MAX_OVERFLOW=2`, `DB_POOL_TIMEOUT=20`, `DB_CONNECT_TIMEOUT=10` — bounded app connection pool defaults; keep small with Neon PgBouncer
- `ADMIN_PASSWORD_HASH` — new hash for a new admin password
- `ALLOWED_HOSTS` — comma-separated production hostnames
- `SITE_URL=https://your-real-domain`
- `GROQ_API_KEY`, `GROQ_MODEL`, `GROQ_ZDR_CONFIRMED`, `GEMINI_API_KEY`, `GEMINI_MODEL`, `AI_PROVIDER_TIMEOUT_SECONDS`, `AI_MAX_OUTPUT_TOKENS`, `AI_LOCAL_FAQ_ENABLED`
- `RATELIMIT_STORAGE_URI` or `REDIS_URL` — shared Redis/Valkey URI for multi-worker limits
- `CLOUDINARY_CLOUD_NAME`, `CLOUDINARY_API_KEY`, `CLOUDINARY_API_SECRET` for product image uploads
- `PHONE_NUMBER=+880 1921-515615`, `WHATSAPP_NUMBER=8801921515615`, `STORE_EMAIL=info.sototamachineries@gmail.com`
- `CUSTOMER_VIDEO_UPLOADS_ENABLED=false` unless persistent private media storage and malware scanning/review are configured
- `PRIVATE_UPLOAD_FOLDER` — writable persistent private disk if video uploads are deliberately enabled

## Neon Free database setup (permanent free plan, not unlimited)

1. Create a Neon account at https://console.neon.tech/ and create a PostgreSQL project. For a Bangladesh audience, choose the Singapore region (`aws-ap-southeast-1`) when offered.
2. In Neon Console, open **Connect**. Copy the **pooled** connection string (hostname contains `-pooler`) into `DATABASE_URL`. Keep TLS enabled with `sslmode=require`; leave `channel_binding=require` if the console supplies it.
3. Switch the connection pooling toggle off (or select Direct) and copy the **direct** connection string into `DATABASE_URL_UNPOOLED`. Never use the direct URL for normal web requests.
4. Set both variables in your hosting provider's secret/environment settings. Do not commit either value to Git or paste it into chat.
5. Before starting the web service, create a database backup, then run `./scripts/migrate_neon.sh` using `DATABASE_URL_UNPOOLED`. Run `flask --app app seed-ai-knowledge` and `flask --app app check-db`.
6. Use `DATABASE_URL` for the Flask app and start Gunicorn with the configured workers/threads. Check `https://<your-domain>/api/health`.
7. Set monthly alerts in Neon and schedule offsite database backups. Test restoring one backup to a separate Neon branch/project.

Neon's current Free plan is a non-expiring $0 plan, not a 30-day trial. Its documented limits are 100 CU-hours per project per month, 1 GB Postgres storage per project (20 GB total across projects), 5 GB public network transfer per project per month, and 10 branches per project. Compute scales to zero after five minutes of inactivity and resumes on the next monthly allowance window after usage limits are reached; exceeding storage limits blocks additional writes. Neon states that limit exhaustion does not delete stored data. The Free plan has no uptime SLA and is designed for prototypes, side projects and small teams. It is therefore not unlimited or guaranteed uninterrupted production hosting. Check https://neon.com/docs/introduction/plans for current terms before launch.

The app's connection pool is deliberately small to reduce connection churn and Neon compute pressure. `pool_pre_ping` checks connections after Neon suspends and resumes compute. Do not use a cron job or repeated health checks to defeat Neon's scale-to-zero behavior. The first database request after inactivity may be slower while compute resumes.

## Run and check

Development:

```bash
flask --app app run
```

Production example:

```bash
gunicorn --workers 2 --threads 4 --timeout 60 app:app
```

Health / public metadata endpoints: `/api/health`, `/robots.txt`, `/sitemap.xml`, `/privacy`, and `/llms.txt`.

Before launch, test HTTPS, headers, admin authorization, CSRF, rate limits, uploads, backup restoration, database migration, AI provider errors, data privacy and responsive desktop/mobile layouts on the real staging host. An AI checklist is not a professional penetration test.

## Security notes

- Original `.env` credentials were included in the uploaded project and Git history. Rotate them before deployment and rewrite affected Git history. The release archive excludes `.env` and `.git`, but cannot sanitize an already-pushed remote repository.
- Customer chat is not persisted as a transcript by default. A lead is stored only when the visitor submits the callback or Send Query form.
- Customer-uploaded videos remain disabled by default. Do not enable without private persistent storage, moderation and antivirus controls.
- The CSP retains compatibility for some legacy inline event handlers. A complete strict CSP requires refactoring those legacy handlers into external scripts.
- Production rate-limits are process-local unless Redis/Valkey is configured.
- No payment gateway or payment callback is present; inquiries and pre-orders are not payment-confirmed orders.
