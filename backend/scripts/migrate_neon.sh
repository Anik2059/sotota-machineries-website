#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DB_MAINTENANCE_URL="${DATABASE_URL_UNPOOLED:-}"
: "${DB_MAINTENANCE_URL:?Set DATABASE_URL_UNPOOLED to Neon's direct (non-pooler) connection string}"
command -v psql >/dev/null 2>&1 || { echo "psql is required. Install PostgreSQL client tools." >&2; exit 2; }

# Verify this is the direct endpoint: DDL/migrations should not use PgBouncer.
HOST="$(python - "$DB_MAINTENANCE_URL" <<'PY'
import sys
from urllib.parse import urlsplit
print(urlsplit(sys.argv[1]).hostname or "")
PY
)"
if [[ "$HOST" == *-pooler.* ]]; then
  echo "DATABASE_URL_UNPOOLED must be direct; its hostname must not contain -pooler." >&2
  exit 3
fi

for migration in \
  "$ROOT/migrations/001_security_hardening.sql" \
  "$ROOT/migrations/002_ai_catalog_and_inquiries.sql" \
  "$ROOT/migrations/003_neon_performance_indexes.sql"; do
  echo "Applying $(basename "$migration")..."
  psql "$DB_MAINTENANCE_URL" -v ON_ERROR_STOP=1 -f "$migration"
done

echo "Neon migrations complete. Run: flask --app app seed-ai-knowledge"
