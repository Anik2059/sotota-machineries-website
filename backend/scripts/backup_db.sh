#!/usr/bin/env bash
set -euo pipefail
DB_MAINTENANCE_URL="${DATABASE_URL_UNPOOLED:-${DATABASE_URL:-}}"
: "${DB_MAINTENANCE_URL:?Set DATABASE_URL_UNPOOLED (preferred) or DATABASE_URL before running this script}"
DB_HOST="$(python - "$DB_MAINTENANCE_URL" <<'PYURL'
import sys
from urllib.parse import urlsplit
print(urlsplit(sys.argv[1]).hostname or "")
PYURL
)"
if [[ "$DB_HOST" == *-pooler.* ]]; then
  echo "Use Neon's direct DATABASE_URL_UNPOOLED for database maintenance; do not use the -pooler endpoint." >&2
  exit 3
fi
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_DIR="${BACKUP_DIR:-$ROOT/backups}"
PRIVATE_DIR="${PRIVATE_UPLOAD_FOLDER:-$ROOT/instance/private_uploads}"
[[ "$PRIVATE_DIR" = /* ]] || PRIVATE_DIR="$ROOT/$PRIVATE_DIR"
PRIVATE_PARENT="$(dirname "$PRIVATE_DIR")"
PRIVATE_NAME="$(basename "$PRIVATE_DIR")"
STAMP="$(date -u +%Y%m%dT%H%M%SZ)"
mkdir -p "$OUT_DIR"
chmod 700 "$OUT_DIR"
DB_FILE="$OUT_DIR/sotota-db-$STAMP.dump"
UPLOAD_FILE="$OUT_DIR/sotota-private-media-$STAMP.tar.gz"
umask 077
pg_dump --format=custom --no-owner --no-acl "$DB_MAINTENANCE_URL" --file "$DB_FILE"
if [[ -d "$PRIVATE_DIR" ]]; then
  tar -czf "$UPLOAD_FILE" -C "$PRIVATE_PARENT" "$PRIVATE_NAME"
fi
chmod 600 "$DB_FILE" 2>/dev/null || true
[[ ! -f "$UPLOAD_FILE" ]] || chmod 600 "$UPLOAD_FILE"
printf 'Database backup: %s\n' "$DB_FILE"
if [[ -f "$UPLOAD_FILE" ]]; then printf 'Private media backup: %s\n' "$UPLOAD_FILE"; fi
