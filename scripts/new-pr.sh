#!/usr/bin/env bash
# usage: scripts/new-pr.sh "<title>" <issue> "<goal>" "<scope>" "<rollback>" [label]
# Set KEYWORD=Closes to auto-close the issue on merge (default: Refs).
set -euo pipefail
title="$1"; issue="$2"; goal="$3"; scope="$4"; rollback="$5"; label="${6:-}"
body_file="$(mktemp)"
cat > "$body_file" <<EOF
## Objective
${KEYWORD:-Refs} #${issue}. ${goal}

## Plan (required)
- **Goal:** ${goal}
- **Scope (paths/files):** ${scope}
- **Steps:**
  1. Implement the change on this branch
  2. Run the required checks
- **Success criteria (verifiable):**
  - [ ] Required checks pass
  - [ ] Criteria from the linked issue are met
- **Risk level:** see issue #${issue}

## Evidence
- CI run: see the Checks tab and the evidence comment
- Security signals: n/a
- Artifact: test-results

## Decisions and handoffs
- Decision: none yet
- Rationale: n/a
- Next owner (if escalation is needed): REVIEWER

## Risks and rollback
- Risks: see issue #${issue}
- Rollback: ${rollback}

## Contributor checklist (ISEOPF)
- [ ] Intent  - [ ] Scope  - [ ] Evidence  - [ ] Ownership  - [ ] Policy  - [ ] Fallback
EOF
args=(--title "$title" --body-file "$body_file")
[ -n "$label" ] && args+=(--label "$label")
gh pr create "${args[@]}"
