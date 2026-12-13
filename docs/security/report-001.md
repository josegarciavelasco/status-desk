# Security review 001

- **Review date:** 2026-12-13
- **Scope:** `src/`, `.github/workflows/`, and `package.json`
- **Change scope:** This review report only; no source, package, or workflow files were changed.

## Summary

One low-severity workflow finding was identified. The application source and package manifest showed no actionable security issues. The workflows otherwise use least-privilege token permissions, and PR description/title data used by shell workflows is passed through environment variables rather than interpolated into scripts.

## Findings

| # | Severity | File | Lines | Vulnerability | Confidence |
|---|----------|------|-------|---------------|------------|
| 1 | ⚪ LOW | `.github/workflows/ci.yml` | 27, 31–36 | Checkout credentials persist while pull-request-controlled code is installed and tested. | 9/10 |

### 1. Checkout token is available to pull-request code

- **Evidence:** `.github/workflows/ci.yml:27` checks out the pull-request commit without setting `persist-credentials: false`. The job then runs `npm ci` at line 31 and the test suite at lines 32–36. The workflow grants `contents: read` at lines 10–11.
- **Risk:** `actions/checkout` persists its token in the checked-out Git configuration by default. Pull-request-controlled scripts or tests can read that configuration and use the read-only token while running in the CI job. The explicit `contents: read` permission limits the token’s authority, but on a private repository the token could still expose repository contents to untrusted pull-request code.
- **Recommendation:** Set `persist-credentials: false` on this checkout unless later steps require authenticated Git operations. The CI job does not appear to need them.
- **Required follow-up:** Create one repository issue labeled `finding` for this finding.

## Reviewed areas

- `src/status.js` contains a small in-memory summarizer and has no process execution, network access, or secret handling.
- `package.json` defines only the Node test command and no dependencies; `package-lock.json` contains no installed packages.
- Workflow permissions are read-only by default; the PR-commenting job has a separate, narrowly scoped `pull-requests: write` permission.
- CI action references use version tags rather than immutable SHAs. Pinning them to full commit SHAs is a supply-chain hardening improvement, but no compromise or exploitable action behavior was established during this review.
- No literal credentials or secret values were found in the reviewed files.

## Validation and evidence

- **Local tests:** `npm test` — passed (2 tests).
- **CI:** [CI Validation run](https://github.com/josegarciavelasco/status-desk/actions/runs/49147862224) — the run on the initial draft commit is `action_required`; it is not passing validation evidence.
- **Security review:** Independent read-only review returned no additional actionable vulnerabilities.
- **Artifact:** No successful run artifact was available at review time.
