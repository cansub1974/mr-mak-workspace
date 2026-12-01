@echo off
rem Adds the ms-access-vcs skill (MS Access source files from the MSAccess VCS add-in) to OpenCode. Close OpenCode first.
xcopy "%~dp0ms-access-vcs" "%USERPROFILE%\.config\opencode\skills\ms-access-vcs\" /E /I /Y /Q >nul
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$f = Join-Path $env:USERPROFILE '.config\opencode\opencode.json'; if (Test-Path $f) { $c = Get-Content $f -Raw -Encoding UTF8 | ConvertFrom-Json; $s = $c.permission.skill; if ($s -is [Management.Automation.PSCustomObject] -and $s.'ms-access-vcs' -ne 'allow') { Copy-Item $f ($f + '.bak'); $s | Add-Member -NotePropertyName 'ms-access-vcs' -NotePropertyValue 'allow' -Force; [IO.File]::WriteAllText($f, ($c | ConvertTo-Json -Depth 20)) } }"
echo Done. Restart OpenCode: the ms-access-vcs skill works in every folder.
pause
