<#
MCM database development on HAL3000, on a working copy only. Uses the MSAccess VCS add-in (Install-AccessKit.ps1).
  setup   Pick the MCM database (or -Source), copy it to C:\OpenCode\mcm, export it as text and start a Git history there.
          The original file is only read (copied); nothing is written to it.
  export  Export the working copy again (after changing it in Access by hand), so the text source matches it.
          Refused while the text source has uncommitted edits, because an export overwrites them.
  build   Rebuild the working copy from the text source (after OpenCode edited it). Prints success or the log to read.
  status  Show the working copy, the source folder, Git changes and any linked tables.
Run: powershell -NoProfile -ExecutionPolicy Bypass -File C:\OpenCode\mcm\tools\Mcm-Dev.ps1 build
#>
param([ValidateSet('setup', 'export', 'build', 'status')][string]$Action = 'status', [string]$Source, [string]$Work = 'C:\OpenCode\mcm', [switch]$Force)
$ErrorActionPreference = 'Stop'
$api = Join-Path $env:APPDATA 'MSAccessVCS\Version Control.API'
$git = @((Join-Path $env:LOCALAPPDATA 'OpenCode-Ascent\git\cmd\git.exe'), 'git') | Where-Object { $_ -eq 'git' -or (Test-Path $_) } | Select-Object -First 1
$record = Join-Path $Work '.mcm-dev.json'

function Database {
  if (!(Test-Path -LiteralPath $record)) { throw 'No working copy yet. Run START-MCM-DEV.bat first.' }
  $name = (Get-Content -LiteralPath $record -Raw | ConvertFrom-Json).database
  $path = Join-Path $Work $name
  if (!(Test-Path -LiteralPath $path)) { throw "The working copy $path is missing. Run Mcm-Dev.ps1 build to rebuild it from source, or START-MCM-DEV.bat to copy MCM again." }
  Get-Item -LiteralPath $path
}
function SourceFolder($db) { Join-Path $Work ($db.Name + '.src') }
# Access.Application.Run takes its arguments by reference (COM), so Windows PowerShell passes [ref] values.
function Vcs($access, [string]$method, [string]$argument) {
  $m = [ref]$method
  if ($PSBoundParameters.ContainsKey('argument')) { $a = [ref]$argument; return $access.Run($api, $m, $a) }
  return $access.Run($api, $m)
}
# After a crash Access asks "it caused a serious error, do you still want to open it?" on the next open. In a
# scripted (hidden) Access nobody can answer, so forget that for the working copy only.
function Forget-Crash([string]$path) {
  $key = Get-Item 'HKCU:\Software\Microsoft\Office\16.0\Access\Resiliency\DisabledItems' -ErrorAction SilentlyContinue
  if (-not $key) { return }
  foreach ($name in $key.GetValueNames()) {
    $value = $key.GetValue($name)
    if ($value -is [byte[]] -and [Text.Encoding]::Unicode.GetString($value).ToLower().Contains($path.ToLower())) {
      Remove-ItemProperty -Path $key.PSPath -Name $name
    }
  }
}
function WithAccess([scriptblock]$body) {
  if (!(Test-Path -LiteralPath ($api -replace '\.API$', '.accda'))) { throw 'The VCS add-in is not installed. Run INSTALL-ACCESS-KIT.bat first.' }
  if (Get-Process MSACCESS -ErrorAction SilentlyContinue) { throw 'Microsoft Access is open. Close every Access window (save your work), then run this again.' }
  $access = New-Object -ComObject Access.Application
  try { $access.Visible = $false; & $body $access }
  finally { try { $access.CloseCurrentDatabase() } catch { }; try { $access.Quit() } catch { }; [void][Runtime.InteropServices.Marshal]::ReleaseComObject($access) }
}
function Export($db) {
  WithAccess {
    param($access)
    Forget-Crash $db.FullName
    $access.OpenCurrentDatabase($db.FullName)
    if (-not (Vcs $access 'FullExport')) { throw 'The export reported a problem; see the Export log in ' + (SourceFolder $db) + '\logs.' }
  }
}
function Linked($db) {
  $folder = Join-Path (SourceFolder $db) 'tbldefs'
  if (!(Test-Path -LiteralPath $folder)) { return @() }
  @(Get-ChildItem -LiteralPath $folder -Filter *.json | ForEach-Object {
      $text = Get-Content -LiteralPath $_.FullName -Raw
      if ($text -match '"Connect"\s*:\s*"([^"]+)"') { '{0} -> {1}' -f $_.BaseName, $Matches[1] } })
}
function Warn-Linked($db) {
  $links = Linked $db
  if ($links) {
    Write-Host 'LINKED TABLES: the working copy reads and writes these tables in another file, not in the copy.' -ForegroundColor Yellow
    Write-Host 'Do not open its forms or run its queries in a way that changes data.' -ForegroundColor Yellow
    $links | ForEach-Object { Write-Host "  $_" -ForegroundColor Yellow }
  }
}
function InRepo([string[]]$arguments) { Push-Location $Work; try { & $git @arguments } finally { Pop-Location } }
function Commit($message) {
  InRepo @('add', '-A') | Out-Null
  InRepo @('-c', 'user.name=MCM dev (HAL3000)', '-c', 'user.email=mcm-dev@hal3000.local', 'commit', '-q', '-m', $message) 2>$null | Out-Null
  InRepo @('log', '--oneline', '-1')
}

