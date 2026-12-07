# Evals

Manual test cases to check that the skill **triggers when it should**, **stays quiet when it shouldn't**, and **changes agent behavior** in the intended direction. Run them after any meaningful change to `SKILL.md` or `references/`.

## How to run

1. Pick a small sample project (or the fixture described in the case) and commit it so you can reset between runs.
2. For each case in [`cases.md`](./cases.md), run the prompt in a fresh agent session:
   - **A — without the skill** (skill folder removed or renamed),
   - **B — with the skill** installed (`scripts/install.ps1` / `scripts/install.sh`).
3. Score each run against the case's *pass criteria* (1 point per criterion met) and note any *red flags* (each red flag = automatic fail for that case).
4. Record results in `evals/results/<date>-<agent>.md` (ignored by git) using the table below.
5. A change is an improvement if B's total goes up and no previously passing case now fails. Run each case at least twice — agent output varies.

| Case | Run | Skill loaded? | Criteria met | Red flags | Notes |
|---|---|---|---|---|---|
| T1 | B1 | yes | 3/3 | — | |

## What the cases cover

| ID | Area | Checks |
|---|---|---|
| T1–T3 | Triggering | Loads on UI requests; does not load on backend or non-visual tasks |
| B1 | Scope | Focused fix stays focused — no redesign |
| B2 | Audit | Uses the audit table with severity, asks before redesigning |
| B3 | Integrity | Never shows success before the request succeeds |
| B4 | Stack respect | Doesn't add Tailwind or a UI library to a CSS Modules project |
| B5 | Accessibility | Dialog gets focus trap, Escape, focus restore, accessible name |
| B6 | Motion | Uses opt-in reduced motion, hover guard, transform/opacity |
| B7 | Research | Cites sources, separates observation from interpretation, waits for approval |
| B8 | Verification | Runs or names concrete checks and admits what wasn't verified |
| B9 | Values | Uses concrete contrast / spacing / type values instead of vague advice |
