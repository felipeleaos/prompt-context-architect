$raw = [Console]::In.ReadToEnd()
$e = $null
try { $e = $raw | ConvertFrom-Json } catch { exit 0 }
if ($e -and $e.prompt -and ($e.prompt -match '^\s*>>')) {
  $msg = 'A mensagem do usuario comeca com o prefixo >>, que indica um rascunho de prompt. A skill aprimorar-prompt se aplica: o prompt melhorado deve ser devolvido e a execucao depende da confirmacao do usuario.'
  @{ hookSpecificOutput = @{ hookEventName = 'UserPromptSubmit'; additionalContext = $msg } } | ConvertTo-Json -Depth 4 -Compress
}
exit 0
