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
if [[ $# -lt 1 || ! -f "$1" ]]; then
  echo "Usage: DATABASE_URL=... $0 /path/to/sotota-db.dump [private-media.tar.gz]" >&2
  exit 2
fi
DB_BACKUP="$1"
MEDIA_BACKUP="${2:-}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PRIVATE_DIR="${PRIVATE_UPLOAD_FOLDER:-$ROOT/instance/private_uploads}"
[[ "$PRIVATE_DIR" = /* ]] || PRIVATE_DIR="$ROOT/$PRIVATE_DIR"
PRIVATE_PARENT="$(dirname "$PRIVATE_DIR")"
PRIVATE_NAME="$(basename "$PRIVATE_DIR")"

# Validate optional media archive before touching the target database.
if [[ -n "$MEDIA_BACKUP" ]]; then
  [[ -f "$MEDIA_BACKUP" ]] || { echo "Media backup not found: $MEDIA_BACKUP" >&2; exit 2; }
  while IFS= read -r MEMBER; do
    case "$MEMBER" in
      "$PRIVATE_NAME"|"$PRIVATE_NAME"/*) ;;
      *) echo "Unexpected path in media archive: $MEMBER" >&2; exit 3 ;;
    esac
    case "/$MEMBER/" in
      *"/../"*|*"/./"*) echo "Unsafe path in media archive." >&2; exit 3 ;;
    esac
  done < <(tar -tzf "$MEDIA_BACKUP")
fi

echo "WARNING: this restores over objects in the target database. Verify DATABASE_URL_UNPOOLED carefully."
read -r -p "Type RESTORE to continue: " ANSWER
[[ "$ANSWER" == "RESTORE" ]] || { echo "Cancelled."; exit 1; }
pg_restore --clean --if-exists --no-owner --no-acl --dbname="$DB_MAINTENANCE_URL" "$DB_BACKUP"
if [[ -n "$MEDIA_BACKUP" ]]; then
  mkdir -p "$PRIVATE_PARENT"
  tar -xzf "$MEDIA_BACKUP" -C "$PRIVATE_PARENT"
  chmod -R go-rwx "$PRIVATE_DIR" 2>/dev/null || true
fi
echo "Restore completed. Run application smoke tests before switching traffic."
