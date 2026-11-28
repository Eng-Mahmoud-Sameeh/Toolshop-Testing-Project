-- DB-10 | "Eco-friendly" flag is set exactly for CO2 rating A or B
-- Type: business rule (admin Settings: "products with CO2 rating A or B display a green ECO badge") | Expected: 0 rows
SELECT id, name, co2_rating, is_eco_friendly
FROM products
WHERE (co2_rating IN ('A', 'B') AND is_eco_friendly = 0)
   OR (co2_rating NOT IN ('A', 'B') AND is_eco_friendly = 1);
