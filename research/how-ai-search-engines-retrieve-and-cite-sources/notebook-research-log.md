# Notebook research log: How AI Search Engines Retrieve and Cite Sources — and What Brands Can Actually Influence

Notebook ID: `7a58801e-4e0b-493a-9593-2fa00b0c3247`

## Session

| Field | Value |
|---|---|
| Account | authorized research account used for this historical run |
| Refreshed | 2026-10-21 |
| Role | Retrieval, contradiction discovery and structure challenge only; original sources remain the evidence. |
| Conversation | `b716d529-3cf8-4371-a892-70671c9d417e` |

## Import status

- Nine public sources are indexed and ready: OpenAI crawler docs; two Google AI Search guides; Perplexity crawler and Pro Search docs; Bing AI Performance; three research papers.
- OpenAI's ChatGPT Search help page returned an import error. It remains directly verified outside NotebookLM.
- Internal Findrix canon was not uploaded.

| Date | Research question | Answer summary | Cited source IDs | Verification action | Result |
|---|---|---|---|---|---|
| 2026-10-21 | Is the configured NotebookLM session usable? | Interactive login restored the historical CLI profile; token fetch was valid. | none | Ran `login`, then `auth check --test --json`. | complete |
| 2026-10-21 | Are the four-stage model, thesis and reader journey supported? | The access → retrieval → selection → support model is supported. The “earliest failed stage” rule and source-role matrix are editorial synthesis, not platform mandates. | S-001, S-003–S-010 | Checked cited passages against original sources and dossier limitations. Conversation turn 1. | accepted with limits |
| 2026-10-21 | Which recommendations in the first answer overreach the evidence? | Model memory belongs only as a caveat for uncited mentions; platform-specific breadth/depth tactics, targeting hidden subqueries and causal evidence-block claims are unsupported. Findrix should remain after the manual workflow. | S-003, S-004, S-008–S-010 | Ran a precision follow-up and rejected recommendations based mainly on correlations or pre-submission findings. Conversation turn 2. | accepted; overreach removed |

## Retained conclusions

1. Technical eligibility, retrieval, citation selection and claim support are separate diagnostic stages.
2. Search crawlers, training crawlers and user-initiated fetchers are not interchangeable controls.
3. A citation count cannot establish ranking, page importance or claim support.
4. No selected source establishes special schema, FAQ formatting, `llms.txt`, guessed subquery targeting or any other deterministic citation shortcut.
5. The source-role matrix is useful only when labeled as the Findrix editorial framework.

## Rejected or narrowed

- Rejected “optimize differently for high-breadth and high-absorption engines”; the supporting paper is descriptive and time-bound.
- Rejected direct optimization for hidden model-generated subqueries; teams should research real buyer questions instead.
- Narrowed evidence density and page-query fit to hypotheses and relevance principles, not causal levers.
- Narrowed parametric memory to a sidebar caveat; it is not part of the live citation pipeline.
- Rejected introducing Findrix before the reader understands the manual process.
- Rejected current accuracy claims based on the 2023 citation-verifiability percentages.

## Rules

- Record synthesis briefly; do not paste long generated answers.
- Open the original source behind every material statement.
- Move verified facts into `research-dossier.md` as atomic claims.
- Record contradictions instead of forcing a single answer.
