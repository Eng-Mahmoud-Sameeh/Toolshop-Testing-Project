-- DB-07 | Category slugs are unique
-- Type: data quality | Expected: 0 rows
SELECT slug, COUNT(*) AS times_used
FROM categories
GROUP BY slug
HAVING COUNT(*) > 1;
