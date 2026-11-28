-- DB-06 | Category slugs use only lowercase letters, digits and hyphens
-- Type: data format (slugs are used in URLs, e.g. /category/hand-tools) | Expected: 0 rows
-- Known issue: BUG-013
SELECT id, name, slug
FROM categories
WHERE slug <> LOWER(slug)
   OR slug GLOB '*[^a-z0-9-]*'
   OR slug = '';
