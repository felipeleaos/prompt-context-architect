$raw = [Console]::In.ReadToEnd()
$e = $null
try { $e = $raw | ConvertFrom-Json } catch { exit 0 }
$trigger = 'unknown'
if ($e -and $e.trigger) { $trigger = [string]$e.trigger }
if ($e -and $e.transcript_path -and (Test-Path -LiteralPath $e.transcript_path)) {
  # A transcricao pode conter dados pessoais. Com SKILLS_DADOS definido (ex.: um cofre cifrado),
  # a copia vai para la; se o cofre estiver fechado, nada e copiado em texto aberto.
  if ($env:SKILLS_DADOS) {
    if (-not (Test-Path -LiteralPath $env:SKILLS_DADOS)) { exit 0 }
    $dest = Join-Path $env:SKILLS_DADOS 'backups'
  } else {
    $dest = Join-Path $env:USERPROFILE '.claude\backups'
  }
  $null = New-Item -ItemType Directory -Force -Path $dest
  $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
  Copy-Item -LiteralPath $e.transcript_path -Destination (Join-Path $dest ("$stamp-$trigger.jsonl"))
}
exit 0
