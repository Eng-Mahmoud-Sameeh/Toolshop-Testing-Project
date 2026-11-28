-- DB-05 | Every sub-category points to an existing parent category
-- Type: referential integrity (self-join) | Expected: 0 rows
SELECT child.id, child.name, child.parent_id
FROM categories child
LEFT JOIN categories parent ON parent.id = child.parent_id
WHERE child.parent_id IS NOT NULL
  AND parent.id IS NULL;
