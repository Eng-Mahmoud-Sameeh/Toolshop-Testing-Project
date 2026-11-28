-- DB-03 | Every product has a price greater than 0
-- Type: business rule (BVA: 0 and negative prices are invalid) | Expected: 0 rows
SELECT id, name, price
FROM products
WHERE price IS NULL OR price <= 0;
