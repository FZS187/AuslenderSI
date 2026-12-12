@echo off
setlocal
node "%~dp0api-menu.mjs" %*
set "api_demo_result=%errorlevel%"
if not "%api_demo_result%"=="0" pause
exit /b %api_demo_result%
