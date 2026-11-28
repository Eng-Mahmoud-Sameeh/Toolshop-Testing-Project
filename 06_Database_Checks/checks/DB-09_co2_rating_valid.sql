-- DB-09 | CO2 rating is one of A, B, C, D, E
-- Type: allowed values (equivalence partitioning) | Expected: 0 rows
SELECT id, name, co2_rating
FROM products
WHERE co2_rating IS NULL
   OR co2_rating NOT IN ('A', 'B', 'C', 'D', 'E');
