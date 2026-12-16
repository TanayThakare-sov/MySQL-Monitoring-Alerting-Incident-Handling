#!/usr/bin/env bash
# Proves least-privilege works: each check states what SHOULD happen.
set -uo pipefail
source "$(dirname "$0")/common.sh"

run_as() { # user pass sql
  docker exec -i -e MYSQL_PWD="$2" "$CONTAINER" mysql -u"$1" -N -e "$3" >/dev/null 2>&1
}
check() { # description expected(pass|fail) user pass sql
  run_as "$3" "$4" "$5"; rc=$?
  if { [ "$2" = pass ] && [ $rc -eq 0 ]; } || { [ "$2" = fail ] && [ $rc -ne 0 ]; }; then
    echo "PASS  $1"; else echo "FAIL  $1"; FAILED=1; fi
}
FAILED=0
check "analyst can SELECT"                 pass analyst  'Analyst#Pass1'  "SELECT * FROM company.customers;"
check "analyst cannot INSERT"              fail analyst  'Analyst#Pass1'  "INSERT INTO company.customers(name,email) VALUES('x','x@x.com');"
check "app_user can INSERT"                pass app_user 'AppUser#Pass1'  "INSERT INTO company.customers(name,email) VALUES('t','t$RANDOM@x.com');"
check "app_user cannot DROP TABLE"         fail app_user 'AppUser#Pass1'  "DROP TABLE company.invoices;"
check "dba_jr can CREATE TABLE"            pass dba_jr   'DbaJr#Pass1234' "CREATE TABLE IF NOT EXISTS company.tmp_t(id INT); DROP TABLE company.tmp_t;"
check "dba_jr cannot read mysql.user"      fail dba_jr   'DbaJr#Pass1234' "SELECT * FROM mysql.user;"
check "wrong password is rejected"         fail analyst  'WrongPass'      "SELECT 1;"
exit $FAILED
