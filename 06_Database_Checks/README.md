# 06 - Database Checks (SQL)

Data-quality testing of the product catalogue with SQL.
The demo site does not give database access, so its catalogue (taken from the public API on 28 Nov 2026) is saved as SQL
and loaded into a local SQLite database. On a real project the same queries would run against the test database.

| Folder / file | Contents |
|---|---|
| setup/01_create_tables.sql | Tables brands, categories, products |
| setup/02_insert_data.sql | The catalogue data: 2 brands, 19 categories, 53 products |
| checks/DB-01 ... DB-12 | One SQL check per file. A check passes when it returns 0 rows; each returned row is a defect |
| checks/00_run_all_checks.sql | Runs all 12 checks in one go and shows PASS / KNOWN / FAIL per check |
| reports/ | Reporting queries: products per category, price statistics per brand |
| SQL_Test_Cases.xlsx | Every check with its query, expected and actual result |

## How to run

Tool: [DB Browser for SQLite](https://sqlitebrowser.org) (free).

1. New Database -> save it as `toolshop.db` in this folder (it is ignored by git).
2. Execute SQL tab -> open `setup/01_create_tables.sql` -> Execute all (F5).
3. Open `setup/02_insert_data.sql` -> Execute all -> Write Changes (Ctrl+S).
4. Open `checks/00_run_all_checks.sql` -> Execute all: one row per check with its status.
5. For a check that is not PASS, open its own file (e.g. `checks/DB-06_category_slug_format.sql`) to see the bad rows.

With the sqlite3 command line tool instead:

```
sqlite3 toolshop.db < setup/01_create_tables.sql
sqlite3 toolshop.db < setup/02_insert_data.sql
sqlite3 -header -column toolshop.db < checks/00_run_all_checks.sql
```

## Results (28 Nov 2026)

12 checks: 10 passed, 2 known bugs, 0 new failures

| Check | Finding | Bug |
|---|---|---|
| DB-06 | Category "Storage Solutions" has slug `storage solutions` (space in a URL slug) | BUG-013 |
| DB-11 | Sub-category "Grinder" is shown in the filters but has no products | BUG-014 |

## SQL used

`LEFT JOIN ... IS NULL` (orphan records), `GROUP BY ... HAVING COUNT(*) > 1` (duplicates), `NOT IN`,
`GLOB` pattern (format), `CASE`, `AVG / MIN / MAX`, self-join on `categories` (parent / child), `UNION ALL` and sub-queries (summary).
