-- DB-12 | Products are assigned to a sub-category, not directly to a top-level category
-- Type: data structure | Expected: 0 rows
SELECT p.id, p.name, c.name AS category
FROM products p
JOIN categories c ON c.id = p.category_id
WHERE c.parent_id IS NULL;
