@echo off
rem Runs the Postman collection with Newman.
rem Usage: run-api-tests.bat [toolshop | toolshop-with-bugs]
setlocal
cd /d "%~dp0"
set ENV=%1
if "%ENV%"=="" set ENV=toolshop
if not exist reports mkdir reports
newman run postman\Toolshop-API.postman_collection.json ^
  -e postman\%ENV%.postman_environment.json ^
  -r cli,htmlextra ^
  --reporter-htmlextra-export reports\api-report.html
echo.
echo Report: %~dp0reports\api-report.html
endlocal
