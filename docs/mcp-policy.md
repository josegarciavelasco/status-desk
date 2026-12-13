# MCP policy

## Servers
| Server | Transport | Why it is needed | Tools enabled (narrow list) | Credentials |
| --- | --- | --- | --- | --- |
| github | remote (https://api.githubcopilot.com/mcp/) | read issues and pull requests | (write the exact tools you enabled) | OAuth in the client; no token in files |

## Policy decision
- Mode: (Allow all | Registry only) - pick one
- Justification:

## Rules
- Adding or expanding MCP tools is reviewed like a high-risk dependency (CODEOWNERS covers this file).
- No tokens in committed configuration. Inject secrets at runtime through protected secret boundaries.
- Enable specific tools, never wildcards.
