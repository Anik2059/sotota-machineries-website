# Security Audit Matrix — M/s Sotota Machineries (v3 implementation)

Audit basis: the five prompts in **Website Launch: 5 Security Check Prompts** (28 December 2026), plus the supplied Sotota Machineries master engineering prompt. This is a source/configuration review and static verification, **not** a penetration test, live deployment test, or security certification.

Status meanings: **Implemented in source** means code/config exists; **Owner action** means an external credential, host, account, or human decision is required; **Partial** means further code or live verification is needed; **Not implemented** means the feature is absent.

## 1. Secret leak check

| PDF control | Status | Evidence in v2 source | Remaining action |
|---|---|---|---|
| Move hard-coded secrets into environment variables | Implemented in source | `backend/app.py:54-60, 142-143` reads `SECRET_KEY`, `ADMIN_PASSWORD_HASH` and Groq/Gemini provider configuration from environment; database and Cloudinary configuration are environment-based. | Rotate credentials from the original uploaded `.env`; do not reuse them. |
| Ensure secrets never reach browser bundles/source maps | Implemented in source | `backend/ai_provider_router.py` reads Groq/Gemini keys server-side; `backend/static/js/assistant.js` sends only same-origin requests. Gemini receives only redacted current questions and public-only catalogue/manufacturer context; Groq is disabled until Global ZDR confirmation. No source maps or JS public-prefixed secrets are included. | Inspect built hosting output and browser source after deployment. |
| Keep email/payment/AI/SMS/database credentials server-side | Implemented for current integrations | `backend/.env.example`; `backend/app.py:38-43, 141-143, 1284-1298`. No payment or outbound SMS/email provider is integrated. | Add any provider secret to hosting secret manager only if later integrated. |
| Supabase/Firebase RLS/security rules | Not applicable | Current code uses SQLAlchemy/PostgreSQL, not browser-accessible Supabase/Firebase tables or buckets. | Reassess if switching to direct client-side Supabase/Firebase access. |
| `.env` ignored and placeholder-only example supplied | Implemented in source | Root/backend `.gitignore` plus `backend/.env.example`. Release ZIP excludes `.env` and `.git`. | Keep all environment files out of commits and deployment archives. |
| Remove secrets/PII from logs and errors | Partial | Generic assistant/API errors and suppressed exception details in `backend/app.py:1284-1301, 1316-1322, 1338-1343, 1688-1698`. | Review hosting access logs and future integrations; never log request bodies, chat histories, tokens, or DB URLs. |
| Rotate every credential exposed in source or Git history | Owner action — critical | The uploaded original archive contained a populated `.env`; Git history contained `.env` in 23 historical commits. The release ZIP does not clean the owner's remote repository. | Rotate Flask secret, DB password, admin password, Cloudinary key/secret and any other values found in the original `.env`. Rewrite remote Git history, invalidate old credentials and old clones. |

## 2. Visitor data and privacy check

