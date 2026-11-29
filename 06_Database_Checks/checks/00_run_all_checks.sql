-- Runs all 12 checks at once and shows how many rows each one returns.
-- 0 rows = PASS. Rows in a check with a known bug = KNOWN. Any other rows = new FAIL:
-- open that check's own file to see the bad rows.

SELECT check_id,
       rule,
       rows_found,
       CASE WHEN rows_found = 0 THEN 'PASS'
            WHEN known_bug <> '' THEN 'KNOWN'
            ELSE 'FAIL' END AS status,
       known_bug
FROM (
    SELECT 'DB-01' AS check_id,
           'Every product belongs to an existing brand' AS rule,
           (SELECT COUNT(*) FROM (
        SELECT p.id, p.name, p.brand_id
        FROM products p
        LEFT JOIN brands b ON b.id = p.brand_id
        WHERE b.id IS NULL
           )) AS rows_found,
           '' AS known_bug
    UNION ALL
    SELECT 'DB-02' AS check_id,
           'Every product belongs to an existing category' AS rule,
           (SELECT COUNT(*) FROM (
        SELECT p.id, p.name, p.category_id
        FROM products p
        LEFT JOIN categories c ON c.id = p.category_id
        WHERE c.id IS NULL
           )) AS rows_found,
           '' AS known_bug
    UNION ALL
    SELECT 'DB-03' AS check_id,
           'Every product has a price greater than 0' AS rule,
           (SELECT COUNT(*) FROM (
        SELECT id, name, price
        FROM products
        WHERE price IS NULL OR price <= 0
           )) AS rows_found,
           '' AS known_bug
    UNION ALL
    SELECT 'DB-04' AS check_id,
           'No two products have the same name' AS rule,
           (SELECT COUNT(*) FROM (
        SELECT name, COUNT(*) AS times_used
        FROM products
        GROUP BY LOWER(TRIM(name))
        HAVING COUNT(*) > 1
           )) AS rows_found,
           '' AS known_bug
    UNION ALL
    SELECT 'DB-05' AS check_id,
           'Every sub-category points to an existing parent category' AS rule,
           (SELECT COUNT(*) FROM (
        SELECT child.id, child.name, child.parent_id
        FROM categories child
        LEFT JOIN categories parent ON parent.id = child.parent_id
        WHERE child.parent_id IS NOT NULL
          AND parent.id IS NULL
           )) AS rows_found,
           '' AS known_bug
    UNION ALL
    SELECT 'DB-06' AS check_id,
           'Category slugs use only lowercase letters, digits and hyphens' AS rule,
           (SELECT COUNT(*) FROM (
        SELECT id, name, slug
        FROM categories
        WHERE slug <> LOWER(slug)
           OR slug GLOB '*[^a-z0-9-]*'
           OR slug = ''
           )) AS rows_found,
           'BUG-013' AS known_bug
    UNION ALL
    SELECT 'DB-07' AS check_id,
           'Category slugs are unique' AS rule,
           (SELECT COUNT(*) FROM (
        SELECT slug, COUNT(*) AS times_used
        FROM categories
        GROUP BY slug
        HAVING COUNT(*) > 1
           )) AS rows_found,
           '' AS known_bug
    UNION ALL
    SELECT 'DB-08' AS check_id,
           'Brand names are unique' AS rule,
           (SELECT COUNT(*) FROM (
        SELECT name, COUNT(*) AS times_used
        FROM brands
        GROUP BY LOWER(TRIM(name))
        HAVING COUNT(*) > 1
           )) AS rows_found,
           '' AS known_bug
    UNION ALL
    SELECT 'DB-09' AS check_id,
           'CO2 rating is one of A, B, C, D, E' AS rule,
           (SELECT COUNT(*) FROM (
        SELECT id, name, co2_rating
        FROM products
        WHERE co2_rating IS NULL
           OR co2_rating NOT IN ('A', 'B', 'C', 'D', 'E')
           )) AS rows_found,
           '' AS known_bug
    UNION ALL
    SELECT 'DB-10' AS check_id,
           '"Eco-friendly" flag is set exactly for CO2 rating A or B' AS rule,
           (SELECT COUNT(*) FROM (
        SELECT id, name, co2_rating, is_eco_friendly
        FROM products
        WHERE (co2_rating IN ('A', 'B') AND is_eco_friendly = 0)
           OR (co2_rating NOT IN ('A', 'B') AND is_eco_friendly = 1)
           )) AS rows_found,
           '' AS known_bug
    UNION ALL
    SELECT 'DB-11' AS check_id,
           'Every sub-category shown in the filters contains at least one product' AS rule,
           (SELECT COUNT(*) FROM (
        SELECT c.id, c.name, parent.name AS parent_category
        FROM categories c
        JOIN categories parent ON parent.id = c.parent_id
        LEFT JOIN products p ON p.category_id = c.id
        GROUP BY c.id
        HAVING COUNT(p.id) = 0
           )) AS rows_found,
           'BUG-014' AS known_bug
    UNION ALL
    SELECT 'DB-12' AS check_id,
           'Products are assigned to a sub-category, not directly to a top-level category' AS rule,
           (SELECT COUNT(*) FROM (
        SELECT p.id, p.name, c.name AS category
        FROM products p
        JOIN categories c ON c.id = p.category_id
        WHERE c.parent_id IS NULL
           )) AS rows_found,
           '' AS known_bug
)
ORDER BY check_id;
