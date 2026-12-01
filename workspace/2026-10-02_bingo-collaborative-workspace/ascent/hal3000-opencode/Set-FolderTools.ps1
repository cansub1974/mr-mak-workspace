<#
Choose which MCP tools and skills OpenCode uses in one project folder (CHOOSE-OPENCODE-TOOLS.bat).
- Shows every MCP tool group and skill with its normal setting (from %USERPROFILE%\.config\opencode\opencode.json).
- Save writes only the differences to opencode.json in that folder; OpenCode adds that file to the normal settings
  when it works in the folder. "Back to normal" removes the folder's choices. The normal settings are never changed.
- A tool group turned on here keeps the blocks the normal settings give it in its agent (e.g. ComfyUI's install,
  download and paid-model tools stay off).
- In a Git folder, opencode.json is added to .git\info\exclude, so it is never committed by accident.
Restart OpenCode in that folder afterwards.
#>
param([string]$Folder)
$ErrorActionPreference = 'Stop'
$cfg = Join-Path $env:USERPROFILE '.config\opencode'
$globalFile = Join-Path $cfg 'opencode.json'
$labels = @{ playwright = 'Playwright (browser)'; blender = 'Blender'; freecad = 'FreeCAD'; comfy = 'ComfyUI (images on the Ascent)' }

function Read-Json([string]$path) { if (Test-Path -LiteralPath $path) { Get-Content -LiteralPath $path -Raw -Encoding UTF8 | ConvertFrom-Json } }
function Props($object) { if ($object -is [Management.Automation.PSCustomObject]) { @($object.PSObject.Properties) } else { @() } }
function Value($object, [string]$name) { $p = Props $object | Where-Object Name -eq $name | Select-Object -First 1; if ($p) { , $p.Value } }

# Skill permission rules: an exact name wins over '*'; anything but 'deny' means the skill is available.
function SkillOn($rules, [string]$name) {
  if ($rules -is [string]) { return $rules -ne 'deny' }
  $v = Value $rules $name; if ($null -eq $v) { $v = Value $rules '*' }
  return ($null -eq $v) -or ([string]$v -ne 'deny')
}

function Read-Skills([string[]]$dirs) {
  $seen = @{}
  foreach ($dir in $dirs) {
    if (!(Test-Path -LiteralPath $dir)) { continue }
    foreach ($d in Get-ChildItem -LiteralPath $dir -Directory) {
      $md = Join-Path $d.FullName 'SKILL.md'
      if (!(Test-Path -LiteralPath $md)) { continue }
      $text = Get-Content -LiteralPath $md -Raw -Encoding UTF8
      $front = if ($text -match '(?s)^\uFEFF?---\s*\r?\n(.*?)\r?\n---') { $Matches[1] } else { '' }
      $name = if ($front -match '(?m)^name:\s*(.+?)\s*$') { $Matches[1].Trim('"', "'") } else { $d.Name }
      $desc = if ($front -match '(?ms)^description:\s*(.*?)(?=^\S|\z)') { ($Matches[1] -replace '^[>|][-+]?', '' -replace '\s+', ' ').Trim().Trim('"', "'") } else { '' }
      if (-not $seen.ContainsKey($name)) { $seen[$name] = [pscustomobject]@{ Name = $name; Description = $desc } }
    }
  }
  $seen.Values | Sort-Object Name
}

function Get-State([string]$Folder) {
  $global = Read-Json $globalFile
  $local = Read-Json (Join-Path $Folder 'opencode.json'); if (-not $local) { $local = [pscustomobject]@{} }
  $tools = foreach ($p in Props $global.tools) {
    if (-not $p.Name.EndsWith('_*')) { continue }
    $prefix = $p.Name.TrimEnd('*'); $key = $prefix.TrimEnd('_')
    $blocked = @(foreach ($a in Props $global.agent) { foreach ($t in Props $a.Value.tools) {
          if ($t.Name -ne $p.Name -and $t.Name.StartsWith($prefix) -and $t.Value -eq $false) { $t.Name } } }) | Select-Object -Unique
    $normal = $p.Value -ne $false
    $mine = Value $local.tools $p.Name
    [pscustomobject]@{ Key = $p.Name; Label = $(if ($labels[$key]) { $labels[$key] } else { $key }); Normal = $normal
      Now = $(if ($null -ne $mine) { $mine -ne $false } else { $normal }); Blocked = @($blocked) }
  }
  $userSkills = Join-Path $env:USERPROFILE '.claude\skills'
  $skills = foreach ($s in Read-Skills @((Join-Path $cfg 'skills'), $userSkills, (Join-Path $Folder '.opencode\skills'), (Join-Path $Folder '.claude\skills'))) {
    $normal = SkillOn $global.permission.skill $s.Name
    $mine = Value $local.permission.skill $s.Name
    [pscustomobject]@{ Name = $s.Name; Description = $s.Description; Normal = $normal
      Now = $(if ($null -ne $mine) { [string]$mine -ne 'deny' } else { $normal }) }
  }
  [pscustomobject]@{ Local = $local; Tools = @($tools); Skills = @($skills) }
}

