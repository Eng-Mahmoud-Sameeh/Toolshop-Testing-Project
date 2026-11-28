@echo off
rem Full regression suite: 43 test runs. Add -Dheadless=true to hide the browser.
cd /d "%~dp0"
call mvn -B test -Dsuite=testng.xml %*
