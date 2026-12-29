# Release Runbook — M/s Sotota Machineries

## 0. Before any deployment

1. Rotate the credentials exposed in the uploaded `.env` and the repository's historical `.env`: Flask signing key, PostgreSQL password, admin password and Cloudinary API key/secret. Create a new `ADMIN_PASSWORD_HASH`; never restore the old cleartext admin password.
2. Rewrite the backend Git history to remove `.env` after rotating it. From the backend repository, use a reviewed `git filter-repo --path .env --invert-paths` procedure, then force-push all affected refs/tags after coordinating with collaborators. The delivered release package has no `.git` history, but that does not clean your remote repository.
3. Create Neon PostgreSQL and a separate test branch/database. Use Singapore (`aws-ap-southeast-1`) if available. Keep the pooled and direct provider URLs in Render's secret environment settings, not in source files.

## 1. Hosting and database decision — Neon Free

Neon Free is a **permanent $0 plan, not a 30-day trial**, but it is not unlimited and does not provide a production uptime SLA. Neon’s current documentation (updated 23 December 2026) lists 100 CU-hours of compute/project/month, 1 GB PostgreSQL storage/project (20 GB total across projects), 5 GB public network transfer/project/month, and up to 10 branches/project. Compute scales to zero after 5 minutes of inactivity. Compute and network allowances reset monthly; storage is a continuing cap. If compute or network allowance is exhausted, that project is suspended/restricted until the next monthly period or an upgrade. If storage is full, writes that increase storage fail. Neon says usage-limit exhaustion does not delete stored data. The Free plan is positioned for prototypes, side projects and small teams; it has no uptime SLA. Review https://neon.com/docs/introduction/plans.

For visitors in Bangladesh, choose Neon's Singapore region (`aws-ap-southeast-1`) if available for the project. This is a sensible nearby-region default; verify real latency from your deployed host.

**Connection strings:** use Neon's pooled URL (hostname includes `-pooler`) as `DATABASE_URL` for Flask web traffic. Use the direct, non-pooled connection as `DATABASE_URL_UNPOOLED` for schema migrations, `pg_dump` and `pg_restore`. The app requires TLS (`sslmode=require`) and has a small bounded SQLAlchemy pool (`pool_size=2`, `max_overflow=2` per worker), `pool_pre_ping`, and a short connection recycle interval to recover from scale-to-zero disconnects. Migration/backup scripts reject a Neon `-pooler` endpoint.

Render Free web services may independently spin down after 15 minutes of inactivity and have ephemeral filesystems. Neon does not make the web host permanent or keep the Flask app awake. Keep SQLite, private uploads and backups off ephemeral hosting storage; use Neon for PostgreSQL and Cloudinary/object storage for product media. A first request after Neon has suspended may take longer while the database resumes. Never hammer `/api/health` to bypass scale-to-zero.

## 2. Configure environment

Copy `backend/.env.example` only for local development. In production, configure these in the host's secret manager:

- `APP_ENV=production`
- `SECRET_KEY` = a newly generated random signing secret
- `DATABASE_URL` = Neon pooled PostgreSQL URL (hostname contains `-pooler`) with TLS
- `DATABASE_URL_UNPOOLED` = Neon direct non-pooled PostgreSQL URL for migrations and backups only
- `DB_POOL_SIZE=2`, `DB_MAX_OVERFLOW=2`, `DB_POOL_TIMEOUT=20`, `DB_CONNECT_TIMEOUT=10` (safe bounded defaults; set only if you need to tune)
- `ADMIN_PASSWORD_HASH` = Werkzeug hash generated from a new strong password
- `ALLOWED_HOSTS` = exact production hostnames, comma-separated
- `SITE_URL=https://<your-domain>`
- `RATELIMIT_STORAGE_URI` or `REDIS_URL` = shared Redis/Valkey URI for multi-worker rate limiting
- `CLOUDINARY_CLOUD_NAME`, `CLOUDINARY_API_KEY`, `CLOUDINARY_API_SECRET` only when product image uploads are required
- `OPENAI_API_KEY` for the server-side bilingual AI assistant; optionally set `OPENAI_MODEL` to a model available to your API account
- `PHONE_NUMBER=+880 1921-515615`, `WHATSAPP_NUMBER=8801921515615`, `STORE_EMAIL=info.sototamachineries@gmail.com`
- Keep `CUSTOMER_VIDEO_UPLOADS_ENABLED=false` unless a persistent private media location is configured. If enabling it, set `PRIVATE_UPLOAD_FOLDER` to a writable non-public persistent disk and arrange antivirus scanning/regular review first.

