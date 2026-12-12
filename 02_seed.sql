
-- =========================================
-- 02_seed.sql
-- Test data for Online Store
-- =========================================

-- 1. CUSTOMERS (10 records)
INSERT INTO customers (first_name, last_name, email, phone) VALUES
('Anna', 'Smith', 'anna.smith@mail.com', '+77010000001'),
('John', 'Brown', 'john.brown@mail.com', '+77010000002'),
('Maria', 'Wilson', 'maria.wilson@mail.com', '+77010000003'),
('David', 'Taylor', 'david.taylor@mail.com', '+77010000004'),
('Emma', 'Davis', 'emma.davis@mail.com', '+77010000005'),
('James', 'Miller', 'james.miller@mail.com', '+77010000006'),
('Sophia', 'Anderson', 'sophia.anderson@mail.com', '+77010000007'),
('Daniel', 'Thomas', 'daniel.thomas@mail.com', '+77010000008'),
('Olivia', 'Moore', 'olivia.moore@mail.com', '+77010000009'),
('Robert', 'Martin', 'robert.martin@mail.com', '+77010000010');

-- 2. CATEGORIES (6 records)
INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Electronic devices and accessories'),
('Clothing', 'Clothes for men and women'),
('Books', 'Printed books and literature'),
('Home', 'Products for home and kitchen'),
('Sports', 'Sports equipment and accessories'),
('Beauty', 'Beauty and personal care products');

-- 3. PRODUCTS (20 records)
INSERT INTO products
(category_id, product_name, description, price, stock_quantity)
VALUES
(1, 'Laptop Lenovo', 'Lenovo laptop 15 inch', 350000, 10),
(1, 'Samsung Phone', 'Samsung smartphone', 220000, 15),
(1, 'Wireless Headphones', 'Bluetooth headphones', 35000, 30),
(1, 'Computer Mouse', 'Wireless computer mouse', 8500, 40),
(2, 'Cotton T-shirt', 'Basic cotton T-shirt', 7500, 50),
(2, 'Jeans', 'Classic blue jeans', 18000, 25),
(2, 'Winter Jacket', 'Warm winter jacket', 45000, 12),
(2, 'Sneakers', 'Casual sneakers', 32000, 20),
(3, 'Programming Basics', 'Book about programming', 12000, 18),
(3, 'SQL for Beginners', 'Database learning book', 9500, 22),
(3, 'English Grammar', 'English grammar textbook', 8000, 30),
(3, 'Web Development', 'HTML CSS and JavaScript book', 15000, 14),
(4, 'Coffee Maker', 'Automatic coffee maker', 55000, 8),
(4, 'Desk Lamp', 'LED desk lamp', 11000, 20),
(4, 'Pillow', 'Soft sleeping pillow', 6500, 35),
(4, 'Kitchen Scale', 'Digital kitchen scale', 9000, 16),
(5, 'Yoga Mat', 'Non-slip yoga mat', 10000, 25),
(5, 'Dumbbells', 'Set of fitness dumbbells', 22000, 10),
(6, 'Face Cream', 'Moisturizing face cream', 7000, 28),
(6, 'Shampoo', NULL, 4500, 32);

-- 4. ORDERS (20 records)
INSERT INTO orders
(customer_id, order_date, status, delivery_address)
VALUES
(1, '2026-11-01 10:00:00', 'delivered', 'Almaty, Abay Street 10'),
(2, '2026-11-02 11:30:00', 'delivered', 'Almaty, Dostyk Street 15'),
(3, '2026-11-03 12:00:00', 'shipped', 'Almaty, Furmanov Street 20'),
(4, '2026-11-04 13:15:00', 'processing', 'Almaty, Satpayev Street 5'),
(5, '2026-11-05 14:00:00', 'delivered', 'Almaty, Al-Farabi Avenue 25'),
(1, '2026-11-06 15:20:00', 'shipped', 'Almaty, Abay Street 10'),
(2, '2026-11-07 16:00:00', 'pending', 'Almaty, Dostyk Street 15'),
(3, '2026-11-08 17:10:00', 'delivered', 'Almaty, Furmanov Street 20'),
(4, '2026-11-09 09:30:00', 'processing', 'Almaty, Satpayev Street 5'),
(5, '2026-11-10 10:45:00', 'delivered', 'Almaty, Al-Farabi Avenue 25'),
(6, '2026-11-11 11:00:00', 'shipped', 'Almaty, Zheltoksan Street 30'),
(7, '2026-11-12 12:30:00', 'delivered', 'Almaty, Navoi Street 12'),
(8, '2026-11-13 13:00:00', 'pending', 'Almaty, Tole Bi Street 18'),
(9, '2026-11-14 14:20:00', 'delivered', 'Almaty, Baitursynov Street 7'),
(1, '2026-11-15 15:00:00', 'processing', 'Almaty, Abay Street 10'),
(2, '2026-11-16 16:30:00', 'delivered', 'Almaty, Dostyk Street 15'),
(3, '2026-11-17 17:00:00', 'shipped', 'Almaty, Furmanov Street 20'),
(6, '2026-11-18 09:15:00', 'delivered', 'Almaty, Zheltoksan Street 30'),
(7, '2026-11-19 10:30:00', 'cancelled', 'Almaty, Navoi Street 12'),
(8, '2026-11-20 11:45:00', 'delivered', 'Almaty, Tole Bi Street 18');

-- 5. ORDER_ITEMS (40 records)
INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 350000),
(1, 3, 1, 35000),
(2, 2, 1, 220000),
(2, 5, 2, 7500),
(3, 9, 1, 12000),
(3, 10, 2, 9500),
(4, 13, 1, 55000),
(4, 14, 2, 11000),
(5, 6, 1, 18000),
(5, 8, 1, 32000),
(6, 4, 2, 8500),
(6, 17, 1, 10000),
(7, 7, 1, 45000),
(7, 19, 2, 7000),
(8, 11, 1, 8000),
(8, 12, 1, 15000),
(9, 15, 2, 6500),
(9, 16, 1, 9000),
(10, 18, 1, 22000),
(10, 20, 2, 4500),
(11, 1, 1, 350000),
(11, 5, 1, 7500),
(12, 2, 1, 220000),
(12, 3, 2, 35000),
(13, 6, 1, 18000),
(13, 9, 1, 12000),
(14, 13, 1, 55000),
(14, 17, 2, 10000),
(15, 8, 1, 32000),
(15, 14, 1, 11000),
(16, 10, 2, 9500),
(16, 11, 1, 8000),
(17, 4, 1, 8500),
(17, 19, 1, 7000),
(18, 7, 1, 45000),
(18, 15, 1, 6500),
(19, 12, 1, 15000),
(19, 16, 2, 9000),
(20, 18, 1, 22000),
(20, 20, 1, 4500);
