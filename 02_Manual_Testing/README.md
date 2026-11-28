# 02 - Manual Testing

| File | Contents |
|---|---|
| Test_Cases.xlsx | 55 test cases for the 8 in-scope features, 26 executed, 26 passed, 29 not run, Summary sheet with formulas |
| Bug_Report.xlsx | 14 bug reports (1 High, 8 Medium, 5 Low) with steps, expected / actual result, evidence, Summary sheet |

## Test design techniques used

| Technique | Example |
|---|---|
| Equivalence partitioning | Search with lower / upper / mixed case returns the same products |
| Boundary value analysis | Password length 7 / 8 / 9, quantity 0 / 1 / 99 / 100 |
| Decision table | Password rules: upper case + lower case + digit + symbol |
| State transition | Cart -> sign in -> address -> payment -> order confirmed |
| Error guessing | Empty payment fields, double click on "Confirm" |
| Use case | Guest checkout without an account |

Cases with Automate? = Yes are implemented in [04_Automation_Selenium](../04_Automation_Selenium).
