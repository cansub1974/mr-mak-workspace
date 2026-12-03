@echo off
rem Adds the web apps kit: offline libraries, starter app, docs, the web-apps skill for OpenCode and the apps server in Docker (port 8090). Start Docker Desktop and close OpenCode first.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Add-WebApps.ps1" %*
pause
