# 08 - Reports

Final deliverables of the test cycle (24-28 Nov 2026).

| File | For whom | Contents |
|---|---|---|
| Test_Summary_Report.docx / .pdf | Manager, team | Results, defects, exit criteria, risks, recommendation |
| Test_Execution_Report.xlsx | Team | Dashboard per test level with charts, defect list, exit criteria |
| DB_Check_Results.md | Team | Latest SQL data-quality results with evidence rows |

## Results

| Test level | Planned | Executed | Passed | Failed |
|---|---|---|---|---|
| Manual | 55 | 26 | 26 | 0 |
| API (requests / assertions) | 23 / 77 | 23 / 77 | 23 / 77 | 0 |
| UI automation (runs) | 43 | 43 | 43 | 0 |
| SQL checks | 12 | 12 | 10 | 0 new (2 known bugs) |

Bugs: 14 (Critical 0, High 1, Medium 8, Low 5).

CI reports (Newman HTML, Allure, SQL results) are attached to each run under Actions -> run -> Artifacts.
