# 07 - Test Data and Tools

Test_Data.xlsx: accounts, addresses, boundary values, payment methods and the products used by the tests.

## Test data rules

* Only fake data: e-mails on `example.com`, generated passwords, the postcode-lookup address in the Netherlands.
* A fresh user per test, created through the API, never a shared account.
* Products are found by name: IDs change whenever the demo site resets.
* The only accepted address is the one returned by the site's postcode lookup (`1012AB 12 -> Lesingel, Steensel`); real cities are rejected (BUG-012).

## Environments

| Environment | URL | Used for |
|---|---|---|
| Main site | https://practicesoftwaretesting.com | Manual and UI tests |
| Main API | https://api.practicesoftwaretesting.com | API tests, test data, SQL checks |
| With-bugs site | https://with-bugs.practicesoftwaretesting.com | Exploratory testing, bug hunting |
| With-bugs API | https://api-with-bugs.practicesoftwaretesting.com | API tests against planted bugs |

## Tools

| Area | Tool | Version |
|---|---|---|
| Test management | Microsoft Excel | 365 |
| API testing | Postman, Newman, newman-reporter-htmlextra | latest |
| UI automation | Java (JDK 21+), Maven, Selenium, TestNG | 21, 3.9, 4.27, 7.10 |
| Reporting | Allure | 2.29 |
| Database | SQLite, Python 3 (standard library) | 3.x |
| CI/CD | GitHub Actions (4 workflows), Dependabot | - |
| Browsers | Chrome, Edge, Firefox | latest |
| OS | Windows 11 | - |
