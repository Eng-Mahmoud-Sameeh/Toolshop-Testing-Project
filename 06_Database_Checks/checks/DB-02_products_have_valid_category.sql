-- DB-02 | Every product belongs to an existing category
-- Type: referential integrity | Expected: 0 rows
SELECT p.id, p.name, p.category_id
FROM products p
LEFT JOIN categories c ON c.id = p.category_id
WHERE c.id IS NULL;
