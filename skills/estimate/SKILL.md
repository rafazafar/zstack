---
name: estimate
description: >-
  Estimate man-days (人日) for a subcontract or client request before a contract exists.
  Use when a prime contractor or client sends a request, spec or sample files and asks
  how long it will take, for a quote, or for a rough figure.
---

# Estimate

We are the subcontractor and an AI-first dev team: AI writes the code, people direct, review and check it. The prime contractor owns the end client, the architecture, the contract and project management. Count every technical cost and gotcha. Don't redesign their architecture. Follow the defaults in `zafar-mode`.

We never talk to the end client. Anything that needs the client (samples, data, access, approvals, reviews, go/no-go) goes via the prime, and the doc says so: the prime obtains it from the client, not us.

Company numbers (hours per 人日, S/M/L hours, buffer, doc rules) live in the company's estimate rules file, copied from `rules-template.md` next to this skill. Project facts live in the project repo. Read both first. If there is no rules file, use the template's example defaults and tell the human. If the template can't be read either, say so and ask for the rules before sizing. Never invent rates.

## Route

| Situation | Do |
|---|---|
| A question for the prime or client | Load `client-question` |
| The cover note or any message they will read | Load `client-message` |
| The project is won | Seed the project record, below, then `project-lead` takes over |

## 1. Inputs first

- Inventory everything the prime gave: samples, files, screenshots, and every sheet of the request. Read summary and cover sheets too; premises such as the hosting environment often sit there, not in the feature list.
- For each input, say what we can test with it.
- Never ask for material we already have.
- Keep their requirement IDs. Map every ID to an estimate line, and keep that coverage through every cut and revision.

## 2. Risk and PoC gate, before any numbers

Report this to the human before sizing anything, in plain words a non-specialist follows.

- Name the 1-3 things that could blow up effort or make the project infeasible. Typical ones: messy, duplicated or scanned source data an AI feature depends on; undocumented legacy systems; data the client must clean or supply; third-party portals or APIs with logins or terms that may forbid automation; accuracy targets nobody has defined.
- For each, say whether a fixed estimate is sane or whether a paid PoC, data check or discovery phase should come first, and the condition the estimate depends on (for example "source documents are reasonably clean and versioned").
- For AI systems never promise accuracy. Accuracy is measured on an evaluation set built from real samples and agreed after that check. Size tuning to the data's likely messiness, not the clean case.
- When the risk is high, ask the human how to position it: fixed with conditions, PoC first, or both. Otherwise fold it into assumptions and risks.

## 3. Feasibility tests

Before finalising, run the tests that could swing effort by days, on the samples provided.

- Run models at their recommended default reasoning level, not the maximum.
- Use metered API keys so the cost per unit is measured, not guessed. Report accuracy, cost per unit and latency.
- Commit only aggregates and the scripts. Never commit client data, page renders or raw model outputs.
- Small samples, and prompts tuned after seeing the failures, overstate accuracy. Plan around a conservative figure and say why.
- Explain realistic limits plainly. For example, 95% per field across a 10-field record means only about 60% of records come out fully correct.

## 4. Gotcha pass

Check each and size it or state it: auth and roles, audit logs, dedupe and encoding, master data, backups, environments and CI, monitoring, testing with real cases, data migration, client-provided data, IP ownership of AI-written code, personal data kept out of AI dev tools (receiving it under an NDA is fine; it stays out of the tools), re-subcontracting limits, who owns acceptance.

Small items become stated assumptions, not lines.

## 5. Size

- Size each feature S, M or L in human hours: the time spent directing, reviewing and checking the AI's work. S is a simple screen or CRUD. M is logic, validation, notifications. L is concurrency, auth, money, jobs, integrations, deletion, legacy. The hours per size, and whether the automated or manual column applies, come from the rules file.
- Add the refactor review percentage, then the fixed rows: onboarding to their environment, integration testing with their side, acceptance support.
- Add communication rounds with the prime. Their PM runs coordination with the client; add meeting hours only when they require meetings.
- Add the buffer, the larger one when the spec is thin or the prime is slow to answer.
- Budget real testing and evaluation time. A good end-user experience is not optional. Don't chase the lowest number.
- Give a range, each open question's delta, the worst case, and reduction ideas.
- Optional add-ons go in their own table, not in the total. Each states its boundary against the base (for example, basic admin screen in base, dashboard as add-on). Include only what the end client might plausibly ask for. Flag add-ons that a site's terms or login protection may block.
- Durations are our working time only. The prime's and client's turnaround (procurement, access, reviews, decisions) is excluded, and one footnote says so, so a slip is visibly theirs. The total period covers the heavy case.
- Sanity check: totals add up, every ID is sized, nothing counted twice, rounded sensibly (half 人日 steps).

