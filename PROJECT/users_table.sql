-- ============================================================
-- SQL Script: Tao bang Users - 3 roles: ADMIN, SELLER, CUSTOMER
-- Chay tren database 'btl' (MySQL / HeidiSQL)
-- Mat khau luu nguyen ban (plain text), khong ma hoa
-- ============================================================

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS users;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE IF NOT EXISTS users (
    userId      INT AUTO_INCREMENT PRIMARY KEY,
    username    VARCHAR(100)                         NOT NULL UNIQUE,
    password    VARCHAR(255)                         NOT NULL,
    email       VARCHAR(150)                         NOT NULL UNIQUE,
    fullName    VARCHAR(200)                         NOT NULL,
    role        ENUM('ADMIN', 'SELLER', 'CUSTOMER')  NOT NULL DEFAULT 'CUSTOMER'
);

-- ADMIN co dinh (mat khau: admin123)
INSERT IGNORE INTO users (username, password, email, fullName, role) VALUES (
    'admin',
    'admin123',
    'admin@tmdt.com',
    'Quan tri vien',
    'ADMIN'
);

-- Seller mau de test (mat khau: seller123)
INSERT IGNORE INTO users (username, password, email, fullName, role) VALUES (
    'seller1',
    'seller123',
    'seller1@tmdt.com',
    'Nguoi ban hang A',
    'SELLER'
);

-- Customer mau de test (mat khau: customer123)
INSERT IGNORE INTO users (username, password, email, fullName, role) VALUES (
    'customer1',
    'customer123',
    'customer1@tmdt.com',
    'Nguyen Van A',
    'CUSTOMER'
);
