@echo off
rem Adds OfficeCLI (create, read and edit Word .docx files; Word not needed), fill-docx for {{marker}} templates and their skills to OpenCode. Close OpenCode first.
set "D=%LOCALAPPDATA%\OfficeCLI"
if not exist "%D%" mkdir "%D%"
copy /Y "%~dp0officecli.exe" "%D%\officecli.exe" >nul
copy /Y "%~dp0Fill-DocxTemplate.ps1" "%D%\" >nul
copy /Y "%~dp0fill-docx.cmd" "%D%\" >nul
"%D%\officecli.exe" config autoUpdate false >nul
"%D%\officecli.exe" skills install word opencode >nul
xcopy "%~dp0docx-template" "%USERPROFILE%\.config\opencode\skills\docx-template\" /E /I /Y /Q >nul
rem No background officecli process, so a finished document is never left locked when Word opens it.
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "[Environment]::SetEnvironmentVariable('OFFICECLI_NO_AUTO_RESIDENT', '1', 'User'); $d = Join-Path $env:LOCALAPPDATA 'OfficeCLI'; $p = [string][Environment]::GetEnvironmentVariable('Path', 'User'); if ($p -notlike ('*' + $d + '*')) { [Environment]::SetEnvironmentVariable('Path', ($p.TrimEnd(';') + ';' + $d), 'User') }; $f = Join-Path $env:USERPROFILE '.config\opencode\opencode.json'; if (Test-Path $f) { $c = Get-Content $f -Raw -Encoding UTF8 | ConvertFrom-Json; $s = $c.permission.skill; $new = @('officecli-docx', 'docx-template' | Where-Object { $s.$_ -ne 'allow' }); if ($s -is [Management.Automation.PSCustomObject] -and $new) { Copy-Item $f ($f + '.bak'); foreach ($n in $new) { $s | Add-Member -NotePropertyName $n -NotePropertyValue 'allow' -Force }; [IO.File]::WriteAllText($f, ($c | ConvertTo-Json -Depth 20)) } }"
echo Done. Restart OpenCode, then ask it to read, make or fill in a .docx.
pause
