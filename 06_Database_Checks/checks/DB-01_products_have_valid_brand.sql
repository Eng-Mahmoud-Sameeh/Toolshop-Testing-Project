-- DB-01 | Every product belongs to an existing brand
-- Type: referential integrity | Expected: 0 rows
SELECT p.id, p.name, p.brand_id
FROM products p
LEFT JOIN brands b ON b.id = p.brand_id
WHERE b.id IS NULL;
