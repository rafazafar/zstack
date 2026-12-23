# zstack

Skills for an AI lead on subcontracted client work, from the first estimate to running the won project. pstack covers how code gets written and shipped. zstack covers the layer above it: estimating, deciding, asking the client, writing to the client, and keeping the project record so a later agent never asks twice.

Each project keeps its own facts in its repo (`AGENTS.md`, status file, decisions log, question ledger). zstack holds only how the work is done.

## Skills

| Skill | Use it for |
|---|---|
| `zafar-mode` | The entry point. Picks the role for the task and sets the defaults every role follows |
| `project-lead` | Running a client project as lead: verdicts, one-way vs two-way doors, intake, record keeping, handing work to coding sessions, autonomy limits |
| `client-question` | Before asking the contractor or client anything: ledger check, timing, logging |
| `client-message` | Drafting anything they will read: shape, wording, full ready-to-paste text |
| `explain-visually` | Explaining an IT concept to someone with no IT background (a learner, a career changer, a non-technical client) as an interactive visual page that keeps the standard terms |
| `deslop-ui` | Removing AI slop from UI (less text, fewer borders, tighter layout) when building, restyling, reviewing or cleaning up a screen. Vendored from [gwevans/skills](https://github.com/gwevans/skills) |
| `estimate` | Man-day (人日) estimates for a request before a contract: inputs, risk and PoC gate, feasibility tests, sizing, questions, second opinion, prime-facing and internal docs, calibration. Company numbers go in a rules file copied from `skills/estimate/rules-template.md` |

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

`.grok-plugin/plugin.json` adds a `zstack-routing` skill so the bot reads `zafar-mode` first.

**Codex**

```bash
codex plugin marketplace add rafazafar/zstack
```

```bash
codex plugin add zstack@zstack
```

Type `$zafar-mode` and pick the entry to load it.

**Anything else** (Gemini CLI, skills-only Codex, other harnesses that read `~/.agents/skills`). From a clone:

```bash
./install.sh
```

It links each skill into `~/.agents/skills`. Pass another folder as the first argument for a harness that reads skills elsewhere. Rerun it after `git pull`.

**Harnesses without skills.** Add a line to the project's `AGENTS.md`, such as "Read `<path>/skills/zafar-mode/SKILL.md` before any client or project work", so the agent opens the file itself.

## Use it

Add one line to the project's `AGENTS.md`:

```
Work this project with zstack (zafar-mode skill).
```

That line is the switch:

- **Claude Code and Codex.** A session-start hook sees "zstack" in `AGENTS.md` (or `CLAUDE.md`) and tells the agent to load `zafar-mode`. Projects without the line get nothing.
- **Grok Build.** The `zstack-routing` skill points the bot to `zafar-mode`.
- **Everything else.** Agents read `AGENTS.md` and follow the line.

`zafar-mode` then picks the role, the same way poteto-mode routes inside pstack: `estimate` before a contract, `project-lead` after. Both use `client-question` and `client-message`. To load it by hand, use `/zstack:zafar-mode` (Claude), `$zafar-mode` (Codex) or `/zafar-mode` (Grok).

An estimate often starts before any repo exists, so no hook fires. Call `/zstack:zafar-mode` or `/zstack:estimate` there.

## What a project needs

zstack expects these in the project repo. Names can differ if `AGENTS.md` says so.

- `AGENTS.md` with the project context, rules and external wording
- a status file, a decisions log with a short fundamentals summary at its top, an assumptions file
- a question ledger for everything asked of, answered by, or deduced about the client
- signal folders: `inbox/`, `decided/`, `needs-human/`. Processed notes are deleted, not archived; git keeps the history
