-- Jalankan: mysql -u root -p < database.sql
CREATE DATABASE IF NOT EXISTS db_login;
USE db_login;

DROP TABLE IF EXISTS pengguna;
CREATE TABLE pengguna (
    id_pengguna INT AUTO_INCREMENT PRIMARY KEY,
    nama_user   VARCHAR(50)  NOT NULL UNIQUE,
    pass_user   VARCHAR(255) NOT NULL
);

-- Password maksimal 10 karakter (sesuai maxLength di TextField Flutter)
INSERT INTO pengguna (nama_user, pass_user) VALUES
('stevan', 'stevan123'),
('admin',  'admin123'),
('user',   'user123');
