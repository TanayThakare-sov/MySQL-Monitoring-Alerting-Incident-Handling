-- Equivalent of mysql_secure_installation steps
DROP USER IF EXISTS ''@'localhost';
DROP USER IF EXISTS ''@'%';
DROP DATABASE IF EXISTS test;

-- Root should only be reachable from the server itself
DROP USER IF EXISTS 'root'@'%';

-- Show accounts with no password (should return 0 rows)
SELECT user, host FROM mysql.user WHERE authentication_string = '';
FLUSH PRIVILEGES;
