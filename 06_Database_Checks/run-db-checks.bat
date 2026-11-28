@echo off
rem Loads the catalogue into SQLite and runs all SQL checks.
rem Usage: run-db-checks.bat [offline]
cd /d "%~dp0"
if /i "%1"=="offline" (
  python scripts\load_api_data.py --from-json data\api_export_2026-11-28.json
) else (
  python scripts\load_api_data.py
)
if errorlevel 1 exit /b 1
python scripts\run_checks.py
set RESULT=%errorlevel%
python scripts\run_report.py
echo.
echo Results: %~dp0results\db-check-results.md
exit /b %RESULT%
