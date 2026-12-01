<#
Lean, faster OpenCode for HAL3000. Changes the existing settings in place; nothing is reinstalled.
- A new chat starts with OpenCode's own tools and 12 development skills: about 10,000 tokens
  instead of about 50,000. MCP tools and the other skills move into three agents, picked in
  OpenCode's agent picker: browser (Playwright), cad (Blender, FreeCAD), images (ComfyUI).
- Fewer approvals: file edits, commands and reading outside the work folder run without asking.
  Still blocked: BCW's live installation and data, .git folders, recursive deletes, force-push,
  hard resets, stopping or removing Docker containers, shutdown, user and service changes.
- Inkling's context in OpenCode is 131072 tokens (half the Ascent's shared pool); old tool output
  is trimmed from long chats; web fetches are off (no internet at work).
- /rampup starts BCW development with a few commands and three short documents.
Close OpenCode first. Re-running is safe; the previous settings are kept as opencode.json.bak-<date>.
The installer (Install-OpenCode.ps1) runs this too, so a new install gets the same settings.
#>
param([string]$ConfigDir = (Join-Path $env:USERPROFILE '.config\opencode'), [switch]$Quiet)
$ErrorActionPreference = 'Stop'
$file = Join-Path $ConfigDir 'opencode.json'
if (!(Test-Path $file)) { throw "OpenCode settings not found at $file. Install OpenCode first (INSTALL-OPENCODE.bat)." }
if (!$Quiet -and (Get-Process OpenCode, opencode -ErrorAction SilentlyContinue)) { throw 'OpenCode is open. Close every OpenCode window, then run this again.' }
$c = Get-Content $file -Raw -Encoding UTF8 | ConvertFrom-Json
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
if (!$Quiet) { Copy-Item $file "$file.bak-$stamp" }
function Set-Prop($object, $name, $value) { $object | Add-Member -NotePropertyName $name -NotePropertyValue $value -Force }

# Skills a BCW development chat starts with; the agents below see every skill. The last two come with the Access kit.
$devSkills = 'tdd', 'diagnosing-bugs', 'systematic-debugging', 'code-review', 'codebase-design', 'domain-modeling',
  'verification-before-completion', 'writing-plans', 'executing-plans', 'resolving-merge-conflicts', 'bcw-plow', 'plan',
  'ms-access-vcs', 'mcm-access'
$skill = [ordered]@{ '*' = 'deny' }; foreach ($s in $devSkills) { $skill[$s] = 'allow' }

# ComfyUI tools that would install, update, download or start a ComfyUI on HAL3000, or use paid cloud models.
$comfyOff = [ordered]@{}
foreach ($t in 'launch_comfyui', 'stop_comfyui', 'restart_comfyui', 'update_comfyui', 'switch_comfyui_version', 'install_node',
  'download_model', 'download', 'auth_login', 'partner_generate', 'emit_partner_workflow') { $comfyOff["comfy_$t"] = $false }

Set-Prop $c 'tools' ([ordered]@{ 'playwright_*' = $false; 'blender_*' = $false; 'freecad_*' = $false; 'comfy_*' = $false
  'list_mcp_resource*' = $false; 'read_mcp_resource' = $false })
$all = @{ skill = @{ '*' = 'allow' } }
$images = [ordered]@{ 'comfy_*' = $true }; foreach ($k in $comfyOff.Keys) { $images[$k] = $false }  # after comfy_*: the last matching rule wins
Set-Prop $c 'agent' ([ordered]@{
  browser = [ordered]@{ mode = 'primary'; description = 'Build, plus the Playwright browser and every skill'; tools = @{ 'playwright_*' = $true }; permission = $all }
  cad     = [ordered]@{ mode = 'primary'; description = 'Build, plus Blender, FreeCAD and every skill'; tools = [ordered]@{ 'blender_*' = $true; 'freecad_*' = $true }; permission = $all }
  images  = [ordered]@{ mode = 'primary'; description = 'Build, plus ComfyUI on the Ascent and every skill'; tools = $images; permission = $all }
})

$bash = [ordered]@{ '*' = 'allow' }
foreach ($p in 'rm -r*', 'rm -fr*', 'rm -rf*', 'rmdir *', 'rd /s*', 'del /s*', '*Remove-Item*-Recurse*', 'format *',
  'docker rm*', 'docker stop*', 'docker kill*', 'docker restart*', 'docker volume*', 'docker system*',
  'docker compose down*', 'docker compose stop*', 'docker compose rm*', 'docker compose up*',
  'git push*--force*', 'git push -f*', 'git push*--delete*', 'git reset --hard*', 'git clean*', 'git checkout -- *',
  'shutdown*', '*Restart-Computer*', '*Stop-Computer*', '*Stop-Service*', 'sc stop*', 'sc delete*', 'net user*', 'reg delete*', '*Set-ExecutionPolicy*') { $bash[$p] = 'deny' }
Set-Prop $c 'permission' ([ordered]@{
  read = [ordered]@{ '*' = 'allow'; '*.env' = 'ask'; '*.env.*' = 'ask'; '*.env.example' = 'allow' }
  edit = [ordered]@{ '*' = 'allow'; '*Documents?BCW*' = 'deny'; '*\.git\*' = 'deny'; '*/.git/*' = 'deny' }
  bash = $bash
  external_directory = 'allow'
  webfetch = 'deny'
  websearch = 'deny'
  doom_loop = 'ask'
  skill = $skill
})
Set-Prop $c 'compaction' ([ordered]@{ auto = $true; prune = $true })
Set-Prop $c 'command' ([ordered]@{ rampup = [ordered]@{
  description = 'Start BCW development quickly, reading as little as possible'
  template = @'
Get ready to work on BCW, reading as little as possible. AGENTS.md is already loaded: do not read it again.
1. In C:/OpenCode/bcw run: git status --short, git branch --show-current, git log --oneline -10.
2. Read CONTEXT.md, GLOSSARY.md and docs/WORK-SYNC.md. Open no other documents or source files yet; later, use grep and glob to find only the code a task needs.
3. Reply in at most 12 lines: the branch, the latest commits, anything uncommitted, then ask what to work on.
$ARGUMENTS
'@ } })

# Inkling compacts at half the Ascent's 262144-token pool, leaving room for BCW's Assistant.
$inkling = $c.provider.ascent.models.'inkling-2-mini'
if ($inkling -and $inkling.limit) { $inkling.limit.context = 131072 }

[IO.File]::WriteAllText($file, ($c | ConvertTo-Json -Depth 20), (New-Object Text.UTF8Encoding $false))
$agents = Join-Path $PSScriptRoot 'AGENTS.md'
if (Test-Path $agents) {
  $target = Join-Path $ConfigDir 'AGENTS.md'
  if (!$Quiet -and (Test-Path $target)) { Copy-Item $target "$target.bak-$stamp" }
  Copy-Item $agents $target -Force
}
if (!$Quiet) {
  Write-Host 'OpenCode is now lean and asks less. Previous settings: ' -NoNewline; Write-Host "$file.bak-$stamp" -ForegroundColor Cyan
  Write-Host 'Open OpenCode, start a new chat in C:\OpenCode\bcw and type /rampup.' -ForegroundColor Green
}
