@echo off
rem Installs the MSAccess VCS add-in and the Access skill and MCM rules for OpenCode. Close Microsoft Access first.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install-AccessKit.ps1" %*
set "RC=%ERRORLEVEL%"
if "%~1"=="" pause
exit /b %RC%