Generate a new secret:

```bash
python -c "import secrets; print(secrets.token_urlsafe(48))"
```

Generate the admin hash (password is read interactively):

```bash
python -c "from werkzeug.security import generate_password_hash; import getpass; print(generate_password_hash(getpass.getpass()))"
```

The app refuses production startup when PostgreSQL, canonical HTTPS `SITE_URL` or `ALLOWED_HOSTS` is missing. TLS must terminate at the configured hosting proxy. The app redirects HTTP to the canonical HTTPS origin and adds HSTS only on secure production requests.

## 3. Install, migrate and launch

```bash
cd backend
python -m venv .venv
. .venv/bin/activate
pip install -r requirements.txt
```

For a fresh empty Neon database:

```bash
flask --app app init-db
./scripts/migrate_neon.sh
flask --app app seed-ai-knowledge
flask --app app check-db
```

For an existing database, take a backup first, then apply the non-destructive migrations:

```bash
DATABASE_URL_UNPOOLED="$DATABASE_URL_UNPOOLED" ./scripts/backup_db.sh
# If PRIVATE_UPLOAD_FOLDER is customized in the app, export that same value first.
DATABASE_URL_UNPOOLED="$DATABASE_URL_UNPOOLED" ./scripts/migrate_neon.sh
flask --app app seed-ai-knowledge
flask --app app check-db
```

`migrate_neon.sh` applies migrations `001`, `002` and `003` through the direct endpoint. Migration `003` adds safe-to-repeat performance indexes. For fresh databases, `init-db` creates the model tables before the same migration script adds supporting indexes. The `seed-ai-knowledge` command is safe to re-run and adds only missing source URLs / content hashes.

Deploy with:

```bash
gunicorn --workers 2 --threads 4 --timeout 60 app:app
```

Do not use `python app.py` for production. The new public booking references have a date prefix and 144 bits of random token entropy. Existing legacy four-digit references are rejected by public lookup/confirmation routes; customer service should handle those manually.

## 4. AI knowledge setup and admin operation

1. Create an API key in the OpenAI Platform and store it as `OPENAI_API_KEY` in the hosting provider's secret manager. Do not place it in source code, `.env` in Git, the browser, or the floating chat script. AI API usage is billed/limited separately from this repository; set provider-side usage controls and monitor it.
2. Confirm `OPENAI_MODEL` is available to your API account. The example is `gpt-6.3-astra`; change it if your account uses another supported Responses API model.
3. Run the `002_ai_catalog_and_inquiries.sql` migration and `flask --app app seed-ai-knowledge` before deploying the application version that expects the new tables.
4. Sign in and open `/admin/ai`. The register includes the 43 manufacturer / Facebook references from the master prompt. Fetch approved-domain HTML links individually; newly fetched pages are pending and do not enter AI answers until an administrator checks and approves them.
5. Facebook sources require manual review or an owner-provided export. Source PDFs must be uploaded through the PDF field in the knowledge studio (selectable text only; 8 MB and 80-page limits). Scanned PDFs require a separate OCR workflow. Never scrape Facebook behind a login or copy a third party's restricted content without permission.
6. Add current products with factual brand/model/specification details and update the stock status in the product manager. Unknown status means the assistant must not claim stock. Add Q&A entries for shop-specific after-sales and operating policies.
7. Test in staging with questions in English, Bangla and Banglish; requests for prices/deposits; wrong or unknown models; low-quality source text; prompt injection; and a customer callback submission. Check `/admin/inquiries` and CSV export.

The implementation uses retrieval-augmented generation (keyword matching across live product records, approved source documents and admin Q&A). It does not fine-tune the language model or update model weights. It also does not yet use a vector embedding database. The selected source information must be kept current and manually approved.

## 5. Media and quota planning

Product image upload is server-side to Cloudinary; customer videos are disabled by default and local private media requires a persistent disk. Cloudinary's currently published Free plan includes **25 monthly credits**, not unlimited transformations/storage. Monitor usage, set alerts, and choose a paid/object-storage plan if the media volume exceeds the Free allowance. See [Cloudinary pricing](https://cloudinary.com/pricing).

The updated repository supports a primary image, two legacy extra image fields, and additional admin-managed gallery image records. Uploads use Cloudinary when configured; drag ordering and removal are available in the product admin. A browser-side WebP/AVIF compression pipeline and quota telemetry are not included. A full antivirus scanning service is not included. Do not enable customer video uploads until private persistent storage and malware scanning are arranged.

