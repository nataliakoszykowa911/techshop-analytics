-- TechShop Polska — dane testowe
-- Wymagania: min. 10 klientów, 15 produktów, 50 zamówień
-- Zakres dat: 3+ miesiące, 2+ kwartały (Q1 i Q2 2025)

-- ============================================================
-- KLIENCI (12)
-- ============================================================
INSERT INTO customers (first_name, last_name, email, country, created_at) VALUES
('Anna',    'Kowalska',    'anna.kowalska@email.pl',    'Poland',  '2024-01-15 10:00:00'),
('Jan',     'Nowak',       'jan.nowak@email.pl',        'Poland',  '2024-02-20 11:30:00'),
('Maria',   'Wiśniewska',  'maria.wisniewska@email.pl', 'Poland',  '2024-03-10 09:00:00'),
('Piotr',   'Wójcik',      'piotr.wojcik@email.pl',     'Poland',  '2024-04-05 14:00:00'),
('Katarzyna','Kamińska',   'k.kaminska@email.de',       'Germany', '2024-05-12 08:45:00'),
('Tomasz',  'Lewandowski', 't.lewandowski@email.de',    'Germany', '2024-06-18 16:20:00'),
('Ewa',     'Zielińska',   'ewa.zielinska@email.cz',    'Czech Republic', '2024-07-22 12:00:00'),
('Michał',  'Szymański',   'm.szymanski@email.sk',      'Slovakia','2024-08-30 10:15:00'),
('Agnieszka','Dąbrowska',  'a.dabrowska@email.pl',      'Poland',  '2024-09-14 13:40:00'),
('Robert',  'Mazur',       'robert.mazur@email.at',     'Austria', '2024-10-01 09:30:00'),
('Joanna',  'Król',        'joanna.krol@email.pl',      'Poland',  '2024-11-05 11:00:00'),
('Łukasz',  'Jankowski',   'lukasz.jankowski@email.pl', 'Poland',  '2024-12-10 15:00:00');

-- ============================================================
-- PRODUKTY (18)
-- ============================================================
INSERT INTO products (name, category, price, stock_qty) VALUES
('MacBook Pro 14"',       'Laptops',      8999.00, 25),
('Dell XPS 15',           'Laptops',      6499.00, 30),
('Lenovo ThinkPad X1',    'Laptops',      5499.00, 20),
('iPhone 15 Pro',         'Smartphones',  5499.00, 50),
('Samsung Galaxy S24',    'Smartphones',  4499.00, 45),
('Google Pixel 8',        'Smartphones',  3499.00, 35),
('AirPods Pro 2',         'Audio',         999.00, 80),
('Sony WH-1000XM5',       'Audio',        1499.00, 60),
('JBL Flip 6',            'Audio',         499.00, 100),
('USB-C Hub 7-in-1',      'Accessories',   199.00, 150),
('Apple Magic Mouse',     'Accessories',   399.00, 70),
('Logitech MX Keys',      'Accessories',   499.00, 65),
('LG UltraWide 34"',      'Monitors',     2499.00, 40),
('Samsung Odyssey G7',    'Monitors',     2999.00, 35),
('iPad Pro 12.9"',        'Tablets',      5999.00, 30),
('Samsung Galaxy Tab S9', 'Tablets',      3999.00, 25),
('Amazon Echo Dot 5',     'Smart Home',    249.00, 120),
('Samsung SSD 1TB',       'Storage',       399.00, 90);