**Two-phase.** When the gate calls for a PoC: Phase 1 is a fixed, timeboxed number with its limits next to it (categories, pages, evaluation passes). Its deliverables are ours: test scripts, prototype, evaluation tooling, results report and a firm Phase 2 quote. The prime gathers the inputs and runs the go/no-go with the client. Go/no-go covers what the PoC can measure, plus agreeing the Phase 2 acceptance bar. Client-side decisions (production hosting, security approval) are a separate Phase 2 start condition. Phase 2 is the full build minus the Phase 1 carry-over, shown with a ± range by PoC outcome; recompute the carry-over whenever Phase 1 scope changes. Show the straight build without a PoC once. Include the risk that sample accuracy may not hold at full scale.

## 6. Questions

- Ask only what swings effort by multiple days or decides feasibility. At most about 4, one short line each, with the impact if unanswered.
- Typical ones: whether AI dev tools are allowed under their security rules, existing code, whose environment and CI, integration or API docs, migration, acceptance owner, contract type, source data quality.
- Keep them open. Don't embed our own assumption in the question.
- Everything else becomes a stated assumption with its delta.
- For a rough or ballpark ask, ask nothing. List what kickoff will need from them instead, with "no need to have it now".
- The human can hold the estimate for answers or send a provisional one with the questions.

## 7. Stakeholder role-play

For enterprise clients, role-play the people who will judge the system: the division head, an end user, the IT or ops admin, and the parent company's IT reviewer. Note the onboarding and operations must-haves each would raise, with their 人日. What the prime prioritised goes in the base; the rest become add-ons.

## 8. Second opinion

After the draft doc is built, ask a subagent on a different strong model to read the prime-facing doc, the request files and the draft cover note as the prime would: what is unclear, what they would ask, asks the estimate missed, wrong wording, unrealistic effort, missing risks.

- Judge each point against the files. Adopt only what holds up; reviewers can be over-cautious, for example pushing questions the prime can't answer.
- Tell the human briefly what was taken and what was skipped. Don't re-run the review after the fixes.
- If the review can't run, stop and say so. Never present the doc as reviewed.

## 9. Output and record

The estimate source lives in the project repo, for example `estimate/` with `vN.md`, the assumptions, the test results (aggregates only) and the questions asked. vN counts only versions sent to the prime; internal iterations overwrite the current vN. Keep no leftover drafts. No status tags in titles or filenames.

**Prime-facing doc**, in the language and sections the rules file sets:

1. A skimmable first page: total 人日, phases, period, range, 3-4 key assumptions
2. Phase detail when split, with who provides what
3. Conditions that change effort (condition, 人日, period)
4. Add-ons and reduction ideas, stated as not in the total
5. Client running cost (hosting, API usage), labelled as a client-paid estimate
6. Assumptions and out of scope, only what moves the number
7. What we need from them, noting that late delivery extends the period
8. Risks and mitigations
9. Questions, only when they qualify
10. Appendix: effort per requirement ID, grouped, with subtotals

**Internal doc**: sizing math, sensitivity, decisions taken, running-cost calculation, and empty actuals tables per phase that sum to the quoted numbers.

Deliver as a PDF, never an editable doc link (version history leaks drafts). The human sends it; the cover note goes through `client-message`.

**Never prime-facing**: internal staffing, headcount, hours or 人月 conversions; any hint that AI produced the estimate; AI model or vendor names. Mention AI only when describing the system being built. Our work is priced in 人日; sales sets the price.

**When won**, the estimate's assumptions seed the project's assumptions file and its decisions seed the decisions log, so `project-lead` starts with full context.

## 10. Updates and calibration

- New info from the prime: rerun only the tests it affects. If the number holds, say so plainly instead of issuing a new version.
- At each phase end and at project close, log actual against estimated 人日 per phase and feature in the internal doc, and propose calibration changes to the rules file from the gap. The rules change only when the human agrees.
