---
name: zstack-routing
description: When acting as a project lead on a client project, read zstack's project-lead skill first and follow it.
---

# zstack routing for Grok Build

When the task is project-lead work (intake, estimates, decisions, client questions or messages, keeping the project record), read the plugin's `skills/project-lead/SKILL.md` with `read_file`, using the path in the session's skills list, and follow it. It names the other zstack skills to read when they apply.

The skills say "ask a subagent" and "the task list". In Grok Build use `spawn_subagent` and `todo_write`.