-- ============================================================
-- ZAMÓWIENIA (58) — statusy: completed / pending / cancelled
-- ============================================================
INSERT INTO orders (customer_id, ordered_at, status, total_amount) VALUES
-- Październik 2024 (Q4)
(1,  '2024-10-05 10:30:00', 'completed',  9498.00),
(2,  '2024-10-08 14:20:00', 'completed',  5499.00),
(3,  '2024-10-12 09:15:00', 'completed',  1998.00),
(4,  '2024-10-18 16:45:00', 'completed',  6499.00),
(5,  '2024-10-22 11:00:00', 'completed',   998.00),
(6,  '2024-10-25 13:30:00', 'cancelled',  4499.00),
-- Listopad 2024
(1,  '2024-11-03 10:00:00', 'completed',  8999.00),
(7,  '2024-11-07 15:20:00', 'completed',  3499.00),
(8,  '2024-11-12 09:45:00', 'completed',  1499.00),
(9,  '2024-11-18 12:30:00', 'completed',  2499.00),
(10, '2024-11-22 14:00:00', 'completed',   698.00),
(2,  '2024-11-28 11:15:00', 'completed',  5998.00),
-- Grudzień 2024
(3,  '2024-12-02 10:30:00', 'completed',  4499.00),
(4,  '2024-12-08 16:00:00', 'completed',  9998.00),
(11, '2024-12-12 09:00:00', 'completed',   499.00),
(12, '2024-12-15 13:45:00', 'completed',  5499.00),
(5,  '2024-12-20 11:30:00', 'completed',  2999.00),
(6,  '2024-12-28 15:00:00', 'pending',    3999.00),
-- Styczeń 2025 (Q1)
(1,  '2025-01-05 10:00:00', 'completed', 10997.00),
(2,  '2025-01-10 14:30:00', 'completed',  6499.00),
(3,  '2025-01-15 09:20:00', 'completed',  1499.00),
(7,  '2025-01-18 11:45:00', 'completed',  5499.00),
(8,  '2025-01-22 16:00:00', 'completed',   998.00),
(9,  '2025-01-25 10:15:00', 'completed',  8999.00),
(10, '2025-01-28 13:30:00', 'completed',  3499.00),
-- Luty 2025
(4,  '2025-02-03 09:00:00', 'completed',  5499.00),
(5,  '2025-02-07 14:20:00', 'completed',  2499.00),
(6,  '2025-02-12 11:30:00', 'completed',  4499.00),
(11, '2025-02-18 15:45:00', 'completed',  5999.00),
(12, '2025-02-22 10:00:00', 'completed',   399.00),
(1,  '2025-02-28 16:30:00', 'completed',  2999.00),
-- Marzec 2025
(2,  '2025-03-05 09:30:00', 'completed',  8999.00),
(3,  '2025-03-10 14:00:00', 'completed',  3999.00),
(4,  '2025-03-15 11:20:00', 'completed',  1499.00),
(7,  '2025-03-20 10:45:00', 'completed',  6499.00),
(8,  '2025-03-25 15:00:00', 'completed',   499.00),
(9,  '2025-03-28 12:30:00', 'completed',  5499.00),
-- Kwiecień 2025 (Q2) — spadek sprzedaży laptopów i niektórych produktów
(10, '2025-04-03 10:00:00', 'completed',  3499.00),
(5,  '2025-04-08 14:30:00', 'completed',   999.00),
(6,  '2025-04-12 09:15:00', 'completed',  1499.00),
(11, '2025-04-18 11:45:00', 'completed',   249.00),
(12, '2025-04-22 16:00:00', 'completed',   399.00),
(1,  '2025-04-25 13:20:00', 'completed',  5499.00),
-- Maj 2025
(2,  '2025-05-05 10:30:00', 'completed',  4499.00),
(3,  '2025-05-10 14:00:00', 'completed',   998.00),
(4,  '2025-05-15 09:45:00', 'completed',  2499.00),
(7,  '2025-05-20 11:30:00', 'completed',  3499.00),
(8,  '2025-05-25 15:15:00', 'completed',   499.00),
(9,  '2025-05-28 12:00:00', 'completed',  5999.00),
-- Czerwiec 2025
(10, '2025-06-03 10:00:00', 'completed',  1499.00),
(5,  '2025-06-08 14:30:00', 'completed',   399.00),
(6,  '2025-06-12 09:00:00', 'completed',  3499.00),
(11, '2025-06-18 11:30:00', 'completed',   249.00),
(12, '2025-06-22 16:45:00', 'completed',   998.00),
(1,  '2025-06-28 13:00:00', 'completed',  4499.00),
-- Dodatkowe zamówienia Q1 (wysoka sprzedaż laptopów — spadek w Q2)
(1,  '2025-01-20 10:00:00', 'completed',  8999.00),
(2,  '2025-02-15 14:00:00', 'completed',  5499.00),
(3,  '2025-03-08 11:00:00', 'completed',  6499.00),
(4,  '2025-03-22 15:30:00', 'completed',  8999.00),
(5,  '2025-02-25 09:30:00', 'completed',  5499.00),
(6,  '2025-03-18 13:00:00', 'completed',  6499.00),
(7,  '2025-01-30 16:00:00', 'completed',  8999.00),
(8,  '2025-02-20 10:30:00', 'completed',  5499.00);

