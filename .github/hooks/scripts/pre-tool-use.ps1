$inputJson = [Console]::In.ReadToEnd()

function Deny($reason) {
  @{ permissionDecision = 'deny'; permissionDecisionReason = $reason } | ConvertTo-Json -Compress
  exit 0
}

if ($inputJson -match '(^|[^A-Za-z0-9_])sudo([^A-Za-z0-9_]|$)') { Deny 'sudo is blocked by repository policy' }
if ($inputJson -match 'rm +-rf +/') { Deny 'recursive delete from / is blocked by repository policy' }
if ($inputJson -match 'curl[^|]*\|\s*(ba)?sh') { Deny 'piping curl into a shell is blocked by repository policy' }
exit 0
