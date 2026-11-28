# 04 - UI Automation (Java + Selenium + TestNG)

| | |
|---|---|
| Stack | Java 21, Selenium 4, TestNG, Maven, Page Object Model, RestAssured (test data), Allure |
| Size | 8 test classes, 32 test methods, 43 test runs (data-driven), 9 page objects |
| Last full run | 27 Nov 2026, local Chrome -> 43/43 passed |
| Smoke suite | 10 tests, about 2 minutes |
| Coverage | Automation_Coverage.xlsx - every test method and the manual test cases it covers |

## Structure

```
src/test/java/com/toolshop/
config/      ConfigReader      settings from config.properties, -D options or environment variables
driver/      DriverFactory     Chrome / Firefox / Edge, headless option, one browser per thread
base/        BaseTest          fresh browser before each test, closed after
pages/       9 page objects    locators + actions per page
api/         ApiClient         creates a fresh test user through the API
data/        TestDataFactory, CsvDataReader
listeners/   screenshot on failure (attached to Allure), retry once
tests/       Login, Register, Search, SortFilter, Product, Cart, Checkout, Access
src/test/resources/
config.properties
testng.xml / testng-smoke.xml  regression suite / smoke suite
testdata/*.csv                 data for data-driven tests
```

## Run

Needs Java 21+, Maven 3.9+ and Chrome. From this folder:

```
mvn test -Dsuite=testng-smoke.xml     # smoke suite (10 tests)
mvn test                              # full regression (43 runs)
mvn test -Dbrowser=firefox            # other browser: chrome, edge, firefox
mvn test -Dheadless=true              # no browser window
mvn test -Dtest=CartTests             # one test class
mvn allure:serve                      # open the Allure report after a run
```

## Design decisions

* Independent tests: each test creates its own user through the API, so no test depends on a shared demo account or on another test.
* Products by name, never by ID: the demo site is reset regularly and IDs change.
* Explicit waits only, no `Thread.sleep` for synchronisation.
* Retry once for the public site's short outages; a real failure still fails.

## CI

* Build workflow: compiles the framework on every change (GitHub-hosted runner).
* UI Tests workflow: runs a chosen suite and browser on a self-hosted runner (label `toolshop-ui`).
  GitHub's own machines get the site's Cloudflare check ("Just a moment...") instead of the shop, so they cannot run UI tests. The check is not bypassed.

Set up a self-hosted runner on your PC: GitHub -> Settings -> Actions -> Runners -> New self-hosted runner -> Windows -> follow the commands, and add the label `toolshop-ui`.
