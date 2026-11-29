-- Toolshop catalogue tables (SQLite).
-- Step 1 of 2: run this file, then 02_insert_data.sql.

DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS brands;

CREATE TABLE brands (
    id    TEXT PRIMARY KEY,
    name  TEXT NOT NULL,
    slug  TEXT NOT NULL
);

CREATE TABLE categories (
    id         TEXT PRIMARY KEY,
    parent_id  TEXT,              -- NULL = top-level category
    name       TEXT NOT NULL,
    slug       TEXT NOT NULL
);

CREATE TABLE products (
    id                 TEXT PRIMARY KEY,
    name               TEXT NOT NULL,
    price              REAL,
    brand_id           TEXT,      -- no FOREIGN KEY on purpose: the checks verify it
    category_id        TEXT,
    is_rental          INTEGER NOT NULL,   -- 0 / 1
    in_stock           INTEGER NOT NULL,   -- 0 / 1
    is_location_offer  INTEGER NOT NULL,   -- 0 / 1
    co2_rating         TEXT,
    is_eco_friendly    INTEGER NOT NULL    -- 0 / 1
);
