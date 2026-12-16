-- Role-based access control (least privilege)
-- NOTE: passwords below are LAB-ONLY. Never commit real credentials.

-- Password policy component
INSTALL COMPONENT 'file://component_validate_password';
SET GLOBAL validate_password.policy = MEDIUM;

-- Roles
CREATE ROLE IF NOT EXISTS 'app_read', 'app_write', 'app_admin';
GRANT SELECT ON company.* TO 'app_read';
GRANT SELECT, INSERT, UPDATE, DELETE ON company.* TO 'app_write';
GRANT ALL PRIVILEGES ON company.* TO 'app_admin';

-- Users
CREATE USER IF NOT EXISTS 'analyst'@'%'    IDENTIFIED BY 'Analyst#Pass1'  PASSWORD EXPIRE INTERVAL 90 DAY;
CREATE USER IF NOT EXISTS 'app_user'@'%'   IDENTIFIED BY 'AppUser#Pass1'  PASSWORD EXPIRE INTERVAL 90 DAY;
CREATE USER IF NOT EXISTS 'dba_jr'@'%'     IDENTIFIED BY 'DbaJr#Pass1234' PASSWORD EXPIRE INTERVAL 90 DAY;
CREATE USER IF NOT EXISTS 'backup_user'@'localhost' IDENTIFIED BY 'Backup#Pass1234';

GRANT 'app_read'  TO 'analyst'@'%';
GRANT 'app_write' TO 'app_user'@'%';
GRANT 'app_admin' TO 'dba_jr'@'%';
SET DEFAULT ROLE ALL TO 'analyst'@'%', 'app_user'@'%', 'dba_jr'@'%';

-- Dedicated backup account (minimum rights needed for mysqldump --single-transaction)
GRANT SELECT, SHOW VIEW, TRIGGER, EVENT, LOCK TABLES ON company.* TO 'backup_user'@'localhost';

-- Limit connections per account
ALTER USER 'analyst'@'%' WITH MAX_USER_CONNECTIONS 5;

FLUSH PRIVILEGES;
