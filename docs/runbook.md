# Status Desk runbook

- Run the tests: `npm test`
- Deploys go through the `production` environment and need a reviewer.
- On call: check the status page first.
- direct push test
- Document rejection of unknown levels

## Status levels

| Level | Meaning |
| --- | --- |
| operational | everything works |
| degraded | partial impact |
| outage | service is down |

### Example input

`summarize` takes a list of services, each with a `name` and a `level`:

```json
[
  { "name": "api", "level": "operational" },
  { "name": "payments", "level": "degraded" },
  { "name": "search", "level": "outage" }
]
```