| Data source | Data collected | Storage / access | External sharing | Current control / remaining action |
|---|---|---|---|---|
| Existing booking/pre-order forms | Customer name, phone, district/address, product, quantity, order notes and related fields | PostgreSQL; authorized admin screens | No payment provider is connected | CSRF, honeypot/rate limits and server validation; verify retention and actual database access in staging. |
| Reviews and media | Reviewer name/location/rating/text; customer video metadata/files | PostgreSQL; private video directory and admin approval | Cloudinary for product images when configured | Video uploads are disabled by default; no antivirus service is included. Keep disabled until private persistent storage and scanning are ready. |
| Floating AI chat | User message and up to six recent browser-supplied messages | Not stored as a chat transcript in the site database by default | Groq receives redacted chat context and approved retrieval only after Global ZDR confirmation; unpaid Gemini receives the redacted current question and public-only product/manufacturer context, with no chat history or internal Q&A | See `backend/app.py:1257-1304`, `backend/static/js/assistant.js`, and `backend/templates/privacy.html`. Add Groq/Gemini provider keys only in hosting secrets; review provider data controls and disclose any changes. |
| AI callback / Send Query | Name, phone, district, requested product, order type, language, follow-up priority and optional conversation summary | PostgreSQL `customer_inquiries`; authorized `/admin/inquiries` | No automatic external notification is configured | `backend/app.py:1306-1354`; CSRF, honeypot/rate limit for public form, server validation and explicit submission. Staff follow-up is manual via phone/WhatsApp. |
| AI knowledge uploads | Admin-provided text or selectable-text PDF, source URL and extracted content | PostgreSQL `knowledge_documents`; signed-in admin review | Relevant approved excerpts may be sent to Groq after Global ZDR confirmation; unpaid Gemini receives only public external references, never admin-entered Q&A or internal shop notes | `backend/app.py:1408-1455`, `backend/templates/admin/ai_studio.html`; pending review by default, approval required before retrieval. Do not upload customer secrets or restricted material. |
| Admin login | Password submitted through login form; signed session cookie | Password hash stored in host environment; session cookie | None | Hash-only admin auth, rate limiting, HttpOnly/Secure-in-production/SameSite cookie settings. No password reset workflow is present. |
| Product images | Uploaded image bytes or external image URL | Server-side Cloudinary upload; URL and gallery metadata in PostgreSQL | Cloudinary when configured | Image type/signature and size checks; Cloudinary API credentials are server-only. Browser-side WebP/AVIF compression and quota telemetry are not included. |
| Third-party assets/social/maps | Browser technical data when loaded/used | Provider-operated | cdnjs, Facebook, WhatsApp, Google Maps as used | Disclosed in `backend/templates/privacy.html`; reevaluate if analytics/ads/pixels are added. |

**Privacy policy:** `/privacy` now describes Groq/Gemini processing and unpaid Gemini data-use limits, the difference between chat and explicitly submitted leads, database access, Cloudinary, local language preference, and contact-based correction/deletion requests. No non-essential analytics tracker or consent banner was found/wired; reassess legal requirements before adding analytics or advertising cookies.

## 3. Pre-launch check

| PDF control | Status | Evidence / owner action |
|---|---|---|
| HTTPS, HTTP redirect, HSTS, no mixed content | Partial | Production redirect/HSTS middleware and environment controls are in `backend/app.py`; real DNS, TLS, trusted proxy and `SITE_URL` must be configured and tested. |
| CSP and security headers | Partial | `backend/app.py` configures CSP, frame protection, nosniff and referrer policy; legacy inline event handlers still require compatibility allowance. Remove `script-src-attr 'unsafe-inline'` after refactoring old inline handlers. |
| Remove test/demo/debug/source-map material | Partial | Release ZIP omits Git metadata, `.env`, virtual environments, caches, SQLite DB/backups and uploads. Owner must inspect actual live DB and host filesystem for demo content. |
| Friendly 404/500 pages | Implemented in source | `backend/app.py:1688-1705` generic error handlers/templates. |
| Restrict CORS | Implemented in source | No permissive CORS middleware or wildcard configuration; APIs are same-origin. Reassess if a public cross-origin API is added. |
| Update vulnerable packages | Partial | `backend/requirements.txt` refreshed and includes `pypdf` and uses standard-library HTTP calls for the providers; package-index network was unavailable here, so install and `pip-audit` were not executed. |
| Automated backups and restore instructions | Partial | `backend/scripts/backup_db.sh`, `restore_db.sh`, `backend/migrations/002_ai_catalog_and_inquiries.sql`, and `RELEASE_RUNBOOK.md`. Scripts pass Bash syntax checks; no real owner DB backup/restore was run. |
| robots, sitemap, titles, descriptions, mobile layout | Partial | `backend/app.py:1672-1687`, `backend/templates/base.html`, page templates: robots, sitemap including dynamic catalog categories, canonical/OG/Twitter tags, HardwareStore JSON-LD, and llms.txt. Product schema is basic; FAQPage schema, full translation and browser-based responsive QA remain incomplete. |

## 4. Forms, admin panel and payment check

