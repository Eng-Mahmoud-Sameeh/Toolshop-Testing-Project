# Database check results

Run: 2026-11-28 15:12 UTC, database: `toolshop.db`

| Check | Rule | Status | Rows | Bug |
|---|---|---|---|---|
| DB-01 | Every product belongs to an existing brand | PASS | 0 |  |
| DB-02 | Every product belongs to an existing category | PASS | 0 |  |
| DB-03 | Every product has a price greater than 0 | PASS | 0 |  |
| DB-04 | No two products have the same name | PASS | 0 |  |
| DB-05 | Every sub-category points to an existing parent category | PASS | 0 |  |
| DB-06 | Category slugs use only lowercase letters, digits and hyphens | KNOWN | 1 | BUG-013 |
| DB-07 | Category slugs are unique | PASS | 0 |  |
| DB-08 | Brand names are unique | PASS | 0 |  |
| DB-09 | CO2 rating is one of A, B, C, D, E | PASS | 0 |  |
| DB-10 | "Eco-friendly" flag is set exactly for CO2 rating A or B | PASS | 0 |  |
| DB-11 | Every sub-category shown in the filters contains at least one product | KNOWN | 1 | BUG-014 |
| DB-12 | Products are assigned to a sub-category, not directly to a top-level category | PASS | 0 |  |

### DB-06 evidence (first 1 rows)

| id | name | slug |
|---|---|---|
| 01M8HAQVNVDW7QCK9MV6PNQCRF | Storage Solutions | storage solutions |

### DB-11 evidence (first 1 rows)

| id | name | parent_category |
|---|---|---|
| 01M8HAQVNVDW7QCK9MV6PNQCRA | Grinder | Power Tools |