# Writes only what differs from the normal settings; returns the file, or $null when the folder is back to normal.
function Save-State([string]$Folder, $state, [string[]]$toolsOn, [string[]]$skillsOn) {
  $file = Join-Path $Folder 'opencode.json'
  $local = $state.Local
  $tools = [ordered]@{}; foreach ($p in Props $local.tools) { $tools[$p.Name] = $p.Value }
  foreach ($t in $state.Tools) {
    $tools.Remove($t.Key); foreach ($b in $t.Blocked) { $tools.Remove($b) }
    $on = $toolsOn -contains $t.Key
    if ($on -ne $t.Normal) { $tools[$t.Key] = $on; if ($on) { foreach ($b in $t.Blocked) { $tools[$b] = $false } } }
  }
  $skill = [ordered]@{}; foreach ($p in Props $local.permission.skill) { $skill[$p.Name] = $p.Value }
  foreach ($s in $state.Skills) {
    $skill.Remove($s.Name); $on = $skillsOn -contains $s.Name
    if ($on -ne $s.Normal) { $skill[$s.Name] = $(if ($on) { 'allow' } else { 'deny' }) }
  }
  $permission = [ordered]@{}; foreach ($p in Props $local.permission) { if ($p.Name -ne 'skill') { $permission[$p.Name] = $p.Value } }
  if ($skill.Count) { $permission['skill'] = $skill }
  $out = [ordered]@{}; foreach ($p in Props $local) { if ($p.Name -notin 'tools', 'permission') { $out[$p.Name] = $p.Value } }
  if ($tools.Count) { $out['tools'] = $tools }
  if ($permission.Count) { $out['permission'] = $permission }

  if (Test-Path -LiteralPath $file) { Copy-Item -LiteralPath $file "$file.bak" -Force }
  if (Test-Path -LiteralPath (Join-Path $Folder '.git') -PathType Container) {
    $exclude = Join-Path $Folder '.git\info\exclude'
    New-Item -ItemType Directory -Force (Split-Path $exclude) | Out-Null
    $have = @(if (Test-Path -LiteralPath $exclude) { Get-Content -LiteralPath $exclude })
    $add = @('opencode.json', 'opencode.json.bak') | Where-Object { $_ -notin $have }
    if ($add) { Add-Content -LiteralPath $exclude -Value $add -Encoding ASCII }
  }
  if ($out.Count -eq 0) { Remove-Item -LiteralPath $file -ErrorAction SilentlyContinue; return $null }
  [IO.File]::WriteAllText($file, ($out | ConvertTo-Json -Depth 20), (New-Object Text.UTF8Encoding $false))
  return $file
}

if ($MyInvocation.InvocationName -eq '.') { return }   # dot-sourced by tests: functions only

