-- ==========================================
-- SCRIPT DATABASE INTI: kasir_db
-- MATAKULIAH: PEMROGRAMAN BERORIENTASI OBJEK (PBO)
-- TARGET: MySQL 8
-- ==========================================

-- 1. Create database jika belum ada
CREATE DATABASE IF NOT EXISTS kasir_db;
USE kasir_db;

-- 2. Hapus tabel lama untuk inisialisasi ulang jika diperlukan (Urutan disesuaikan karena Foreign Key constraints)
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS menu_items;
DROP TABLE IF EXISTS users;

-- ==========================================
-- TABEL 1: users
-- ==========================================
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    role VARCHAR(50) NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==========================================
-- TABEL 2: menu_items
-- ==========================================
CREATE TABLE menu_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DOUBLE NOT NULL,
    category VARCHAR(50) NOT NULL, -- "FOOD" atau "DRINK"
    image TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==========================================
-- TABEL 3: orders
-- ==========================================
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==========================================
-- TABEL 4: order_items (Relasional Detail item dari order)
-- ==========================================
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    menu_item_id INT NOT NULL,
    quantity INT NOT NULL,
    subtotal DOUBLE NOT NULL,
    CONSTRAINT fk_orderitems_order FOREIGN KEY (order_id) 
        REFERENCES orders(id) ON DELETE CASCADE,
    CONSTRAINT fk_orderitems_menu FOREIGN KEY (menu_item_id) 
        REFERENCES menu_items(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ==========================================
-- TABEL 5: transactions
-- ==========================================
CREATE TABLE transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    total DOUBLE NOT NULL,
    discount DOUBLE DEFAULT 0,
    payment_amount DOUBLE NOT NULL,
    change_amount DOUBLE NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_transactions_order FOREIGN KEY (order_id) 
        REFERENCES orders(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ==========================================
-- BIJI SEED DATA (SEED DATA INTI UNTUK PENGUJIAN)
-- ==========================================

-- Seed Users
INSERT INTO users (name, role, username, password) VALUES 
('Admin Kasir', 'KASIR', 'kasir1', '12345'),
('Supervisor Kasir', 'ADMIN', 'admin1', 'admin123');

-- Seed Menu Items (Sesuai dengan mockup katalog menu)
INSERT INTO menu_items (id, name, price, category, image) VALUES 
(1, 'Nasi Goreng Spesial', 25000, 'FOOD', 'https://images.unsplash.com/photo-1626804475315-9644b37a2d42?w=300&auto=format&fit=crop&q=80'),
(2, 'Ayam Bakar Madu', 32000, 'FOOD', 'https://images.unsplash.com/photo-1598515214211-89d3e73ae83b?w=300&auto=format&fit=crop&q=80'),
(3, 'Sate Ayam (10 Tusuk)', 28000, 'FOOD', 'https://images.unsplash.com/photo-1529042410759-befb1204b468?w=300&auto=format&fit=crop&q=80'),
(4, 'Mie Goreng Seafood', 27000, 'FOOD', 'https://images.unsplash.com/photo-1585032226651-759b368d7246?w=300&auto=format&fit=crop&q=80'),
(5, 'Es Teh Manis', 5000, 'DRINK', 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=300&auto=format&fit=crop&q=80'),
(6, 'Jus Alpukat Kocok', 15000, 'DRINK', 'https://images.unsplash.com/photo-1553530666-ba11a7da3888?w=300&auto=format&fit=crop&q=80'),
(7, 'Kopi Susu Gula Aren', 18000, 'DRINK', 'https://images.unsplash.com/photo-1541167760496-1628856ab772?w=300&auto=format&fit=crop&q=80'),
(8, 'Es Jeruk Peras', 12000, 'DRINK', 'https://images.unsplash.com/photo-1621506289937-a8e4df240d0b?w=300&auto=format&fit=crop&q=80'),
(9, 'Gado-Gado Betawi', 22000, 'FOOD', 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=300&auto=format&fit=crop&q=80'),
(10, 'Kentang Goreng (Large)', 15000, 'FOOD', 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=300&auto=format&fit=crop&q=80');

-- Let's seed 5 historical order details for today report (recreating mockups)
-- Order 1: Nasi Goreng Spesial x 4 = 100,000, Es Teh Manis x 5 = 25,000
INSERT INTO orders (id, created_at) VALUES (1, NOW());
INSERT INTO order_items (order_id, menu_item_id, quantity, subtotal) VALUES 
(1, 1, 4, 100000),
(1, 5, 5, 25000);
INSERT INTO transactions (order_id, total, discount, payment_amount, change_amount, transaction_date) VALUES 
(1, 125000, 0, 150000, 25000, NOW());

-- Order 2: Ayam Bakar Madu x 4 = 128,000, Jus Alpukat Kocok x 4 = 60,000. Total = 188,000
INSERT INTO orders (id, created_at) VALUES (2, NOW());
INSERT INTO order_items (order_id, menu_item_id, quantity, subtotal) VALUES 
(2, 2, 4, 128000),
(2, 6, 4, 60000);
INSERT INTO transactions (order_id, total, discount, payment_amount, change_amount, transaction_date) VALUES 
(2, 188000, 0, 200000, 12000, NOW());

-- Order 3: Sate Ayam x 5 = 140,000, Es Jeruk Peras x 5 = 60,000. Total = 200,000. Diskon = 20,000. Net = 180,000
INSERT INTO orders (id, created_at) VALUES (3, NOW());
INSERT INTO order_items (order_id, menu_item_id, quantity, subtotal) VALUES 
(3, 3, 5, 140000),
(3, 8, 5, 60000);
INSERT INTO transactions (order_id, total, discount, payment_amount, change_amount, transaction_date) VALUES 
(3, 180000, 20000, 200000, 20000, NOW());

-- Order 4: Mie Goreng Seafood x 10 = 270,000, Kopi Susu Aren x 10 = 180,000. Total = 450,000. Diskon = 45,000. Net = 405,000
INSERT INTO orders (id, created_at) VALUES (4, NOW());
INSERT INTO order_items (order_id, menu_item_id, quantity, subtotal) VALUES 
(4, 4, 10, 270000),
(4, 7, 10, 180000);
INSERT INTO transactions (order_id, total, discount, payment_amount, change_amount, transaction_date) VALUES 
(4, 405000, 45000, 500000, 95000, NOW());

-- Order 5: Gado-Gado Betawi x 5 = 110,000, Kentang Goreng x 6 = 90,000. Total = 200,000, Diskon = 20,000. Net = 180,000
INSERT INTO orders (id, created_at) VALUES (5, NOW());
INSERT INTO order_items (order_id, menu_item_id, quantity, subtotal) VALUES 
(5, 9, 5, 110000),
(5, 10, 6, 90000);
INSERT INTO transactions (order_id, total, discount, payment_amount, change_amount, transaction_date) VALUES 
(5, 180000, 20000, 200000, 20000, NOW());
