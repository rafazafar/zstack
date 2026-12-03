---
name: client-message
description: >-
  Draft a message a contractor or client will read (chat reply, email, agenda, question
  list). Use when asked to reply to them, write to them, or prepare what to send.
---

# Client message

The human sends every client message. Draft it, the human edits and sends it, then record what was sent (see `project-lead`). Before writing any question into it, run `client-question` and produce its check table; only questions the table keeps go in, and deviations it marks "state" go in as statements.

## Shape

- Lead with the answer to what they asked, frankly. Then the reason, then any requests, then questions grouped by project or topic.
- Keep must-have items prominent with a one-line reason, even when they are secondary to the main decision. Say what only that source can answer, give a fallback if time runs short, and say plainly that we need the answers.
- Fold earlier open questions in under a plain lead-in. Don't bolt on a jarring "still open from <date>" block.
- Group questions under plain text labels. A line of dashes may separate the questions from the message.
- Skip pleasantries about their side tasks unless they asked for a reply on them.

## Stand alone

The reader may skim it, forward it, or paste it into an AI. Make every message complete on its own. Don't point at earlier messages for content; restate what is needed in a line.

## Wording

- Plain words, short sentences. No yes-man tone, stacked thanks or over-acknowledgement.
- No colon mid-sentence, no italics, no bold markers (chat-app asterisks included), no headers, no em dashes.
- Don't overstate what a file or source covers.
- Write as if the end client will read it, even when it goes to the prime, because it often gets forwarded. Describe their work by what they gain ("saves them a lot of time"), not by its weak spots ("their slowest step", "done by eye").
- When comparing options, state each one's benefit on its own terms. Don't word another option's benefit so it belittles the one you recommend ("the real saving is in option 2").
- Use the external wording the project's `AGENTS.md` sets (for example, how to name the product to the client).
- Run the humanizer and unslop skills on the draft when they are available.

## Deliver

- Always give the full ready-to-paste text, never a diff, even after a small edit.
- When the wording matters, ask a subagent to critique the draft before showing it.
