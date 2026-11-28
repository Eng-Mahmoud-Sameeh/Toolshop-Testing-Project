-- DB-08 | Brand names are unique
-- Type: data quality | Expected: 0 rows
SELECT name, COUNT(*) AS times_used
FROM brands
GROUP BY LOWER(TRIM(name))
HAVING COUNT(*) > 1;
