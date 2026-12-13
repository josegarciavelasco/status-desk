# Status Desk - repository instructions

## Sources of truth (do not duplicate information)
- Requirements and acceptance criteria -> the linked issue. Link to it; never restate it.
- Plan, decisions and progress -> the pull request description (`.github/pull_request_template.md`).
- Validation rules -> this file. Run `npm test` before opening a pull request.
- Results -> workflow runs and artifacts. Link them under "Evidence".

## Boundaries
- Work only inside the allowed paths of the issue ("Scope").
- Do not edit `.github/workflows/`, `.github/agents/`, `.github/hooks/` or `infra/` unless the issue says risk: high and plan-first.
- Never push to `main`. Never write secrets, tokens or credentials into any file.

## Conventions
- PR title: `[agent: <role>] <summary>` where role is dependency, refactor or security.
- Label the PR `agent: <role>`.
- Every PR description follows the PR template, including a Plan and a Rollback.

## Escalation
- If the same required check fails twice, stop. Comment what failed, what you tried, the evidence and the next step you propose.
