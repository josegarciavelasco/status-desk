# Memory map

## Three kinds of memory

| Kind | Lifetime | What it holds in this project |
| --- | --- | --- |
| Short-term | the current task or session only | el contexto de la sesión (instrucciones recientes, feedback inmediato; no sobrevive a la sesión) |
| Long-term | curated and reusable across tasks | decisiones y patrones curados (instructions y skills). |
| External | durable systems; the source of truth | issues, PR, documentación y outputs de workflows (la source of truth: persistente y revisable). |

## Single source of truth

| Information | Lives in | Never copied to |
| --- | --- | --- |
| Requirements and acceptance criteria | issue | prompts y chat. |
| Plan, decisions and progress | pull request (o documentación) | prompts y chat. |
| Validation rules | repository instructions | prompts y chat. |
| Repeatable processes | instructions o skills | prompts y chat. |
| Results | workflow logs y artifacts | prompts y chat. |

## Maintenance rules

- Expiration: logs y artifacts, 90 días por defecto (aquí 14 y 30)
- Pruning: borrar artifacts y runs obsoletos; no se recuperan.
- Summarization: resumir en el PR y enlazar commits y runs.
- Reset: si cambian requisitos, enfoque o supuestos, reescribir o recrear el PR.