| PDF control | Status | Evidence / owner action |
|---|---|---|
| Validate inputs server-side; stop SQLi/XSS | Partial | SQLAlchemy parameterized ORM queries, Jinja autoescaping, input bounds and server-side phone/product checks; see `backend/app.py:1316-1343, 1408-1554`. The older product popup was changed to assign spec strings with `textContent` instead of interpolating them into HTML. Still perform live security tests. |
| CSRF, spam protection and rate limits | Partial | Global CSRFProtect plus honeypots/rate limits on public forms and AI endpoints. Static scan: all 41 POST forms contain CSRF fields. No CAPTCHA is integrated; shared production rate limits require Redis/Valkey. |
| Stop public forms from sending email to arbitrary addresses | Not applicable | No public mail-sending endpoint or mail relay is connected. |
| Authorization for admin pages and APIs | Implemented in source | Static route scan found 34/34 admin management routes use `login_required`; only `/admin/login` is intentionally public. New AI, catalog, inquiry and CSV export screens are protected. |
| Remove default passwords and limit failed login | Implemented in source / Owner action | Hash-only `ADMIN_PASSWORD_HASH` configuration and login rate limit; owner must set a newly generated hash and shared Redis storage. |
| Secure password-reset links | Not applicable | No customer/admin password reset feature exists. |
| Prevent IDOR by changing IDs/URLs | Partial | New public booking/preorder references use high entropy and legacy predictable codes are rejected. Admin lead/product routes require login. Must test two different bookings and customer leads against the deployed DB. |
| Server-calculate payments and verify callbacks | Not implemented / Not applicable | No payment gateway, payment webhook, coupon or paid-order transition is connected. Inquiry/pre-order records are not proof of payment. |
| Restrict uploads and prevent code execution | Partial | Product image upload validates image file signatures, allowed formats and size before server-side Cloudinary; knowledge PDF upload validates PDF signature, size and page count; customer video upload remains off by default. Antivirus scanning is not integrated. |

## 5. Attacker's point of view

| Attack question from PDF | Result | Notes |
|---|---|---|
| Open admin pages/APIs without login? | Implemented in source | All 34 admin management routes have `login_required`; runtime tests still required. |
| Read another customer's data by changing ID/URL? | Partial | New booking tokens are high-entropy; legacy predictable tokens rejected. Run staging IDOR tests with at least two independent records. |
| Inject script through forms/search/URL/file names? | Partial | Jinja escaping, server checks, CSRF, image signatures, text-only AI reply rendering; legacy inline handlers/CSP compatibility remain. Product description and source content must continue to be rendered as text. |
| Reach `.env`, `.git`, backups, DB panels or API docs from browser? | Implemented in release archive | The v2 ZIP excludes `.env`, `.git`, virtualenvs, caches and backups. Host root/static configuration must be checked after deployment. |
| Flood forms/uploads or cause API bills? | Partial | AI chat 12/min, AI lead 5/hour, source fetching 10/hour, public form limits, honeypots and upload limits. Redis/Valkey and provider billing/usage controls need owner configuration. |
| Change a price/reuse coupon/get paid content free? | Not applicable | No checkout/payment/coupon or paid-content feature is implemented. AI output guards refuse currency amounts; this is not a payment system. |
| Abuse open redirects or SSRF? | Partial | Manufacturer importer restricts HTTPS to the supplied hostname allowlist, checks public DNS, validates redirect hosts, caps response bytes and refuses Facebook/PDF crawling. Still verify in a professional security review; DNS rebinding and parser edge cases cannot be ruled out by static checks. |

## Master-prompt implementation status

| Requested feature | V2 status | Notes |
|---|---|---|
| EN/বাংলা/Banglish AI assistant | Implemented in source; API key required | Floating widget + multi-provider AI router; bilingual system rules. Staging runtime test still required. |
| Source-grounded product/technical knowledge | Implemented in source, partial coverage | 43 supplied URLs registered and 12 seed notes/documents included. Some curated manufacturer facts are preloaded; all other pages must be imported and approved in Admin. Retrieval currently uses keyword matching, not vector embeddings or fine-tuning. |
| AI knowledge trainer | Implemented in source | `/admin/ai`: add text, upload selectable PDF, fetch approved-domain HTML, approve/unapprove documents, maintain Q&A. Facebook pages are manual review. |
| No price / no false stock claims | Implemented in source | Rules in `backend/ai_support.py:32-82`, retrieval redaction `:84-140, 222-270`, output guard in `backend/app.py:1190-1206`; stock claims come only from live shop product records. |
| Dynamic categories/subcategories | Implemented in source | CRUD `/admin/catalog-structure`, public `/catalog` and category slugs, product assignment. Legacy category pages remain in parallel. |
| Product manager / gallery | Partial implementation | Existing add/edit/archive plus stock, subcategory, note, external reference and multi-image gallery management. Cloudinary credentials required; browser-side compression/quota telemetry are missing. |
| Send Query / lead inbox | Implemented in source | `/send-query`, `/admin/inquiries`, status and priority fields, WhatsApp links and authenticated CSV export. No automatic owner email/SMS alert. |
| Persistent PostgreSQL / migrations / backup | Partial | Migration and scripts provided; owner must provision provider, run migrations and restore-test. |
| SEO/GEO / structured data | Partial | LocalBusiness/HardwareStore NAP schema, canonical/social tags, robots/sitemap/llms and titles. Product/FAQ schema and full translation of every legacy page remain incomplete. |
| Full bilingual website translation | Partial | Header language preference/toggle currently translates primary navigation; not every legacy page's content, forms and admin UI. AI responses themselves are language-aware. |
| Cloudinary image CDN | Partial | Server upload/gallery integration; keys and quotas need configuration. No client-side WebP/AVIF pipeline. |
| Payments/webhooks, antivirus, owner alerts, CAPTCHA, SMS/email automation | Not implemented | Do not enable payment/media workflows until proper provider integrations and human review are in place. |

