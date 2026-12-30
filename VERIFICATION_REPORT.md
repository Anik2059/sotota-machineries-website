# Verification Report — M/s Sotota Machineries (v3 Neon performance update)

Date: 29 December 2026

## Static checks executed in this update

| Check | Result | Detail |
|---|---|---|
| Python syntax | PASS | `compileall` passed for `app.py`, `models.py` and `ai_support.py`. |
| Jinja template syntax | PASS | All 45 HTML templates parsed successfully. |
| JavaScript syntax | PASS | Node `--check` passed for `static/js/assistant.js` and `static/js/main.js`. |
| Shell script syntax | PASS | `bash -n` passed for backup, restore and new Neon migration scripts. |
| POST form CSRF coverage | PASS | Static template scan confirmed all 41 POST forms include CSRF fields (52 forms total). |
| Neon wiring assertions | PASS | Static assertions confirmed pooled/direct URL handling, pool settings, health latency field, cache headers and bounded AI retrieval. |
| Migration package | PASS | Migration `003_neon_performance_indexes.sql` and `scripts/migrate_neon.sh` included in the release. |
| Archive integrity | PASS | ZIP test passed; archive contains no `.env`, `.git`, `__pycache__`, `.pyc`, SQLite DB, backup dumps or upload payloads. |

## v3 changes included

- Neon pooled URL (`DATABASE_URL`) is required for production web requests when host is Neon (`-pooler` and TLS checked); direct URL (`DATABASE_URL_UNPOOLED`) is reserved for migrations/backups.
- SQLAlchemy pool defaults: two connections plus two overflow per worker, bounded timeout, connect timeout, `pool_pre_ping`, LIFO and 240-second recycle. This is deliberately conservative with Neons server-side PgBouncer.
- New repeatable `backend/migrations/003_neon_performance_indexes.sql` indexes frequently filtered/sorted catalogue, category, subcategory and knowledge rows.
- New `backend/scripts/migrate_neon.sh` validates the direct endpoint and applies migrations `001`, `002`, `003` in order.
- Backup/restore scripts prefer the direct endpoint and reject Neon pooled URLs.
- `/api/health` returns database provider and probe latency without exposing credentials or full connection strings; new `flask --app app check-db` prints safe diagnostic information.
- Global navigation categories are cached for 20 seconds per worker; public product/category APIs are cacheable for 20 seconds; static assets use one-hour caching with stale-while-revalidate.
- AI retrieval joins product categories, filters by likely query terms and bounds candidate records rather than loading unbounded catalogue and knowledge tables.
- Runbook now gives Neon Free limits, Singapore-region guidance for Bangladesh, and separate fresh/existing database migration steps.

## Not verified — owner account / live staging required

| Test | Result | Why |
|---|---|---|
| Create Neon project | NOT DONE | Requires the users Neon account and acceptance of provider terms. |
| Real Neon connectivity / migration | NOT RUN | No Neon URLs or credentials were supplied. `DATABASE_URL` and `DATABASE_URL_UNPOOLED` must be set in the users secret manager. |
| PostgreSQL migration and real backup/restore | NOT RUN | Requires `psql`, `pg_dump`, `pg_restore`, and a real Neon database. |
| Flask startup / runtime test client | BLOCKED | Flask, Flask-SQLAlchemy, Flask-WTF, Flask-Limiter and psycopg2 are not installed in this restricted runner; package-index download was unavailable. |
| Groq/Gemini API authentication / model availability | NOT RUN | Requires the users own API key and billing/project access. |
| Cloudinary uploads | NOT RUN | Requires the users Cloudinary account credentials. |
| Browser/mobile QA, HTTPS and penetration test | NOT RUN | Requires a deployed staging host and human security review. |

## Neon Free plan warning

Neon Free is a permanent $0 plan, not a 30-day trial, but it is not unlimited. Current provider documentation lists 100 CU-hours/project/month, 1 GB PostgreSQL storage/project (20 GB account total), 5 GB public network transfer/project/month, and 10 branches/project. Compute scales to zero after five minutes idle. Exhausting compute or egress pauses/restricts the project until the next monthly window or upgrade; storage exhaustion blocks additional writes. Neon says usage-limit exhaustion does not delete data. Free has no uptime SLA and is positioned for prototypes, side projects and small teams. Re-check live terms at https://neon.com/docs/introduction/plans.

## Release decision

**Not approved for production yet.** Code and static checks are updated for Neon and query efficiency, but the Neon account is not created or connected. Before launch: rotate the credentials exposed in the original `.env` and Git history; create Neon in Singapore if available; configure pooled/direct URLs in the hosts secrets; migrate and restore-test; set usage alerts and offsite backups; then complete staging runtime, AI, browser, HTTPS and security checks.

## Full-project merge and repository hygiene checks

| Check | Result | Detail |
|---|---|---|
| Original standalone frontend restored | PASS | All 12 original `frontend/*.html` page paths are present in the merged release. |
| Active frontend identified | PASS | Flask-served UI remains in `backend/templates/` and `backend/static/`; standalone HTML folder is preserved separately and is not represented as API-integrated. |
| Static admin password removed | PASS | The old static admin demo and duplicated `adminPass` config value were removed; `frontend/admin.html` now links to the server-side `/admin/login` route. |
| Business contacts aligned | PASS | Restored frontend uses the verified +880 1921-515615 number and the official SototaMachineries Facebook page; old number/page identifier not found. |
| `.env` ignore rules | PASS | Tested with `git check-ignore`: root, backend and frontend `.env` and `.env.*` paths are ignored; `.env.example` files remain trackable. |
| Secret file exclusion | PASS | No real `.env` file is packaged; `backend/.env.example` contains placeholders only. |
| Frontend HTML parse | PASS | All restored HTML files parse with Python's HTML parser. |

## Additional frontend note

The `frontend/` directory is the original static HTML set. The application actually connected to the Flask backend, Neon database, AI assistant and secure admin panel is served by Jinja templates under `backend/templates/` and assets under `backend/static/`. The static pages should not be deployed as a separate production frontend until they are intentionally wired to the APIs and tested.
