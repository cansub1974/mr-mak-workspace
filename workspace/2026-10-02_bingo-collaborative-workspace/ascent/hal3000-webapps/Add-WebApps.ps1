<#
Adds the web apps kit to HAL3000: the offline library store, the starter app, documentation, the web-apps skill
for OpenCode, and the apps server in Docker (separate from BCW) that colleagues open at http://<this PC>:8090/.
Run ADD-WEB-APPS.bat with Docker Desktop running. Re-running is safe: published apps are kept.
#>
param(
  [string]$Apps = 'C:\OpenCode\apps',   # site (published pages), api (published Python), src (app sources)
  [int]$Port = 8090,
  [string]$Project = 'hal-apps',        # tests: another Docker Compose project
  [switch]$NoFirewall                   # tests: leave the firewall alone
)
$ErrorActionPreference = 'Stop'
$kit = $PSScriptRoot
$dir = Join-Path $env:LOCALAPPDATA 'HAL-WebApps'
$tar = Join-Path $env:SystemRoot 'System32\tar.exe'

function Invoke-Docker {
  # Docker writes progress to stderr, which Windows PowerShell would otherwise treat as a failure.
  $ErrorActionPreference = 'Continue'
  & docker.exe @args 2>&1 | ForEach-Object { "$_" } | Out-Host
  if ($LASTEXITCODE -ne 0) { throw "docker $($args -join ' ') failed (see above)." }
}

Write-Host 'Checking the package...'
foreach ($line in Get-Content (Join-Path $kit 'SHA256SUMS.txt')) {
  $hash, $file = $line -split '\s+\*?', 2
  if ((Get-FileHash -LiteralPath (Join-Path $kit $file) -Algorithm SHA256).Hash -ne $hash) {
    throw "checksum mismatch: $file. Copy WebApps-HAL3000 again from home."
  }
}
cmd /c "docker info >nul 2>&1"
if ($LASTEXITCODE -ne 0) { throw 'Docker is not running. Start Docker Desktop, wait until it says it is running, then run this again.' }

Write-Host 'Library store, starter and documentation...'
New-Item -ItemType Directory -Force "$dir\npm-cache", "$dir\docs", "$Apps\site", "$Apps\api", "$Apps\src" | Out-Null
foreach ($t in 'npm-cache', 'docs') {
  & $tar -xf (Join-Path $kit "$t.tar") -C "$dir\$t"
  if ($LASTEXITCODE -ne 0) { throw "Could not unpack $t.tar." }
}
if (Test-Path "$dir\starter") { Remove-Item "$dir\starter" -Recurse -Force }
Copy-Item (Join-Path $kit 'starter') "$dir\starter" -Recurse
Copy-Item (Join-Path $kit 'python-packages.txt') $dir -Force
# The example app (beam-check), unless an app of that name is already published.
foreach ($a in Get-ChildItem (Join-Path $kit 'example\site') -Directory) {
  if (-not (Test-Path "$Apps\site\$($a.Name)")) { Copy-Item $a.FullName "$Apps\site\$($a.Name)" -Recurse }
}
foreach ($a in Get-ChildItem (Join-Path $kit 'example\api') -File) {
  if (-not (Test-Path "$Apps\api\$($a.Name)")) { Copy-Item $a.FullName "$Apps\api\$($a.Name)" }
}

Write-Host 'Apps server (Docker project hal-apps, separate from BCW)...'
Invoke-Docker load -i (Join-Path $kit 'images.tar')
(Get-Content (Join-Path $kit 'compose.yaml') -Raw) -replace '__PORT__', $Port `
  -replace '__SITE__', ("$Apps\site" -replace '\\', '/') -replace '__API__', ("$Apps\api" -replace '\\', '/') |
  Set-Content "$dir\compose.yaml" -Encoding ascii
Invoke-Docker compose -p $Project -f "$dir\compose.yaml" up -d
$ok = $false
for ($i = 0; $i -lt 60 -and -not $ok; $i++) {
  try { Invoke-RestMethod "http://localhost:$Port/api/_status" -TimeoutSec 3 | Out-Null; $ok = $true } catch { Start-Sleep -Seconds 2 }
}
if (-not $ok) { throw "The apps server did not answer at http://localhost:$Port/. Check: docker logs $Project-api-1" }

$rule = "HAL3000 web apps ($Port)"
if (-not $NoFirewall -and -not (Get-NetFirewallRule -DisplayName $rule -ErrorAction SilentlyContinue)) {
  Write-Host 'Windows now asks for an administrator: this lets colleagues on the work network open the apps.'
  $cmd = "New-NetFirewallRule -DisplayName '$rule' -Direction Inbound -Action Allow -Protocol TCP -LocalPort $Port -RemoteAddress LocalSubnet -Profile Any"
  $enc = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($cmd))
  try { Start-Process powershell.exe -Verb RunAs -Wait -ArgumentList "-NoProfile -EncodedCommand $enc" } catch { }
  if (-not (Get-NetFirewallRule -DisplayName $rule -ErrorAction SilentlyContinue)) {
    Write-Warning 'The firewall rule was not added, so only this PC can open the apps. Run ADD-WEB-APPS.bat again to retry.'
  }
}

Write-Host 'OpenCode skill web-apps...'
$oc = Join-Path $env:USERPROFILE '.config\opencode'
New-Item -ItemType Directory -Force "$oc\skills" | Out-Null
Copy-Item (Join-Path $kit 'skill\web-apps') "$oc\skills" -Recurse -Force
$f = "$oc\opencode.json"
if (Test-Path $f) {
  $c = Get-Content $f -Raw -Encoding UTF8 | ConvertFrom-Json
  $s = $c.permission.skill
  if ($s -is [Management.Automation.PSCustomObject] -and $s.'web-apps' -ne 'allow') {
    Copy-Item $f ($f + '.bak-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
    $s | Add-Member -NotePropertyName 'web-apps' -NotePropertyValue 'allow' -Force
    [IO.File]::WriteAllText($f, ($c | ConvertTo-Json -Depth 20))
  }
}

$ip = @(Get-NetIPConfiguration | Where-Object { $_.IPv4DefaultGateway -and $_.NetAdapter.Status -eq 'Up' } |
  ForEach-Object { $_.IPv4Address.IPAddress })[0]
if (-not $ip) {
  $ip = @(Get-NetIPAddress -AddressFamily IPv4 | Where-Object {
    $_.IPAddress -notmatch '^(127\.|169\.254\.)' -and $_.InterfaceAlias -notmatch 'vEthernet|WSL|Loopback' } |
    ForEach-Object { $_.IPAddress })[0]
}
Write-Host ''
Write-Host "Done. Colleagues open http://${ip}:$Port/ (the list of apps); on this PC http://localhost:$Port/"
Write-Host "Example app: http://${ip}:$Port/beam-check/"
Write-Host 'Restart OpenCode, then ask it to make a web app.'
