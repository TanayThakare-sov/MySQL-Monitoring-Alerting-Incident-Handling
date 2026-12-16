-- Audit queries: save the output as evidence
SELECT user, host, account_locked, password_expired, password_lifetime FROM mysql.user ORDER BY user;
SHOW GRANTS FOR 'analyst'@'%' USING 'app_read';
SHOW GRANTS FOR 'app_user'@'%' USING 'app_write';
SHOW GRANTS FOR 'dba_jr'@'%'   USING 'app_admin';
SHOW GRANTS FOR 'backup_user'@'localhost';
SHOW VARIABLES LIKE 'local_infile';
SHOW VARIABLES LIKE 'max_connections';
SHOW VARIABLES LIKE 'validate_password%';
