-- DB-04 | No two products have the same name
-- Type: data quality | Expected: 0 rows
SELECT name, COUNT(*) AS times_used
FROM products
GROUP BY LOWER(TRIM(name))
HAVING COUNT(*) > 1;
