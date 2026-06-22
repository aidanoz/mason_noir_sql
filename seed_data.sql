-- ============================================================
-- Maison Noir Fragrance Co. — Seed Data
-- Story: Strong EDP & Cologne sales; new Candle line launched
-- in Q3 underperforms; Middle East is a surprise growth region;
-- Summer colognes spike in Q2; Diffusers have high return rate.
-- ============================================================

-- CUSTOMERS
INSERT INTO customers VALUES
(1,  'James',    'Whitfield',  'London',        'UK'),
(2,  'Sophie',   'Laurent',    'Paris',         'France'),
(3,  'Ahmed',    'Al-Rashid',  'Dubai',         'UAE'),
(4,  'Clara',    'Meier',      'Berlin',        'Germany'),
(5,  'Marcus',   'Osei',       'London',        'UK'),
(6,  'Yuki',     'Tanaka',     'New York',      'USA'),
(7,  'Isabella', 'Romano',     'Milan',         'Italy'),
(8,  'Daniel',   'Kovacs',     'Budapest',      'Hungary'),
(9,  'Fatima',   'Hassan',     'Riyadh',        'Saudi Arabia'),
(10, 'Tom',      'Ashford',    'Manchester',    'UK'),
(11, 'Layla',    'Benali',     'Casablanca',    'Morocco'),
(12, 'Erik',     'Strand',     'Oslo',          'Norway'),
(13, 'Priya',    'Sharma',     'London',        'UK'),
(14, 'Carlos',   'Vega',       'Madrid',        'Spain'),
(15, 'Nour',     'El-Amin',    'Abu Dhabi',     'UAE'),
(16, 'Hannah',   'Brooks',     'Chicago',       'USA'),
(17, 'Luca',     'Ferrari',    'Rome',          'Italy'),
(18, 'Zara',     'Malik',      'Birmingham',    'UK'),
(19, 'Felix',    'Bauer',      'Munich',        'Germany'),
(20, 'Amara',    'Diallo',     'Lyon',          'France');

-- PRODUCTS (cost_price vs sale_price drives margin analysis)
INSERT INTO products VALUES
-- Eau de Parfum (high margin, core line)
(1,  'Noir Absolu',          'Eau de Parfum', 18.00, 95.00),
(2,  'Rose Eternelle',       'Eau de Parfum', 20.00, 110.00),
(3,  'Oud Mystere',          'Eau de Parfum', 25.00, 130.00),
(4,  'Lumiere Blanche',      'Eau de Parfum', 16.00, 85.00),
-- Cologne (good margin, summer spike in Q2)
(5,  'Cedre Frais',          'Cologne',       10.00, 55.00),
(6,  'Aqua Verde',           'Cologne',        9.00, 48.00),
(7,  'Citrus Storm',         'Cologne',        8.50, 45.00),
-- Candle (new Q3 launch — lower margin, underperforms)
(8,  'Velvet Oud Candle',    'Candle',        12.00, 38.00),
(9,  'Jasmine Noir Candle',  'Candle',        11.00, 35.00),
(10, 'Cedarwood Candle',     'Candle',        10.00, 32.00),
-- Diffuser (decent price, high return rate)
(11, 'Amber Diffuser',       'Diffuser',      14.00, 52.00),
(12, 'Linen & Musk Diffuser','Diffuser',      13.00, 48.00);

