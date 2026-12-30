-- ============================================================
-- SQL Sales Analysis — table schema
-- Author: Sudhir Wagh (github.com/waghsudhir007)
--
-- One row = one order line from data/sales_data.csv
-- (300 sample orders, January–December 2026).
-- total_amount = quantity * unit_price (verified for every row).
-- ============================================================

CREATE TABLE sales (
    order_id     INTEGER PRIMARY KEY,
    order_date   TEXT    NOT NULL,   -- stored as YYYY-MM-DD
    customer     TEXT    NOT NULL,   -- sample customer label, e.g. 'Customer 16'
    city         TEXT    NOT NULL,   -- Mumbai, Pune, Nagpur, Nashik, Nandurbar
    product      TEXT    NOT NULL,
    category     TEXT    NOT NULL,   -- Electronics, Furniture, Home, Stationery
    quantity     INTEGER NOT NULL,
    unit_price   INTEGER NOT NULL,   -- price per unit, in INR
    total_amount INTEGER NOT NULL    -- quantity * unit_price, in INR
);