Add-Type -AssemblyName System.Windows.Forms, System.Drawing
[Windows.Forms.Application]::EnableVisualStyles()
# Minimise the black console window the .bat opens; errors are shown in message boxes.
Add-Type -Namespace FolderTools -Name Console -MemberDefinition '[DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow(); [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int n);'
[void][FolderTools.Console]::ShowWindow([FolderTools.Console]::GetConsoleWindow(), 6)
function Say([string]$text, [string]$icon = 'Information') { [void][Windows.Forms.MessageBox]::Show($text, 'OpenCode folder tools', 'OK', $icon) }
trap { Say $_.Exception.Message 'Error'; exit 1 }
try {
  if (!(Test-Path -LiteralPath $globalFile)) { throw 'OpenCode is not set up for this Windows user (no settings in %USERPROFILE%\.config\opencode). Install OpenCode first.' }
  if (-not $Folder) {
    $pick = New-Object Windows.Forms.FolderBrowserDialog
    $pick.Description = 'Choose the project folder to set OpenCode tools and skills for'
    if (Test-Path 'C:\OpenCode') { $pick.SelectedPath = 'C:\OpenCode' }
    if ($pick.ShowDialog() -ne 'OK') { exit }
    $Folder = $pick.SelectedPath
  }
  $Folder = (Resolve-Path -LiteralPath $Folder).Path.TrimEnd('\')
  if ($Folder -eq $cfg -or $Folder -eq $env:USERPROFILE -or $Folder.Length -le 2) {
    throw "Choose a project folder, not $Folder (settings there would apply far beyond one project)."
  }
  $state = Get-State $Folder
} catch { Say $_.Exception.Message 'Error'; exit 1 }

function New-List([string[]]$columns, [int[]]$widths) {
  $l = New-Object Windows.Forms.ListView
  $l.View = 'Details'; $l.CheckBoxes = $true; $l.FullRowSelect = $true; $l.Dock = 'Fill'; $l.ShowItemToolTips = $true
  $l.HeaderStyle = 'Nonclickable'
  for ($i = 0; $i -lt $columns.Count; $i++) { [void]$l.Columns.Add($columns[$i], $widths[$i]) }
  $l
}
function OnOff([bool]$on) { if ($on) { 'on' } else { 'off' } }
function New-Box([string]$text, $list) { $b = New-Object Windows.Forms.GroupBox; $b.Text = $text; $b.Padding = New-Object Windows.Forms.Padding(8); $b.Controls.Add($list); $b }

$form = New-Object Windows.Forms.Form
$form.Text = "OpenCode tools and skills for $Folder"
$form.Font = New-Object Drawing.Font('Segoe UI', 9)
$form.Size = New-Object Drawing.Size(900, 700); $form.MinimumSize = New-Object Drawing.Size(640, 480); $form.StartPosition = 'CenterScreen'

$toolList = New-List @('Tool', 'Normally') @(320, 90)
foreach ($t in $state.Tools) {
  $item = New-Object Windows.Forms.ListViewItem($t.Label); [void]$item.SubItems.Add((OnOff $t.Normal)); $item.Tag = $t.Key; $item.Checked = $t.Now
  [void]$toolList.Items.Add($item)
}
$skillList = New-List @('Skill', 'Normally', 'What it does') @(230, 80, 520)
foreach ($s in $state.Skills) {
  $item = New-Object Windows.Forms.ListViewItem($s.Name); [void]$item.SubItems.Add((OnOff $s.Normal)); [void]$item.SubItems.Add($s.Description)
  $item.Tag = $s.Name; $item.ToolTipText = $s.Description; $item.Checked = $s.Now
  [void]$skillList.Items.Add($item)
}
$skillList.Add_Resize({ $skillList.Columns[2].Width = [Math]::Max(200, $skillList.ClientSize.Width - 314) })

$skillBox = New-Box 'Skills: ticked ones can be used here (OpenCode reads one only when a chat needs it)' $skillList
$skillBox.Dock = 'Fill'
$toolBox = New-Box 'MCP tools: ticked ones are available in every chat in this folder' $toolList
$toolBox.Dock = 'Top'; $toolBox.Height = 30 + 26 * [Math]::Max(3, $state.Tools.Count) + 20
$intro = New-Object Windows.Forms.Label
$intro.Text = "Tick what OpenCode should use in $Folder. Saved in that folder's opencode.json; your normal settings stay as they are. Restart OpenCode in that folder afterwards."
$intro.Dock = 'Top'; $intro.Height = 48; $intro.Padding = New-Object Windows.Forms.Padding(8, 8, 8, 0)

$buttons = New-Object Windows.Forms.FlowLayoutPanel
$buttons.Dock = 'Bottom'; $buttons.FlowDirection = 'RightToLeft'; $buttons.Height = 46; $buttons.Padding = New-Object Windows.Forms.Padding(6)
function New-Button([string]$text) { $b = New-Object Windows.Forms.Button; $b.Text = $text; $b.AutoSize = $true; $b.Padding = New-Object Windows.Forms.Padding(8, 2, 8, 2); $buttons.Controls.Add($b); $b }
$save = New-Button 'Save'
$cancel = New-Button 'Cancel'; $cancel.DialogResult = 'Cancel'; $form.CancelButton = $cancel
$normal = New-Button 'Back to normal'
$normal.Add_Click({
    foreach ($i in $toolList.Items) { $i.Checked = ($state.Tools | Where-Object Key -eq $i.Tag).Normal }
    foreach ($i in $skillList.Items) { $i.Checked = ($state.Skills | Where-Object Name -eq $i.Tag).Normal }
  })
$save.Add_Click({
    try {
      $toolsOn = @($toolList.CheckedItems | ForEach-Object { [string]$_.Tag })
      $skillsOn = @($skillList.CheckedItems | ForEach-Object { [string]$_.Tag })
      $written = Save-State $Folder $state $toolsOn $skillsOn
      if ($written) { Say "Saved $written.`r`n`r`nRestart OpenCode in this folder to use it." }
      else { Say "$Folder uses your normal OpenCode settings again.`r`n`r`nRestart OpenCode in this folder to use it." }
      $form.Close()
    } catch { Say $_.Exception.Message 'Error' }
  })

# Docking runs from the last control added: buttons (bottom), intro (top), tools (under it), skills fill the rest.
$form.Controls.Add($skillBox); $form.Controls.Add($toolBox); $form.Controls.Add($intro); $form.Controls.Add($buttons)
$form.Add_Shown({ $skillList.Columns[2].Width = [Math]::Max(200, $skillList.ClientSize.Width - 314); $form.Activate() })
[void]$form.ShowDialog()
