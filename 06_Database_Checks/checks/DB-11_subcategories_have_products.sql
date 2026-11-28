-- DB-11 | Every sub-category shown in the filters contains at least one product
-- Type: data completeness (an empty filter gives "There are no products found") | Expected: 0 rows
-- Known issue: BUG-014
SELECT c.id, c.name, parent.name AS parent_category
FROM categories c
JOIN categories parent ON parent.id = c.parent_id
LEFT JOIN products p ON p.category_id = c.id
GROUP BY c.id
HAVING COUNT(p.id) = 0;
