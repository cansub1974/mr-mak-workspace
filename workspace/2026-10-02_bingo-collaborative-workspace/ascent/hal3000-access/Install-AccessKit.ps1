<#
Access development kit for HAL3000: the MSAccess VCS add-in (v5.1.0) and OpenCode's Access skill and MCM rules.
Offline, no administrator rights. Needs Microsoft Access (Office 16) and, for the OpenCode part, OpenCode-HAL3000.
- Installs the add-in for this Windows user (%AppData%\MSAccessVCS). It runs its own silent installer; for that one
  step this script trusts its private copy folder in Access, and removes that trust afterwards.
- Adds two OpenCode skills, usable from any folder and read only when a chat needs them: ms-access-vcs (the Access
  text format) and mcm-access (the MCM working copy, commands and the tables BCW reads).
- Puts Mcm-Dev.ps1 in C:\OpenCode\mcm\tools for START-MCM-DEV.bat and for OpenCode.
Re-running is safe. Close Microsoft Access first.
#>
param([string]$WorkRoot = 'C:\OpenCode\mcm', [switch]$SkipAddIn, [switch]$SkipOpenCode)
$ErrorActionPreference = 'Stop'
$src = $PSScriptRoot
function Step($t) { Write-Host ''; Write-Host "== $t" -ForegroundColor Cyan }

Step 'Checking the package'
foreach ($line in Get-Content (Join-Path $src 'SHA256SUMS.txt')) {
  if (-not $line.Trim()) { continue }
  $h, $n = $line -split '\s+\*?', 2
  $f = Join-Path $src $n
  if (!(Test-Path -LiteralPath $f)) { throw "Missing $n beside this installer." }
  if ((Get-FileHash -LiteralPath $f -Algorithm SHA256).Hash.ToLower() -ne $h) { throw "$n is damaged (checksum mismatch)." }
}
Write-Host 'Package checksums OK.'

if (-not $SkipAddIn) {
  Step 'Installing the MSAccess VCS add-in (export and build Access databases as text)'
  $exe = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\MSACCESS.EXE' -ErrorAction SilentlyContinue).'(default)'
  if (-not $exe -or !(Test-Path -LiteralPath $exe)) { throw 'Microsoft Access is not installed on this PC.' }
  if (Get-Process MSACCESS -ErrorAction SilentlyContinue) { throw 'Microsoft Access is open. Save your work, close every Access window, then run this again.' }
  $stage = Join-Path $env:LOCALAPPDATA 'MCM-Dev-Kit\install'
  New-Item -ItemType Directory -Force $stage | Out-Null
  $accda = Join-Path $stage 'Version Control.accda'
  Copy-Item -LiteralPath (Join-Path $src 'Version Control.accda') $accda -Force
  Unblock-File -LiteralPath $accda
  $status = Join-Path $stage 'install-status.json'
  Remove-Item -LiteralPath $status -ErrorAction SilentlyContinue
  # The add-in's code only runs from a trusted location; trust this private folder for the install only.
  $trust = 'HKCU:\Software\Microsoft\Office\16.0\Access\Security\Trusted Locations\MCM-Dev-Kit-Install'
  New-Item -Path $trust -Force | Out-Null
  New-ItemProperty -Path $trust -Name Path -Value ($stage + '\') -PropertyType String -Force | Out-Null
  New-ItemProperty -Path $trust -Name Description -Value 'MCM dev kit: VCS add-in install (removed afterwards)' -PropertyType String -Force | Out-Null
  try {
    # /cmd must come last: Access hands everything after it to the add-in, which takes all of it after SILENT as the path.
    $p = Start-Process -FilePath $exe -ArgumentList ('"' + $accda + '" /cmd INSTALL SILENT ' + $status) -PassThru
    if (-not $p.WaitForExit(300000)) { $p.Kill(); throw 'The add-in installer did not finish within 5 minutes.' }
  } finally { Remove-Item -Path $trust -Recurse -Force -ErrorAction SilentlyContinue }
  $result = if (Test-Path -LiteralPath $status) { Get-Content -LiteralPath $status -Raw | ConvertFrom-Json } else { $null }
  $installed = Join-Path $env:APPDATA 'MSAccessVCS\Version Control.accda'
  if (-not $result) { throw 'The add-in installer did not start (Access blocked its code). Open "Version Control.accda" from this folder, enable content and press Install Add-In.' }
  if ($result.status -ne 'complete' -or !(Test-Path -LiteralPath $installed)) { throw "The add-in install did not complete: $($result.status) $($result.error)" }
  Write-Host "Add-in installed: $installed (ribbon tab 'Version Control' in Access)."
}

Step "Preparing the working folder $WorkRoot"
New-Item -ItemType Directory -Force (Join-Path $WorkRoot 'tools') | Out-Null
Copy-Item -LiteralPath (Join-Path $src 'Mcm-Dev.ps1') (Join-Path $WorkRoot 'tools\Mcm-Dev.ps1') -Force
# Rebuilding the working copy reopens it; Access would stop at a hidden security notice unless this folder is trusted.
# Only this folder (not its subfolders), and it only ever holds the working copy.
$work = 'HKCU:\Software\Microsoft\Office\16.0\Access\Security\Trusted Locations\MCM-Dev-Kit-Work'
New-Item -Path $work -Force | Out-Null
New-ItemProperty -Path $work -Name Path -Value ((Resolve-Path $WorkRoot).Path.TrimEnd('\') + '\') -PropertyType String -Force | Out-Null
New-ItemProperty -Path $work -Name Description -Value 'MCM dev kit: working copy of the MCM database' -PropertyType String -Force | Out-Null
Write-Host "Mcm-Dev.ps1 is in $WorkRoot\tools; Access trusts $WorkRoot for the working copy."

if (-not $SkipOpenCode) {
  Step 'Adding the Access skills to OpenCode (any folder)'
  $cfg = Join-Path $env:USERPROFILE '.config\opencode'
  $file = Join-Path $cfg 'opencode.json'
  if (!(Test-Path -LiteralPath $file)) {
    Write-Host 'OpenCode is not installed for this Windows user; skipped. Install OpenCode-HAL3000, then run this again.' -ForegroundColor Yellow
  } else {
    $skills = Join-Path $cfg 'skills'
    New-Item -ItemType Directory -Force $skills | Out-Null
    foreach ($s in 'ms-access-vcs', 'mcm-access') { Copy-Item -LiteralPath (Join-Path $src "skill\$s") $skills -Recurse -Force }
    # The lean settings allow only listed skills; allow these two.
    $c = Get-Content -LiteralPath $file -Raw -Encoding UTF8 | ConvertFrom-Json
    $rules = $c.permission.skill
    if ($rules -is [Management.Automation.PSCustomObject] -and ($rules.'ms-access-vcs' -ne 'allow' -or $rules.'mcm-access' -ne 'allow')) {
      Copy-Item -LiteralPath $file ("$file.bak-" + (Get-Date -Format 'yyyyMMdd-HHmmss'))
      foreach ($s in 'ms-access-vcs', 'mcm-access') { $rules | Add-Member -NotePropertyName $s -NotePropertyValue 'allow' -Force }
      [IO.File]::WriteAllText($file, ($c | ConvertTo-Json -Depth 20), (New-Object Text.UTF8Encoding $false))
    }
    Write-Host 'OpenCode: skills ms-access-vcs and mcm-access added, in every folder. Restart OpenCode to pick them up.'
  }
}

Write-Host ''
Write-Host 'Done. Next: START-MCM-DEV.bat makes a working copy of the MCM database and its text source in C:\OpenCode\mcm.' -ForegroundColor Green
