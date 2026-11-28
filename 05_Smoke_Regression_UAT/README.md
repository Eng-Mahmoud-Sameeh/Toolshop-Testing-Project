# 05 - Smoke, Regression and UAT

Test_Suites.xlsx defines three suites, built from the tests in the other folders:

| Suite | Purpose | When | What runs |
|---|---|---|---|
| Smoke | Is the build stable enough to test? | After every deployment | 10 UI tests (`testng-smoke.xml`) + 3 key API requests |
| Regression | Did a change break something that worked? | Before every release, nightly in CI | 55 manual cases, 23 API requests, 43 UI runs, 12 SQL checks |
| UAT | Does it meet the business need? | Before go-live, by business users | 8 end-to-end scenarios written in business language |

UAT scenarios are prepared by QA and marked Ready for UAT; sign-off belongs to the business users, not to QA.
