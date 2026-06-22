-- ============================================================
-- Maison Noir Fragrance Co. — Database Schema
-- ============================================================

CREATE TABLE IF NOT EXISTS customers (
    customer_id   INTEGER PRIMARY KEY,
    first_name    TEXT    NOT NULL,
    last_name     TEXT    NOT NULL,
    city          TEXT,
    country       TEXT    NOT NULL
);

CREATE TABLE IF NOT EXISTS products (
    product_id    INTEGER PRIMARY KEY,
    product_name  TEXT    NOT NULL,
    category      TEXT    NOT NULL,  -- 'Eau de Parfum', 'Cologne', 'Candle', 'Diffuser'
    cost_price    REAL    NOT NULL,  -- what it costs to make/buy
    sale_price    REAL    NOT NULL   -- what it sells for
);

CREATE TABLE IF NOT EXISTS orders (
    order_id      INTEGER PRIMARY KEY,
    customer_id   INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date    TEXT    NOT NULL,  -- ISO format: YYYY-MM-DD
    region        TEXT    NOT NULL   -- 'UK', 'Europe', 'North America', 'Middle East'
);

CREATE TABLE IF NOT EXISTS order_items (
    item_id       INTEGER PRIMARY KEY,
    order_id      INTEGER NOT NULL REFERENCES orders(order_id),
    product_id    INTEGER NOT NULL REFERENCES products(product_id),
    quantity      INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS returns (
    return_id     INTEGER PRIMARY KEY,
    order_id      INTEGER NOT NULL REFERENCES orders(order_id),
    product_id    INTEGER NOT NULL REFERENCES products(product_id),
    quantity      INTEGER NOT NULL,
    reason        TEXT    NOT NULL   -- 'Wrong item', 'Damaged', 'Not as described', 'Changed mind'
);
