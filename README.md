# Toolshop QA Testing Project

End-to-end QA project for [Practice Software Testing - Toolshop](https://practicesoftwaretesting.com), a demo online shop for tools.
It covers the full test life cycle: requirements analysis, test planning, manual testing, bug reporting, API testing, UI automation, SQL data checks, CI/CD and test reporting.

Author: Mahmoud Sameeh, ISTQB CTFL v4.0

---

## Results at a glance

| Area | Folder | Numbers |
|---|---|---|
| Requirements | [01_Requirements](01_Requirements) | ~40 features explored, 10 requirements traced end to end |
| Manual testing | [02_Manual_Testing](02_Manual_Testing) | 55 test cases, 26 executed, 26 passed, 14 bugs (1 High, 8 Medium, 5 Low) |
| API testing | [03_API_Testing](03_API_Testing) | 23 requests, 77 assertions, Postman + Newman, 77/77 passed |
| UI automation | [04_Automation_Selenium](04_Automation_Selenium) | 32 test methods -> 43 runs, 9 page objects, 43/43 passed |
| Smoke / Regression / UAT | [05_Smoke_Regression_UAT](05_Smoke_Regression_UAT) | 10 smoke tests, regression suite, 8 UAT scenarios |
| Database checks | [06_Database_Checks](06_Database_Checks) | 12 SQL checks, 10 passed, 2 known bugs |
| Test data and tools | [07_Test_Data_and_Tools](07_Test_Data_and_Tools) | Fake accounts, addresses, boundary values, environments |
| Reports | [08_Reports](08_Reports) | Test Summary Report (Word + PDF), Execution dashboard |

## Project structure

```
01_Requirements/            Feature list, test plan, traceability matrix
02_Manual_Testing/          Test cases and bug reports (Excel)
03_API_Testing/             Postman collection + environments, API test cases
04_Automation_Selenium/     Java + Selenium + TestNG framework (Maven project)
05_Smoke_Regression_UAT/    Suite definitions and UAT scenarios
06_Database_Checks/         SQLite schema, SQL checks, Python runner
07_Test_Data_and_Tools/     Test data and environment details
08_Reports/                 Final test summary and execution reports
.github/
    workflows/              api-tests, db-checks, build, ui-tests
    actions/                shared Java + Maven setup
    scripts/                Newman summary for the run page
    ISSUE_TEMPLATE/         bug report form
    dependabot.yml          weekly dependency updates
```

## Tech stack

Java 21, Selenium WebDriver 4, TestNG, Maven, Page Object Model, RestAssured, Allure, Postman, Newman, SQL (SQLite), Python, Git, GitHub Actions, Excel

## CI/CD

| Workflow | Runs on | When | What it does |
|---|---|---|---|
| API Tests | GitHub-hosted | Change in `03_API_Testing`, nightly, on demand | Runs the Postman collection, HTML + JUnit report, summary on the run page |
| DB Checks | GitHub-hosted | Change in `06_Database_Checks`, nightly, on demand | Loads the live catalogue into SQLite, runs the SQL checks |
| Build | GitHub-hosted | Change in `04_Automation_Selenium` | Compiles the Selenium framework and all tests |
| UI Tests | Self-hosted | On demand (suite + browser) | Runs the Selenium suite, Allure report, screenshots of failures |

Why UI tests need a self-hosted runner: the demo site uses a Cloudflare bot check. GitHub's servers get *"Just a moment... Performing security verification"* instead of the shop. Bypassing a site's bot protection is not acceptable, so the UI suite runs on a trusted machine and the GitHub-hosted workflows cover everything else.

## How to run

| What | Where | Command |
|---|---|---|
| API tests | `03_API_Testing` | `npm install` then `npm run test:api` |
| UI smoke tests | `04_Automation_Selenium` | `mvn test -Dsuite=testng-smoke.xml` |
| UI regression | `04_Automation_Selenium` | `mvn test` |
| SQL checks | `06_Database_Checks` | `python scripts/load_api_data.py` then `python scripts/run_checks.py` |

Requirements: Java 21+, Maven 3.9+, Node.js 18+, Python 3, Chrome. More details in each folder's README.

## Test approach

* Risk-based: priority = how often a feature is used x how much damage a failure causes. Checkout, cart and login are P1.
* Manual first, then automate: 37 of 55 manual cases were marked for automation and became the automated suite.
* Independent tests: each UI test creates its own user through the API.
* No hard-coded IDs: products are found by name, because the demo site resets.
* Test pyramid: most checks at API and data level (fast, stable), fewer through the UI.

## Bugs found (highlights)

| ID | Severity | Summary |
|---|---|---|
| BUG-007 | High | Cart line total shows `$00.00` for a $14.15 product (with-bugs site) |
| BUG-002 | Medium | Credit card payment shows only "Unknown error" (main site) |
| BUG-012 | Medium | API rejects real cities such as Amsterdam (main site, found by CI) |
| BUG-003 | Medium | "Price (Low - High)" sorts from high to low (with-bugs site) |
| BUG-013 | Low | Category slug contains a space (found by SQL check DB-06) |
| BUG-014 | Low | Sub-category "Grinder" shown in filters but empty (SQL check DB-11) |

All 14 reports: [02_Manual_Testing/Bug_Report.xlsx](02_Manual_Testing).

## Known limitations

* The application is a shared public demo: data changes, and the site is sometimes reset or briefly down.
* Performance, security, social login, mobile browsers and other languages are out of scope (reasons in the test plan).
