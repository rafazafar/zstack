# zstack

Skills for an AI project lead on client work. pstack covers how code gets written and shipped. zstack covers the layer above it: deciding, asking the client, writing to the client, and keeping the project record so a later agent never asks twice.

Each project keeps its own facts in its repo (`AGENTS.md`, status file, decisions log, question ledger). zstack holds only how a lead works.

## Skills

| Skill | Use it for |
|---|---|
| `project-lead` | Running a client project as lead: verdicts, one-way vs two-way doors, intake, record keeping, handing work to coding sessions, autonomy limits |
| `client-question` | Before asking the contractor or client anything: ledger check, timing, logging |
| `client-message` | Drafting anything they will read: shape, wording, full ready-to-paste text |

Planned: `estimate` (project estimation).

## Install

Claude Code:

```bash
claude plugin marketplace add rafazafar/zstack
```

```bash
claude plugin install zstack@zstack
```

Grok Build loads `.grok-plugin/plugin.json`, which adds the `zstack-routing` skill so the lead reads `project-lead` first.

## What a project needs

zstack expects these in the project repo. Names can differ if `AGENTS.md` says so.

- `AGENTS.md` with the project context, rules and external wording
- a status file, a decisions log, an assumptions file
- a question ledger for everything asked of, answered by, or deduced about the client
- signal folders: `inbox/`, `decided/`, `needs-human/`, `archive/`
