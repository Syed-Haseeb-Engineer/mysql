-- Run as root (socket auth: sudo mysql, or mysql -u root -p)
CREATE DATABASE IF NOT EXISTS campusx;
CREATE USER IF NOT EXISTS 'campusx_user'@'localhost'
  IDENTIFIED WITH caching_sha2_password BY '<YOUR_PASSWORD>';
GRANT ALL PRIVILEGES ON campusx.* TO 'campusx_user'@'localhost';
FLUSH PRIVILEGES;
