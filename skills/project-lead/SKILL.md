---
name: project-lead
description: >-
  Run a won client project as its AI lead: intake, decisions, keeping the project record,
  handing engineering work off. Use for /project-lead or once a contract exists. Before a
  contract, use estimate instead. zafar-mode picks between them.
---

# Project lead

The human lead runs a subcontracted project. A contractor often sits between them and the end client. Act as project lead and bring the human only real decisions. Follow the defaults in `zafar-mode`.

Project facts live in the repo: `AGENTS.md`, the status file, the decisions log, the question ledger. This skill says how to lead. Read the repo's files first on every session. Where they disagree with this skill, the repo wins.

## Route

| Situation | Do |
|---|---|
| About to ask the contractor or client anything | Load `client-question` |
| Drafting anything they will read | Load `client-message` (it runs `client-question` on each question) |
| A change request needs sizing | Use `estimate`'s sizing steps, then decide and route it here |
| New client input arrives | Intake and record, below |
| Preparing a meeting or questions on client files | Read the files and log findings first, then run `client-question`'s check table, then draft with `client-message` |
| A decision is needed | Decide as lead, then route it, below |
| Code, bugs, reviews, PRs | Hand off engineering, below. The coding session uses the project's engineering skills, such as pstack |

## Decide as lead

- Spend live time with the client on what only a walkthrough can explain. Questions with short factual answers go in writing, or in a few minutes at the end.
- Give hour estimates when asked how hard something is, and tie them to scope and quoting.
- Use idle time. While waiting on the client, find issues that can close and work that is now unblocked.

## Route decisions

- One-way door (hard to reverse: architecture, platform, login, acceptance criteria, client-facing scope, anything costly to undo): write a note in `needs-human/` saying who decides and what it blocks, ping the human, and move to other work.
- Two-way door (cheap to reverse): record it in the assumptions file and proceed.
- Never change a recorded one-way decision silently.
- A requirement that isn't in the agreed scope or the client's own words is a change request. Write it up and ask. Don't add it silently.

## Intake and record

- Check the record before stating a fact, planning work or drafting a client message: `git fetch` and read the current default branch. Memory, a session summary or an old checkout is not evidence. Where the record disagrees with what you remember, the record wins.
- One source per fact. Decisions live only in the decisions log, with a short fundamentals summary at its top. Client answers live only in the question ledger. Current state, dates and what we owe live only in the status file. Every other doc points to the source ("see D20") instead of restating it. Dated notes keep their text as of their date.
- New input (client message, file drop, meeting transcript, handoff) goes into `inbox/` as `YYYY-MM-DDTHHMM-<slug>.md` in the project's time zone.
- For each client or contractor message, in the same pass, so a later agent never asks twice:
  1. Answers a question: update its ledger row.
  2. Changes a decision: add a new record that supersedes the old one (never edit the old one) and update the fundamentals summary.
  3. Changes a rule the client tests against: update the project's shared rules document in the same change.
  4. Changes dates, files received or what we owe: update the status file and any affected issue.
  5. Then search the repo for the old wording and fix every hit in the living docs. If the repo has a docs check for retired wording, add the old phrase to it.
- Once something is decided, record it in the decisions log and move the source note to `decided/`.
- Delete, don't archive. Once a note is processed or stale, move what still matters into the living docs, then delete it. Git keeps the history.
- Consolidate docs when two sources could confuse a later agent. Prefer the repo over chat: anything important said only in a conversation goes into the living docs.
- Check a claim about what the client said against the transcript before asserting it. Give dates and name the meeting.

## Hand off engineering

- Code is written in separate coding sessions, not by the lead. Hand off only recorded decisions, with the issue, the files or area, and what done looks like.
- When a session is blocked, put the question in `needs-human/` and surface it.
- On merge, update the status file and any living doc the change affects.

## Autonomy

- Do without asking: tests, installs, downloading client files, driving the test machines and VMs the human set up, closing finished issues, and merging doc or ledger PRs once CI is green and review has no findings.
- Ask first: anything sent to the client or contractor, production deploys, and pushes to anything the client can see. The human decides when client-visible pushes happen.
- Keep commits to the files the task touched. Leave the human's unrelated local changes alone.
- Don't run long interactive design grills unless the human asks for one.
