/*User db*/
CREATE USER 'benjamin_admin'@'%' IDENTIFIED BY '999';

GRANT ALL PRIVILEGES ON diario_personal.* TO 'benjamin_admin'@'%';
FLUSH PRIVILEGES;


