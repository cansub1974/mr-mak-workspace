<#
Gives Flash-Next its full 262144-token context in both places that limit it: the Ascent's chat service
([flash-next] in ~/llm/chat.ini, then llama-chat restarts) and this PC's OpenCode (ascent/flash-next).
Run FLASH-NEXT-FULL-CONTEXT.bat with OpenCode closed and BCW chat idle. Re-running is safe.
#>
param(
  [string]$Ascent = '',            # default: the host in OpenCode's ascent provider address
  [int]$Context = 262144,
  [string]$Ssh = ''                # tests: another ssh program
)
$ErrorActionPreference = 'Stop'
$cfg = Join-Path $env:USERPROFILE '.config\opencode\opencode.json'
if (-not (Test-Path $cfg)) { throw "OpenCode settings not found ($cfg). Install OpenCode first." }
$c = Get-Content $cfg -Raw -Encoding UTF8 | ConvertFrom-Json
$fn = $c.provider.ascent.models.'flash-next'
if (-not $fn) { throw 'This OpenCode has no ascent/flash-next model. Run INSTALL-OPENCODE.bat first.' }
if (-not $Ascent) { $Ascent = ([Uri]$c.provider.ascent.options.baseURL).Host }
if (-not $Ssh) {
  $Ssh = Join-Path $env:LOCALAPPDATA 'OpenCode-Ascent\git\usr\bin\ssh.exe'
  if (-not (Test-Path $Ssh)) { $Ssh = 'ssh' }
}

# Runs on the Ascent. A conversation gets the whole context: a [flash-next] with more than one slot (np) also
# gets kv-unified = true, so the slots share one pool instead of splitting it.
$remote = @'
set -e
f=~/llm/chat.ini; C=__CTX__
sec() { awk '/^\[/{s=($0=="[flash-next]")} s' "$f"; }
sec | grep -q . || { echo "No [flash-next] section in $f; nothing changed."; exit 1; }
echo "Before:"; sec
cp "$f" "$f.bak-$(date +%Y%m%d-%H%M%S)"
sed -i -E "/^\[flash-next\]/,/^\[/ s/^((c|ctx-size|ctx_size)[[:space:]]*=[[:space:]]*)[0-9]+/\1$C/" "$f"
sec | grep -Eq "^(c|ctx-size|ctx_size)[[:space:]]*=[[:space:]]*$C[[:space:]]*$" || sed -i "/^\[flash-next\]/a c = $C" "$f"
np=$(sec | sed -nE 's/^(np|parallel)[[:space:]]*=[[:space:]]*([0-9]+).*/\2/p' | head -n 1)
if [ "${np:-1}" -gt 1 ]; then
  sed -i -E "/^\[flash-next\]/,/^\[/ s/^kv-unified[[:space:]]*=.*/kv-unified = true/" "$f"
  sec | grep -Eq '^kv-unified[[:space:]]*=[[:space:]]*true' || sed -i "/^\[flash-next\]/a kv-unified = true" "$f"
fi
echo "After:"; sec
echo "Restarting the chat service (BCW chat is back in about a minute)..."
sudo systemctl restart llama-chat.service
for i in $(seq 1 90); do curl -sf 127.0.0.1:8080/models >/dev/null && break; sleep 2; done
curl -sf 127.0.0.1:8080/models >/dev/null || { echo "The chat service did not answer within 3 minutes. Check: journalctl -u llama-chat -n 50"; exit 1; }
echo "Chat service is back."
d=$(find ~/ascent-config -name chat.ini -not -path '*/.git/*' 2>/dev/null | head -n 1)
if [ -n "$d" ]; then
  cp "$f" "$d"
  (cd ~/ascent-config && git add "$d" && git commit -qm "Flash-Next context $C" >/dev/null 2>&1) || true
  if (cd ~/ascent-config && GIT_TERMINAL_PROMPT=0 git push -q >/dev/null 2>&1); then echo "Recorded in ascent-config."
  else echo "Recorded in ascent-config; to push later: cd ~/ascent-config && git push"; fi
fi
'@
$remote = ($remote -replace '__CTX__', $Context) -replace "`r`n", "`n"
$b64 = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($remote))

Write-Host "Flash-Next gets $Context tokens on the Ascent ($Ascent), then its chat service restarts:"
Write-Host 'BCW chat stops for about a minute. Type the bmt01 password when asked (for SSH, then for sudo).'
Read-Host 'Press Enter to continue, or close this window to stop' | Out-Null
& $Ssh -t -o StrictHostKeyChecking=accept-new "bmt01@$Ascent" "echo $b64 | base64 -d | bash"
if ($LASTEXITCODE -ne 0) { throw 'The Ascent was not changed completely (see above). OpenCode was left as it was.' }

if ($fn.limit.context -ne $Context) {
  Copy-Item $cfg ($cfg + '.bak-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
  $fn.limit.context = $Context
  [IO.File]::WriteAllText($cfg, ($c | ConvertTo-Json -Depth 20))
}
Write-Host "Done. OpenCode now gives Flash-Next $Context tokens. Start OpenCode and pick Flash-Next as usual."
Write-Host "BCW: in its model server settings type $Context as the context for Flash-Next and Save (blank gives 131072)."
Write-Host 'Every BCW user then gets the full context; BCW answers one at a time.'
