@echo off
rem Lean, faster OpenCode with fewer approvals. Close OpenCode first. See README.txt.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Set-LeanOpenCode.ps1"
pause
