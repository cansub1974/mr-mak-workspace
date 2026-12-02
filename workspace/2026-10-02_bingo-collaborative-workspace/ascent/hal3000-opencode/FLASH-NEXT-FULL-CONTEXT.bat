@echo off
rem Gives Flash-Next its full 262144-token context on the Ascent and in OpenCode. Close OpenCode first; run when BCW chat is idle.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Set-FlashNextContext.ps1" %*
pause
