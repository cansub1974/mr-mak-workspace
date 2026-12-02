# Fills {{markers}} in a .docx template from JSON with officecli merge. Word often stores one marker in pieces
# (spell check, separate editing sessions, part-formatted text), which merge cannot see, so the markers are
# first rejoined in a temporary copy. The template itself is never changed.
param([Parameter(Mandatory)][string]$Template, [Parameter(Mandatory)][string]$Data, [Parameter(Mandatory)][string]$Output)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
$tmp = Join-Path ([IO.Path]::GetTempPath()) ('fill-docx-' + [guid]::NewGuid() + [IO.Path]::GetExtension($Template))
Copy-Item -LiteralPath $Template $tmp
$xmlNs = 'http://www.w3.org/XML/1998/namespace'
$zip = [IO.Compression.ZipFile]::Open($tmp, 'Update')
try {
  foreach ($e in @($zip.Entries | Where-Object { $_.FullName -match '^word/(document|header\d*|footer\d*|footnotes|endnotes)\.xml$' })) {
    $reader = New-Object IO.StreamReader($e.Open()); $xml = New-Object Xml.XmlDocument; $xml.PreserveWhitespace = $true
    $xml.LoadXml($reader.ReadToEnd()); $reader.Close()
    $ns = New-Object Xml.XmlNamespaceManager($xml.NameTable); $ns.AddNamespace('w', 'http://schemas.openxmlformats.org/wordprocessingml/2006/main')
    $changed = $false
    foreach ($p in $xml.SelectNodes('//w:p', $ns)) {
      # Text pieces of this paragraph only (not of a paragraph nested in a text box).
      $ts = @($p.SelectNodes('.//w:t', $ns) | Where-Object { $_.SelectSingleNode('ancestor::w:p[1]', $ns) -eq $p })
      if ($ts.Count -lt 2) { continue }
      do {
        $fixed = $false
        $text = -join ($ts | ForEach-Object { $_.InnerText })
        foreach ($m in [regex]::Matches($text, '\{\{[^{}]*\}\}')) {
          $pos = 0; $i = 0
          while ($pos + $ts[$i].InnerText.Length -le $m.Index) { $pos += $ts[$i].InnerText.Length; $i++ }
          $need = $m.Index + $m.Length - ($pos + $ts[$i].InnerText.Length)
          if ($need -le 0) { continue }
          # Move the rest of the marker into the piece where it starts (the marker takes that piece's formatting).
          # Every changed piece keeps its edge spaces (Word drops them without xml:space="preserve").
          $extra = ''; $j = $i + 1
          while ($need -gt 0) {
            $t = $ts[$j].InnerText; $take = [Math]::Min($need, $t.Length)
            $extra += $t.Substring(0, $take); $ts[$j].InnerText = $t.Substring($take); $need -= $take
            $a = $xml.CreateAttribute('xml:space', $xmlNs); $a.Value = 'preserve'; [void]$ts[$j].SetAttributeNode($a); $j++
          }
          $ts[$i].InnerText += $extra
          $a = $xml.CreateAttribute('xml:space', $xmlNs); $a.Value = 'preserve'; [void]$ts[$i].SetAttributeNode($a)
          $changed = $fixed = $true; break
        }
      } while ($fixed)
    }
    if ($changed) {
      $s = $e.Open(); $s.SetLength(0)
      $writer = New-Object IO.StreamWriter($s, (New-Object Text.UTF8Encoding $false)); $writer.Write($xml.OuterXml); $writer.Close()
    }
  }
} finally { $zip.Dispose() }
# An earlier officecli command may still hold the output open in its background process.
if (Test-Path -LiteralPath $Output) { & officecli close $Output *> $null }
& officecli merge $tmp $Output --data $Data --force
$code = $LASTEXITCODE
Remove-Item -LiteralPath $tmp -Force -ErrorAction SilentlyContinue
exit $code
