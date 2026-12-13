#!/usr/bin/env bash
# preToolUse hook: deny dangerous shell commands BEFORE they run.
# Enforcement: it does not depend on the model following instructions.
input="$(cat)"

deny() {
  printf '{"permissionDecision":"deny","permissionDecisionReason":"%s"}\n' "$1"
  exit 0
}

printf '%s' "$input" | grep -Eq '(^|[^[:alnum:]_])sudo([^[:alnum:]_]|$)' && deny "sudo is blocked by repository policy"
printf '%s' "$input" | grep -Eq 'rm +-rf +/' && deny "recursive delete from / is blocked by repository policy"
printf '%s' "$input" | grep -Eq 'curl[^|]*\|[[:space:]]*(ba)?sh' && deny "piping curl into a shell is blocked by repository policy"
exit 0