The updated application also contains category/subcategory CRUD, the public database-driven `/catalog` page, AI Knowledge Studio (`/admin/ai`), lead inbox (`/admin/inquiries`), and Send Query (`/send-query`). New features still require database migration and staging validation before production use.

## 6. Performance and database efficiency

- Use the Neon pooled `DATABASE_URL` for web requests and keep Gunicorn worker/thread count modest. Default SQLAlchemy pool is two connections plus two overflow connections per worker.
- Apply migration `003_neon_performance_indexes.sql` to accelerate catalogue shelves, categories, subcategories, and approved AI knowledge lookups.
- Navigation categories are cached for 20 seconds per process; `/api/products` and `/api/categories` responses allow a 20-second browser/proxy cache; static assets are cached for one hour with stale-while-revalidate.
- AI retrieval eagerly loads product categories and caps candidate sets (500 products, 250 approved knowledge documents, 200 Q&A records) to bound per-request work. For larger inventories, plan a proper PostgreSQL full-text/embedding index rather than raising these caps blindly.
- Neon autosuspend after five idle minutes is a Free-plan behavior, not a misconfiguration. A first request after idle may be slower. The connection pre-ping and frontend retry/loading states help recover; they cannot eliminate cold starts.
- Do not set frequent cron pings to keep Neon or Render Free awake. Use `/api/health` for monitoring and alerting only.

## 7. Uptime monitoring and backup/restore

- Configure an external monitor to check `https://<your-domain>/api/health` and alert on non-200 responses. Use it for monitoring/alerting; do not rely on repeated requests to defeat the hosting provider's free-tier sleep policy.
- Schedule `backend/scripts/backup_db.sh` via the host scheduler or a secure operations machine. Pass the same `PRIVATE_UPLOAD_FOLDER` used by the web app so the private media directory is backed up. Copy backups offsite to encrypted, access-controlled storage; set a retention schedule.
- Keep media backups separate from the DB dump. Cloudinary media needs its own account-level recovery/backup policy. Private local videos need a persistent disk and backup copy.
- Test restore to a separate staging database with `backend/scripts/restore_db.sh`; verify product/catalog data, bookings, reviews, approved media, and `/api/health` before switching production traffic.

## 8. Final production smoke checks

1. Confirm HTTP redirects to the exact canonical HTTPS hostname; verify certificate and no mixed content.
2. Check CSP, HSTS, X-Frame-Options, X-Content-Type-Options and Referrer-Policy in response headers.
3. Request `/api/health`, `/robots.txt`, `/sitemap.xml`, `/llms.txt` and `/privacy`.
4. Confirm `/catalog`, `/send-query`, `/admin/ai`, `/admin/inquiries` and `/admin/catalog-structure` work for the appropriate user roles. Verify AI answers cite approved links and refuse all price/deposit requests.
5. Confirm unauthenticated requests to every `/admin/*` management route are redirected to login.
6. Confirm login rejects a wrong password, accepts the configured password hash, and logout is a CSRF-protected POST.
7. Submit each public form with a valid CSRF token; then test missing/expired CSRF, filled honeypot, invalid quantity/phone, oversized file, mismatched file signature and rate limit behavior.
8. Create two test bookings and verify neither customer can access the other's confirmation by changing references.
9. Verify customer video uploads remain disabled unless persistent storage and malware controls are ready; pending media must not be served publicly.
10. Run `pip-audit`, dependency update checks, and a human security review. Test backup restore into an isolated database.
11. Inspect desktop and mobile layouts with real browsers and real content. This package has not had browser-based responsive QA in this tool session.

## Local environment file and Git ignore verification

For local development, create **`backend/.env`** by copying `backend/.env.example` while working inside the `backend/` directory. Add the Neon pooled URL as `DATABASE_URL` and the non-pooled direct URL as `DATABASE_URL_UNPOOLED`. Do not commit the real file. The root `.gitignore` and `backend/.gitignore` both ignore `.env` and `.env.*` files and explicitly allow `.env.example`. Production values belong in Render's Environment settings, not in the ZIP or repository.

The original standalone site pages have been restored under `frontend/`. The live V3 Flask frontend remains `backend/templates/` plus `backend/static/`; the standalone HTML files are preserved for reference/design reuse and are not yet connected to the Flask API or Neon. The former static `frontend/admin.html` used a browser-side hardcoded password and has been replaced with a safe link to the protected server-side `/admin/login` route.
