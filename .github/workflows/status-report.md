---
on:
  schedule: daily
  workflow_dispatch:

permissions:
  contents: read
  issues: read
  pull-requests: read

safe-outputs:
  create-issue:
    title-prefix: "[status-report] "
    labels:
      - report

tools:
  github:
---

# Daily Status Desk report

Create a short report for maintainers.

Include:
- Recent activity (issues, pull requests, commits)
- Key highlights and risks
- Recommended next steps

Keep it concise and link to the relevant issues and pull requests.
