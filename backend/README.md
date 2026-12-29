# M/s Sotota Machineries — Flask business website

Business website for **M/s Sotota Machineries (মেসার্স সততা মেশিনারিজ)**, Station Road, Jamalpur, Bangladesh 2000.

## What this release includes

- Existing Flask/Jinja storefront and pre-book/pre-order workflows, with additional admin security hardening.
- AI sales assistant endpoint and floating public chat widget using the OpenAI Responses API. The API key stays server-side.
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

The AI service requires an OpenAI API key and separate API billing/limits configured outside this repository. No API key is included. If `OPENAI_API_KEY` is absent, the chat widget gives a clear contact fallback rather than a mock answer.

The application does not currently include a payment gateway/webhook, owner email/SMS notifications, antivirus scanning service, automatic Google/Facebook data ingestion, complete translation of every legacy page, or a verified production browser/mobile QA pass. Cloudinary uploads require account credentials; large media storage should be external/persistent. No feature is described as production-live until configured and tested in staging.

## Runtime

- Python 3.10+
- Flask / Flask-SQLAlchemy / SQLAlchemy
- Neon PostgreSQL supported with a pooled `DATABASE_URL` for web requests and a direct `DATABASE_URL_UNPOOLED` for migrations/backups.
- SQLAlchemy connection pool bounded to two persistent connections plus two overflow connections per worker by default, with `pool_pre_ping` to recover from Neon scale-to-zero disconnects.
- Short-lived navigation/API caching, static-asset cache headers, indexed catalog queries and bounded retrieval candidates to reduce repeated database work.
- Redis/Valkey recommended for shared production rate limits
- Cloudinary required for managed product image uploads
- OpenAI API key required for AI responses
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

## Configure the AI assistant

1. Create an API key in your OpenAI Platform account and set `OPENAI_API_KEY` in the host's secret manager. Never paste it into a browser, chat widget, Git repository or source file.
2. Set `OPENAI_MODEL` to an API model available to your account. The provided example defaults to `gpt-6.3-astra`; confirm model access before launch.
3. Run the migration and `flask --app app seed-ai-knowledge`.
4. Sign in to `/admin/ai`. Import manufacturer HTML links one at a time, upload reviewed PDFs or paste your shop-approved content, and approve every source before it can be retrieved by the assistant.
5. Add shop-specific Q&A for warranty, service, accepted order types, delivery coverage and escalation rules. Never add customer-facing prices or secrets.
6. Add the actual products and keep each product's stock status updated in `/admin/products`. The assistant treats unknown availability as unconfirmed.
7. Test English, Bangla and Banglish questions in staging, including adversarial price requests, prompt-injection content, unknown product specs, and requests for stock confirmation.

The admin screens are `/admin/ai`, `/admin/inquiries` and `/admin/catalog-structure`. Public catalogue browsing is `/catalog`; customer leads use `/send-query`.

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
- `OPENAI_API_KEY` and optionally `OPENAI_MODEL`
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
