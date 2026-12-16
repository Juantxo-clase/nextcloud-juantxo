-- Base de datos y usuario dedicado para Nextcloud
CREATE DATABASE nextcloud CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
CREATE USER 'nc_juantxo'@'localhost' IDENTIFIED BY '********';
GRANT ALL PRIVILEGES ON nextcloud.* TO 'nc_juantxo'@'localhost';
FLUSH PRIVILEGES;
