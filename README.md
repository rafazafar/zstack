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

The skills are plain `SKILL.md` files in the Agent Skills format, with no harness-specific tool names, so any harness that reads skills can use them. Only the packaging differs.

**Claude Code**

```bash
claude plugin marketplace add rafazafar/zstack
```

```bash
claude plugin install zstack@zstack
```

**Grok Build.** From a clone:

```bash
grok plugin install "$PWD" --trust
```

`.grok-plugin/plugin.json` adds a `zstack-routing` skill so the lead reads `project-lead` first.

**Codex**

```bash
codex plugin marketplace add rafazafar/zstack
```

```bash
codex plugin add zstack@zstack
```

Type `$project-lead` and pick the entry to load it.

**Anything else** (Gemini CLI, skills-only Codex, other harnesses that read `~/.agents/skills`). From a clone:

```bash
./install.sh
```

It links each skill into `~/.agents/skills`. Pass another folder as the first argument for a harness that reads skills elsewhere. Rerun it after `git pull`.

**Harnesses without skills.** Add a line to the project's `AGENTS.md`, such as "Read `<path>/skills/project-lead/SKILL.md` before any lead work", so the agent opens the file itself.

Use `/project-lead` (or the harness's equivalent) to load it explicitly where the harness doesn't pick it up on its own.

## What a project needs

zstack expects these in the project repo. Names can differ if `AGENTS.md` says so.

- `AGENTS.md` with the project context, rules and external wording
- a status file, a decisions log, an assumptions file
- a question ledger for everything asked of, answered by, or deduced about the client
- signal folders: `inbox/`, `decided/`, `needs-human/`, `archive/`
