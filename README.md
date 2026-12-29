# M/s Sotota Machineries — website release candidate v3 — Neon optimized

This release is the Flask/Jinja website in `backend/`. It now includes a server-side bilingual AI sales assistant, approved-source knowledge retrieval, an AI Knowledge Studio, customer inquiry inbox, admin category/subcategory management, a public data-driven catalogue, and product gallery management in addition to the earlier security hardening.

## Run locally

```bash
cd backend
python -m venv .venv
. .venv/bin/activate             # Windows: .venv\\Scripts\\activate
pip install -r requirements.txt
cp .env.example .env
# Set a unique SECRET_KEY, ADMIN_PASSWORD_HASH and (for AI) OPENAI_API_KEY.
flask --app app init-db
python app.py
```

For Neon, use the pooled `DATABASE_URL` for the app and the direct `DATABASE_URL_UNPOOLED` for migrations/backups. After creating a fresh DB, run `flask --app app init-db`, then `./scripts/migrate_neon.sh`, `flask --app app seed-ai-knowledge`, and `flask --app app check-db`. For an existing DB, back it up before migrating. See `backend/README.md` and `RELEASE_RUNBOOK.md` for step-by-step instructions.

## AI knowledge system

The assistant uses retrieval-augmented generation with keyword matching across active catalogue items, approved documents and admin-managed Q&A. The source register includes 43 links from the master prompt and the project seeds 12 curated knowledge notes/documents. Public HTML references must be imported and approved from `/admin/ai`; Facebook and PDFs need manual review/upload. This does not fine-tune model weights, and an OpenAI API key is not included. The store's zero-price policy is encoded in the server-side system rules and output guard.

## Important limitations

This is not a live deployment or a zero-bug certification. Runtime integration and browser QA still need a staging host, dependencies, PostgreSQL/Redis/Cloudinary configuration and an OpenAI API key. Full translation of every legacy page, payment/webhook integration, automated owner email/SMS alerts, CAPTCHA, antivirus scanning, browser-side WebP/AVIF conversion and vector embeddings are not included. Do not enable customer video uploads without persistent private storage and malware scanning.

## Release status

**Not approved for production yet.** Rotate all credentials found in the original uploaded `.env` and Git history, rewrite the affected remote history, apply migrations, configure provider secrets and test in staging before going live.

## Audit documents

- `SECURITY_AUDIT_MATRIX.md` — five PDF security prompts plus master-prompt status.
- `VERIFICATION_REPORT.md` — static checks passed and live tests blocked/not run.
- `backend/migrations/003_neon_performance_indexes.sql` — performance indexes for Neon/PostgreSQL.
- `backend/scripts/migrate_neon.sh` — applies the existing migrations and performance indexes through Neons direct connection.
- `RELEASE_RUNBOOK.md` — setup, migrations, AI training workflow, backups and launch checklist.

## Full project structure

- `backend/` — Flask application, PostgreSQL/Neon integration, migrations, AI assistant, admin tools, Jinja templates and served assets.
- `backend/templates/` and `backend/static/` — the active website frontend used by Flask.
- `frontend/` — the 12 standalone HTML pages restored from the original project. These are preserved for reference and are not yet connected to the live Flask APIs. See `frontend/README.md`.
- `docs/` — security, verification and release documentation.

## Local environment file

For local development, create `backend/.env` by copying `backend/.env.example`. Put your Neon pooled URL in `DATABASE_URL` and your direct URL in `DATABASE_URL_UNPOOLED`. Both root `.gitignore` and `backend/.gitignore` explicitly ignore `.env` and `.env.*`, while allowing `.env.example` to be committed. Never commit or upload a real `.env` file.
