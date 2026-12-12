# Governance map

## System of record (what happened)

| Artifact | Records | Where I see it (menu path) |
| --- | --- | --- |
| Repos, branches, commits | code history | In Code |
| Issues and discussions | intent | In Issues |
| Pull requests and reviews | decisions | In Pull Requests |
| CI/CD pipelines | evidence | In Actions |
| Workflow runs and artifacts | evidence | In Actions |


## Control plane (what is allowed to happen)

| Control | Enforces | Configured today? (yes/no) | Where I configure it |
| --- | --- | --- | --- |
| Pull requests | propose before merging | no | |
| Required reviews | mandatory approval | no | |
| Required status checks | mandatory CI evidence | no | |
| CODEOWNERS | review routing by path | no | |
| Rulesets / branch protection | branch policy | no | |
| Environments | deploy approval, secret scoping | no | |
| Workflow token permissions | what Actions can do (least privilege) | no | |

## Contributor model rubric (ISEOPF)

Judge a PR by these criteria, never by who or what wrote it.

- **Intent**: does it link to an issue and say what problem it solves?
- **Scope**: do the changed files stay inside the declared scope?
- **Evidence**: are there runs, checks and artifacts that prove it, tied to a commit?
- **Ownership**: did the right owners review the paths that need it?
- **Policy**: does it satisfy rulesets, required checks and the risk level?
- **Fallback**: is there a rollback or escalation plan?

Two errors to avoid: *excessive suspicion* (rejecting because "an AI wrote it") and *excessive trust* (accepting because "automation generated it").
