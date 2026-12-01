@echo off
rem Copies the MCM database to C:\OpenCode\mcm and exports it as text for OpenCode. The original is only read.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Mcm-Dev.ps1" setup %*
set "RC=%ERRORLEVEL%"
if "%~1"=="" pause
exit /b %RC%
