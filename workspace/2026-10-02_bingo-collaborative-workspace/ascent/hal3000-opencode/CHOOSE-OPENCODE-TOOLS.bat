@echo off
rem Choose which MCP tools and skills OpenCode uses in one project folder. You can also drop a folder on this file.
powershell.exe -NoProfile -ExecutionPolicy Bypass -STA -File "%~dp0Set-FolderTools.ps1" %*
