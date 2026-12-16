# MySQL Security Checklist (what this lab implements)

| # | Control | Where |
|---|---|---|
| 1 | Anonymous users removed | `sql/03_hardening.sql` |
| 2 | `test` database removed | `sql/03_hardening.sql` |
| 3 | Root limited to localhost | `sql/03_hardening.sql` |
| 4 | Port published to 127.0.0.1 only | `docker-compose.yml` |
| 5 | Least-privilege roles (read / write / admin) | `sql/02_users_roles.sql` |
| 6 | Dedicated minimal backup account | `sql/02_users_roles.sql` |
| 7 | Password validation + 90-day expiry | `sql/02_users_roles.sql` |
| 8 | Per-user connection limit | `sql/02_users_roles.sql` |
| 9 | `LOAD DATA LOCAL INFILE` disabled | `config/custom.cnf` |
| 10 | Slow query log enabled | `config/custom.cnf` |

## Daily admin tasks to practise
- Create a user: `CREATE USER 'new'@'%' IDENTIFIED BY '...'; GRANT 'app_read' TO 'new'@'%';`
- Lock a leaver: `ALTER USER 'user'@'%' ACCOUNT LOCK;`
- Reset a password: `ALTER USER 'user'@'%' IDENTIFIED BY '...';`
- Review access: `SHOW GRANTS FOR 'user'@'%';`
- Check who is connected: `SHOW PROCESSLIST;`
