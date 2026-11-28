# Estimate rules

Copy this file into your company's repo and point each project's `AGENTS.md` at it. The `estimate` skill reads it for every number and doc rule that differs between companies. Change values only when the human says so or actuals justify it.

All values below are example defaults. Replace them with your own.

## Units

- Focused hours per 人日: 4.5 (example default)
- 1人月 = 20人日 (example default)
- Prime-facing figures in 人日, in 0.5 steps

## Feature sizes (human hours directing, reviewing and checking AI work)

| Size | Automated | Manual |
|---|---|---|
| S | 0.5 h | 1 h |
| M | 1 h | 3 h |
| L | 2 h | 6 h |

(example defaults)

- Automated: we run our own per-change environments and tests.
- Manual: the prime's environment or CI, manual testing, or AI tools restricted.

## Additions

- Refactor review: +20% of feature hours (example default)
- Communication: 3 h per question or review round with the prime, assume 2 rounds (example default)
- Buffer: +30%, or +50% when the spec is thin or the prime is slow (example default)
- Fixed rows: onboarding to their environment, integration test with their side, acceptance support. Hours: set your own.

## Documents

- Language: prime-facing in Japanese, internal in English (example default)
- Filename: `<案件名>_見積-vN.pdf`, no status prefix, no prime name (example default)
- Required prime-facing sections, in order: first-page summary, phase detail, conditions that change effort, add-ons and reduction ideas, client running cost, assumptions and out of scope, what we need from you, risks, questions (optional), per-requirement appendix
- Required internal sections: summary, sizing math, sensitivity, decisions, running-cost calculation, actuals tables per phase
- Terms for the prime and the end client in the prime-facing language: set your own

## Cover message

- Casual, 1-2 lines: total 人日, period range, a note that options are priced in the doc but not in the total, at most one caveat.
- Fixed numbers carry no tilde. Rough asks end by pointing at the "what we need at kickoff" section instead of asking.

## Never prime-facing

- Internal staffing, headcount, hours or 人月 conversions
- Any hint that AI produced the estimate, or AI model or vendor names
- Prices for our own work (sales sets them)
- Add your own: internal tool names, other clients' names, rates