-- ============================================================
-- POZYCJE ZAMÓWIENIA
-- ============================================================
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
-- Order 1: MacBook + AirPods
(1, 1, 1, 8999.00), (1, 7, 1, 499.00),
-- Order 2: iPhone
(2, 4, 1, 5499.00),
-- Order 3: 2x AirPods
(3, 7, 2, 999.00),
-- Order 4: Dell XPS
(4, 2, 1, 6499.00),
-- Order 5: AirPods + Hub
(5, 7, 1, 999.00),
-- Order 7: MacBook
(7, 1, 1, 8999.00),
-- Order 8: Pixel 8
(8, 6, 1, 3499.00),
-- Order 9: Sony headphones
(9, 8, 1, 1499.00),
-- Order 10: LG Monitor
(10, 13, 1, 2499.00),
-- Order 11: Hub + JBL
(11, 10, 1, 199.00), (11, 9, 1, 499.00),
-- Order 12: Samsung S24
(12, 5, 1, 4499.00),
-- Order 13: Galaxy S24
(13, 5, 1, 4499.00),
-- Order 14: MacBook + Dell
(14, 1, 1, 8999.00), (14, 2, 1, 999.00),
-- Order 15: JBL
(15, 9, 1, 499.00),
-- Order 16: iPhone
(16, 4, 1, 5499.00),
-- Order 17: Odyssey monitor
(17, 14, 1, 2999.00),
-- Order 19: MacBook + AirPods
(19, 1, 1, 8999.00), (19, 7, 1, 1998.00),
-- Order 20: Dell XPS
(20, 2, 1, 6499.00),
-- Order 21: Sony
(21, 8, 1, 1499.00),
-- Order 22: iPhone
(22, 4, 1, 5499.00),
-- Order 23: 2x Hub
(23, 10, 2, 499.00),
-- Order 24: MacBook
(24, 1, 1, 8999.00),
-- Order 25: Pixel 8
(25, 6, 1, 3499.00),
-- Order 26: Lenovo
(26, 3, 1, 5499.00),
-- Order 27: LG Monitor
(27, 13, 1, 2499.00),
-- Order 28: Samsung S24
(28, 5, 1, 4499.00),
-- Order 29: iPad Pro
(29, 15, 1, 5999.00),
-- Order 30: SSD
(30, 18, 1, 399.00),
-- Order 31: Odyssey
(31, 14, 1, 2999.00),
-- Order 32: MacBook
(32, 1, 1, 8999.00),
-- Order 33: Galaxy Tab
(33, 16, 1, 3999.00),
-- Order 34: Sony
(34, 8, 1, 1499.00),
-- Order 35: Lenovo
(35, 3, 1, 6499.00),
-- Order 36: JBL
(36, 9, 1, 499.00),
-- Order 37: iPhone
(37, 4, 1, 5499.00),
-- Order 38: Pixel 8
(38, 6, 1, 3499.00),
-- Order 39: AirPods
(39, 7, 1, 999.00),
-- Order 40: Dell XPS
(40, 2, 1, 6499.00),
-- Order 41: JBL
(41, 9, 1, 499.00),
-- Order 42: Echo Dot
(42, 17, 1, 249.00),
-- Order 43: SSD
(43, 18, 1, 399.00),
-- Order 44: iPhone
(44, 4, 1, 5499.00),
-- Order 45: Samsung S24
(45, 5, 1, 4499.00),
-- Order 46: 2x AirPods
(46, 7, 2, 499.00),
-- Order 47: LG Monitor
(47, 13, 1, 2499.00),
-- Order 48: Pixel 8
(48, 6, 1, 3499.00),
-- Order 49: JBL
(49, 9, 1, 499.00),
-- Order 50: iPad Pro
(50, 15, 1, 5999.00),
-- Order 51: Sony
(51, 8, 1, 1499.00),
-- Order 52: SSD
(52, 18, 1, 399.00),
-- Order 53: Pixel 8
(53, 6, 1, 3499.00),
-- Order 54: Echo Dot
(54, 17, 1, 249.00),
-- Order 55: 2x Hub
(55, 10, 2, 499.00),
-- Order 56: Samsung S24
(56, 5, 1, 4499.00),
-- Q1 high laptop sales (orders 56-63) — spadek w Q2
(56, 1, 1, 8999.00),
(57, 3, 1, 5499.00),
(58, 3, 1, 6499.00),
(59, 1, 1, 8999.00),
(60, 3, 1, 5499.00),
(61, 2, 1, 6499.00),
(62, 1, 1, 8999.00),
(63, 3, 1, 5499.00);
