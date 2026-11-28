# 06 - Database Checks (SQL)

Data-quality testing of the product catalogue with SQL.
The demo site does not give database access, so the catalogue is loaded from the public API into a local SQLite database, then checked with SQL queries.

```
API (/brands, /categories, /products)  ->  scripts/load_api_data.py  ->  toolshop.db  ->  checks/*.sql  ->  results/
```

| Folder / file | Contents |
|---|---|
| schema/01_create_tables.sql | Tables `brands`, `categories`, `products` |
| checks/DB-01 ... DB-12 | One SQL check per file. A check passes when it returns 0 rows; each returned row is a defect |
| reports/ | Reporting queries: products per category, price statistics per brand |
| scripts/ | Python (standard library only): load data, run checks, run reports |
| data/api_export_2026-11-28.json | Snapshot used for the documented run (works offline) |
| SQL_Test_Cases.xlsx | Every check with its query, expected and actual result |

## Results (28 Nov 2026)

12 checks: 10 passed, 2 known bugs, 0 new failures

| Check | Finding | Bug |
|---|---|---|
| DB-06 | Category "Storage Solutions" has slug `storage solutions` (space in a URL slug) | BUG-013 |
| DB-11 | Sub-category "Grinder" is shown in the filters but has no products | BUG-014 |

## SQL used

`LEFT JOIN ... IS NULL` (orphan records), `GROUP BY ... HAVING COUNT(*) > 1` (duplicates), `NOT IN`, `NOT EXISTS`, `GLOB` pattern (format), `CASE`, `AVG / MIN / MAX`, self-join on `categories` (parent / child).

## Run

Needs Python 3 (no extra packages). From this folder:

```
python scripts/load_api_data.py                                         # load live data from the API
python scripts/load_api_data.py --from-json data/api_export_2026-11-28.json   # or use the saved snapshot
python scripts/run_checks.py                                            # run DB-01 ... DB-12
python scripts/run_report.py                                            # reporting queries
```
The script exits with code 1 only for new failures; checks linked to a known bug are reported as KNOWN.
In CI the workflow DB Checks runs every night.
