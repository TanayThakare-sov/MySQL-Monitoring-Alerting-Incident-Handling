#!/usr/bin/env bash
# Applies users/roles and hardening, then prints the audit output
set -euo pipefail
source "$(dirname "$0")/common.sh"
for f in 02_users_roles 03_hardening; do
  echo ">>> Applying sql/$f.sql"
  root_sql < "$ROOT/sql/$f.sql"
done
echo ">>> Audit (sql/04_verify.sql)"
root_sql -t < "$ROOT/sql/04_verify.sql"