## Neon database and performance configuration (v3 additions)

| Control | Status | Evidence | Remaining action |
|---|---|---|---|
| Durable hosted PostgreSQL instead of expiring app-host database | Implemented in code / Owner action | `backend/.env.example` separates pooled `DATABASE_URL` from direct `DATABASE_URL_UNPOOLED`; Flask production requires PostgreSQL. | Owner must create a Neon project and insert its two connection strings into the host secret manager. No Neon account/project was created from this coding session. |
| Use Neon PgBouncer for web traffic | Implemented in source | `backend/app.py` validates Neon `-pooler` hostname and TLS in production. | Set the exact pooled URL copied from Neon Console. |
| Use direct Neon endpoint for schema changes / backups | Implemented in source | `backend/scripts/migrate_neon.sh`, `backup_db.sh`, `restore_db.sh` use/reject pooled hostnames for maintenance. | Set `DATABASE_URL_UNPOOLED`; run migrations and a real backup/restore test. |
| Recover after Neon scale-to-zero | Implemented in source | SQLAlchemy `pool_pre_ping`, 240s recycle, bounded pool and connect timeout in `backend/app.py`. | Validate a live request after five minutes idle on the actual host. Cold-start delay remains possible. |
| Improve common catalogue/knowledge query speed | Implemented in source | `backend/migrations/003_neon_performance_indexes.sql`; bounded SQL retrieval with joined product-category loading in `backend/ai_support.py`. | Apply migration on the Neon project and measure actual query latency with the real inventory. |
| Reduce repeat database/static asset work | Implemented in source | 20-second navigation cache; cache headers on product/category APIs; one-hour static asset cache. | Multi-worker navigation cache is process-local and can be stale up to 20 seconds; test on deployment. |
| Prevent free-tier expiry / communicate non-unlimited quota | Owner configuration / documented | `RELEASE_RUNBOOK.md` documents the permanent $0 plan and current compute/storage/egress/branch caps. | Neon Free has no 30-day trial deadline, but it has resource quotas and no uptime SLA; set usage alerts and backups. |

## Release gate

**Not production-approved.** Before public launch: rotate exposed secrets, rewrite remote Git history, provision/configure PostgreSQL and Redis, configure Groq/Gemini keys and confirm Groq Global ZDR as documented in `docs/AI_MULTI_PROVIDER_SETUP.md`, apply both migrations, configure Cloudinary if image uploads are needed, run `seed-ai-knowledge`, approve sources, import real product/stock data, test staging auth/IDOR/CSRF/AI, run a backup restore drill, complete live HTTPS/browser checks and obtain a human security review.

## Additional finding from restoring the original frontend

| Finding | Risk | Remediation in merged release |
|---|---|---|
| Original standalone `frontend/admin.html` used a hardcoded browser-side password and localStorage-only access. Copies of the `adminPass` value also appeared in several public HTML files. | Anyone inspecting frontend source could recover the password; browser-only checks are not real authorization. | Removed all duplicated `adminPass` values and replaced the static admin page with a link to the authenticated Flask `/admin/login` route. Use only the server-side admin panel for management. |