-- ORDERS
INSERT INTO orders VALUES
-- Q1 (Jan–Mar): Steady EDP sales, some cologne, no candles yet
(1,  1,  '2024-01-08', 'UK'),
(2,  2,  '2024-01-15', 'Europe'),
(3,  3,  '2024-01-22', 'Middle East'),
(4,  5,  '2024-02-03', 'UK'),
(5,  4,  '2024-02-14', 'Europe'),
(6,  6,  '2024-02-20', 'North America'),
(7,  9,  '2024-03-05', 'Middle East'),
(8,  10, '2024-03-18', 'UK'),
(9,  7,  '2024-03-25', 'Europe'),
(10, 12, '2024-03-29', 'Europe'),
-- Q2 (Apr–Jun): Cologne summer spike, Middle East growing
(11, 1,  '2024-04-02', 'UK'),
(12, 15, '2024-04-10', 'Middle East'),
(13, 6,  '2024-04-18', 'North America'),
(14, 3,  '2024-05-01', 'Middle East'),
(15, 14, '2024-05-12', 'Europe'),
(16, 13, '2024-05-20', 'UK'),
(17, 20, '2024-06-03', 'Europe'),
(18, 11, '2024-06-14', 'Middle East'),
(19, 16, '2024-06-21', 'North America'),
(20, 5,  '2024-06-28', 'UK'),
-- Q3 (Jul–Sep): Candle launch, diffuser launch, mixed results
(21, 1,  '2024-07-04', 'UK'),
(22, 8,  '2024-07-11', 'UK'),
(23, 3,  '2024-07-19', 'Middle East'),
(24, 17, '2024-08-02', 'Europe'),
(25, 9,  '2024-08-09', 'Middle East'),
(26, 2,  '2024-08-15', 'Europe'),
(27, 18, '2024-08-22', 'UK'),
(28, 19, '2024-09-05', 'Europe'),
(29, 6,  '2024-09-14', 'North America'),
(30, 15, '2024-09-20', 'Middle East'),
-- Q4 (Oct–Dec): Holiday season, EDP strong, candles slow
(31, 1,  '2024-10-03', 'UK'),
(32, 3,  '2024-10-15', 'Middle East'),
(33, 20, '2024-10-22', 'Europe'),
(34, 13, '2024-11-01', 'UK'),
(35, 4,  '2024-11-11', 'Europe'),
(36, 7,  '2024-11-19', 'Europe'),
(37, 9,  '2024-11-25', 'Middle East'),
(38, 16, '2024-12-03', 'North America'),
(39, 5,  '2024-12-10', 'UK'),
(40, 1,  '2024-12-20', 'UK');

-- ORDER ITEMS
INSERT INTO order_items (order_id, product_id, quantity) VALUES
-- Q1 orders
(1,  1, 2), (1,  3, 1),
(2,  2, 1), (2,  4, 1),
(3,  3, 2),
(4,  1, 1), (4,  5, 2),
(5,  2, 1),
(6,  6, 3), (6,  7, 2),
(7,  3, 3),
(8,  1, 1), (8,  4, 1),
(9,  2, 2),
(10, 5, 2), (10, 6, 1),
-- Q2 orders — cologne spike
(11, 5, 3), (11, 6, 2), (11, 7, 3),
(12, 3, 2), (12, 11, 1),
(13, 6, 4), (13, 7, 3),
(14, 3, 2),
(15, 2, 1), (15, 5, 2),
(16, 1, 2),
(17, 4, 1), (17, 6, 2),
(18, 3, 1), (18, 11, 2),
(19, 7, 3), (19, 6, 2),
(20, 5, 2), (20, 1, 1),
-- Q3 orders — candle & diffuser launch
(21, 8, 2), (21, 9, 1),
(22, 10, 2), (22, 12, 1),
(23, 3, 2), (23, 11, 1),
(24, 8, 1), (24, 2, 1),
(25, 3, 1), (25, 12, 2),
(26, 2, 2), (26, 9, 1),
(27, 10, 1), (27, 1, 1),
(28, 8, 1), (28, 4, 1),
(29, 7, 2), (29, 12, 1),
(30, 3, 2), (30, 11, 1),
-- Q4 orders — holiday season
(31, 1, 3), (31, 2, 2),
(32, 3, 3),
(33, 2, 1), (33, 4, 2),
(34, 1, 2), (34, 9, 1),
(35, 2, 2), (35, 3, 1),
(36, 5, 1), (36, 6, 1),
(37, 3, 2),
(38, 1, 2), (38, 6, 1),
(39, 1, 2), (39, 2, 1),
(40, 3, 2), (40, 1, 1);

-- RETURNS (diffusers returned frequently; some candles too)
INSERT INTO returns (order_id, product_id, quantity, reason) VALUES
(12, 11, 1, 'Not as described'),
(18, 11, 1, 'Damaged'),
(22, 12, 1, 'Not as described'),
(25, 12, 1, 'Changed mind'),
(29, 12, 1, 'Not as described'),
(30, 11, 1, 'Damaged'),
(21, 9,  1, 'Not as described'),
(34, 9,  1, 'Changed mind'),
(24, 8,  1, 'Not as described');
