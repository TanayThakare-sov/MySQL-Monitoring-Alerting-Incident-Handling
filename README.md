# MySQL Server Administration & Security Lab

Hands-on MySQL 8.0 administration: installation via Docker, role-based access control (least privilege), server hardening, and automated access tests.

**Stack:** MySQL 8.0, Docker Compose, Bash, SQL, Linux

## What this project does
- Starts a hardened MySQL 8.0 server (`config/custom.cnf`, localhost-only port)
- Creates roles `app_read`, `app_write`, `app_admin` and users mapped to them
- Hardening equivalent to `mysql_secure_installation` (anonymous users, test DB, remote root)
- Enforces password policy, password expiry, per-user connection limits
- `test_access.sh` proves each account can do only what it should
- `04_verify.sql` produces audit output you can screenshot as evidence

## Project structure
```
.
├── docker-compose.yml
├── .env.example
├── config/custom.cnf
├── sql/             01_schema, 02_users_roles, 03_hardening, 04_verify
├── scripts/         setup.sh, test_access.sh, common.sh
└── docs/SECURITY_CHECKLIST.md
```

## Quick start
```bash
cp .env.example .env
docker compose up -d            # wait ~20s
chmod +x scripts/*.sh
./scripts/setup.sh              # roles, users, hardening, audit output
./scripts/test_access.sh        # expect all PASS lines
```

## Lab-only credentials
The sample users in `sql/02_users_roles.sql` use throwaway lab passwords. Do not reuse them anywhere real.

## Experiments to run (and record below)
1. Lock a user and show the login failure.
2. Revoke a privilege from a role and re-run `test_access.sh`.
3. Try connecting as `root` from the host and note the result after hardening.
4. Change `max_connections` and observe the effect.

## My results  *(fill this in after you run it)*
- `test_access.sh` output: _paste or screenshot to `docs/screenshots/`_
- Audit output from `04_verify.sql`: _TODO_

## Issues I hit and how I fixed them  *(fill this in)*
1. _TODO_

## Skills demonstrated
MySQL installation and configuration, users/roles/privileges, security hardening, access auditing, Docker, Bash.
