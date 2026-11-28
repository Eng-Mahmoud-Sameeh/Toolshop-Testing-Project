@echo off
rem Smoke suite: 10 quick checks of the main flows (about 2 minutes).
cd /d "%~dp0"
call mvn -B test -Dsuite=testng-smoke.xml %*
