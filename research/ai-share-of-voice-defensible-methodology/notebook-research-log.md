# Notebook research log: AI Share of Voice — Which measurement method is defensible?

Notebook ID: `73fa9c8e-8123-4673-9913-91f978b1d8ea`

| Date | Research question | Answer summary | Cited source IDs | Verification action | Result |
|---|---|---|---|---|---|
| 2026-10-19 | Is the configured NotebookLM session usable? | Interactive login restored the active `default` profile for `myrookagency@gmail.com`; token fetch is valid. | none | Ran `login`, then `auth check --test`. | complete |
| 2026-10-19 | Are the five candidate findings supported? | NotebookLM judged all five supported, but recommended narrower wording: each claim must name the decision, denominator and scope. | S-001–S-013 | Opened original sources before accepting the synthesis. Conversation `64d248ed-388e-4c82-88c3-5bcdd4115403`, turn 1. | accepted with source-level limits |
| 2026-10-19 | Does the proposed reader journey contain jumps or repetition? | Move the distinction between level estimation and change detection before the detailed sample audit; merge the final audit and method-choice sections; keep Findrix after the independent framework. | S-001–S-013 | Checked each recommendation against the dossier. Conversation turn 2. | partly accepted |
| 2026-10-19 | Is Findrix a separate formula family, is 200–500 a universal prompt minimum, and is DiD required? | No on all three: Findrix uses tracked-brand mention share with additional controls; the prompt thresholds are internal, not universal; DiD is attribution and outside the article scope. | S-003, S-004, S-006, S-012, S-013 | Re-ran a precision query after NotebookLM overgeneralized in turn 2. Conversation turn 3. | accepted; prior overreach rejected |

## Import status

- S-001–S-006 and S-008–S-013 are indexed and ready.
- S-007 (`findrix.ai/methodology`) returned an import error; it remains directly verified and its internal canonical counterpart S-012 is indexed.
- NotebookLM was used to challenge findings and structure, not to draft article prose.

## Rules

- Record synthesis briefly; do not paste long generated answers.
- Open the original source behind every material statement.
- Move verified facts into `research-dossier.md` as atomic claims.
- Record contradictions instead of forcing a single answer.