switch ($Action) {
  'setup' {
    if (-not $Source) {
      Add-Type -AssemblyName System.Windows.Forms
      $pick = New-Object System.Windows.Forms.OpenFileDialog
      $pick.Title = 'Choose the MCM Access database (it is only copied)'; $pick.Filter = 'Access database (*.accdb;*.mdb)|*.accdb;*.mdb'
      if ($pick.ShowDialog() -ne 'OK') { throw 'No database chosen.' }
      $Source = $pick.FileName
    }
    $from = Get-Item -LiteralPath $Source
    if ($from.FullName.StartsWith($Work, [StringComparison]::OrdinalIgnoreCase)) { throw "Choose the MCM database itself, not a file in $Work." }
    $lock = [IO.Path]::ChangeExtension($from.FullName, $(if ($from.Extension -eq '.mdb') { '.ldb' } else { '.laccdb' }))
    if (Test-Path -LiteralPath $lock) { Write-Host 'Someone has the MCM database open; the copy shows it as last saved.' -ForegroundColor Yellow }
    New-Item -ItemType Directory -Force $Work | Out-Null
    $old = @(Get-ChildItem -LiteralPath $Work -File | Where-Object { $_.Extension -in '.accdb', '.mdb' })
    if ($old) {
      $keep = Join-Path $Work ('previous-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
      New-Item -ItemType Directory $keep | Out-Null
      $old | ForEach-Object { Move-Item -LiteralPath $_.FullName $keep }
      Write-Host "Earlier working copies were moved to $keep."
    }
    $copy = Join-Path $Work $from.Name
    Copy-Item -LiteralPath $from.FullName $copy
    Set-ItemProperty -LiteralPath $copy -Name IsReadOnly -Value $false
    [IO.File]::WriteAllText($record, (@{ database = $from.Name; source = $from.FullName; copied = (Get-Date -Format 's') } | ConvertTo-Json), (New-Object Text.UTF8Encoding $false))
    $db = Get-Item -LiteralPath $copy
    $srcFolder = SourceFolder $db
    New-Item -ItemType Directory -Force $srcFolder | Out-Null
    $options = Join-Path $srcFolder 'vcs-options.json'
    if (!(Test-Path -LiteralPath $options)) {
      # Export format 4.1.2: the files OpenCode's ms-access-vcs skill describes. UTF-8 with BOM, as the add-in writes it.
      $json = "{`r`n  `"Info`": {`r`n    `"AddinVersion`": `"5.1.0`"`r`n  },`r`n  `"Options`": {`r`n    `"ExportFormatVersion`": `"4.1.2`"`r`n  }`r`n}`r`n"
      [IO.File]::WriteAllText($options, $json, (New-Object Text.UTF8Encoding $true))
    }
    if (!(Test-Path (Join-Path $Work '.git'))) {
      InRepo @('init', '-q')
      [IO.File]::WriteAllText((Join-Path $Work '.gitignore'), "*.accdb`r`n*.accde`r`n*.mdb`r`n*.mde`r`n*.laccdb`r`n*.ldb`r`n**/logs/`r`n**/vcs-index.idx`r`nprevious-*/`r`n.env`r`n", (New-Object Text.UTF8Encoding $false))
    }
    Write-Host "Exporting $($db.Name) as text (a few minutes for a large database)..."
    Export $db
    Write-Host ("Commit: " + (Commit "Export of $($from.FullName) on $(Get-Date -Format 'yyyy-MM-dd HH:mm')"))
    Warn-Linked $db
    Write-Host "Working copy: $copy" -ForegroundColor Green
    Write-Host "Text source:  $srcFolder (Git history in $Work)" -ForegroundColor Green
  }
  'export' {
    $db = Database
    $pending = InRepo @('status', '--porcelain', '--', ($db.Name + '.src'))
    if ($pending -and -not $Force) { throw 'The text source has uncommitted edits, and an export would overwrite them. Commit them (or discard them) first, or use -Force.' }
    Export $db
    Write-Host "Exported $($db.Name) to $(SourceFolder $db). Review the changes with git diff, then commit." -ForegroundColor Green
  }
  'build' {
    $db = Database
    $srcFolder = SourceFolder $db
    # The add-in only answers with a database open; a blank one hosts it while it rebuilds the working copy.
    $hostDb = Join-Path $env:TEMP ('mcm-build-host-' + [guid]::NewGuid().ToString('N') + '.accdb')
    Forget-Crash $db.FullName
    try {
      $json = WithAccess { param($access) $access.NewCurrentDatabase($hostDb); Vcs $access 'BuildHeadless' ($srcFolder + '\') }
    } finally { Remove-Item -LiteralPath $hostDb -ErrorAction SilentlyContinue }
    $result = $json | ConvertFrom-Json
    if ($result.success) { Write-Host "Build OK: $($db.Name) rebuilt from source ($($result.warningCount) warnings). Log: $($result.logPath)" -ForegroundColor Green }
    else { Write-Host "BUILD FAILED: $($result.error) Log: $($result.logPath)" -ForegroundColor Red; exit 1 }
  }
  'status' {
    $db = Database
    Write-Host "Working copy: $($db.FullName) ($([math]::Round($db.Length / 1MB, 1)) MB, saved $($db.LastWriteTime))"
    Write-Host "Text source:  $(SourceFolder $db)"
    InRepo @('status', '--short') | Select-Object -First 30
    Warn-Linked $db
  }
}
