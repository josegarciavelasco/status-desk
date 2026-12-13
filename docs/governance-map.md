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
| Pull requests | propose before merging | yes | Se usan por flujo de trabajo. Se hacen obligatorios con un ruleset o branch protection ("Require a pull request before merging"). |
| Required reviews | mandatory approval | yes | 	Repo → Settings → Rules → Rulesets (o Branches → Branch protection rule) → "Require approvals" |
| Required status checks | mandatory CI evidence | yes | 	Repo → Settings → Rules → Rulesets (o Branch protection) → "Require status checks to pass" y se elige el job del workflow |
| CODEOWNERS | review routing by path | yes | 	Archivo .github/CODEOWNERS (también vale CODEOWNERS en la raíz o en docs/). Se complementa con "Require review from Code Owners" en el ruleset. |
| Rulesets / branch protection | branch policy | yes | Repo → Settings → Rules → Rulesets, o Settings → Branches. También a nivel de organización: Org → Settings → Rules. |
| Environments | deploy approval, secret scoping | yes | Repo → Settings → Environments, para los required reviewers, wait timers y secrets del entorno. En el workflow se referencian con environment: en el job. |
| Workflow token permissions | what Actions can do (least privilege) | yes | Repo/Org → Settings → Actions → General → "Workflow permissions". Se afinan en el YAML con permissions: a nivel de workflow o job. |

## Contributor model rubric (ISEOPF)

Judge a PR by these criteria, never by who or what wrote it.

- **Intent**: does it link to an issue and say what problem it solves?
- **Scope**: do the changed files stay inside the declared scope?
- **Evidence**: are there runs, checks and artifacts that prove it, tied to a commit?
- **Ownership**: did the right owners review the paths that need it?
- **Policy**: does it satisfy rulesets, required checks and the risk level?
- **Fallback**: is there a rollback or escalation plan?

Two errors to avoid: *excessive suspicion* (rejecting because "an AI wrote it") and *excessive trust* (accepting because "automation generated it").
