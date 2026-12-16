#!/usr/bin/env bash
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
[ -f "$ROOT/.env" ] || { echo "Run: cp .env.example .env" >&2; exit 1; }
set -a; source "$ROOT/.env"; set +a
CONTAINER="${CONTAINER:-mysql-admin-lab}"
root_sql() { docker exec -i -e MYSQL_PWD="$MYSQL_ROOT_PASSWORD" "$CONTAINER" mysql -uroot "$@"; }
