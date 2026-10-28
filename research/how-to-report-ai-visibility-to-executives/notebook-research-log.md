# NotebookLM research log: How to Report AI Visibility to Executives

## Notebook

| Field | Value |
|---|---|
| Notebook ID | `0c0c04d8-5fe0-43be-a899-abc7cc9811d5` |
| Account | authorized research account used for this historical run |
| Created | 2026-10-21 |
| Purpose | Strategy extraction, source synthesis and challenge pass |

## Source groups

- Findrix strategy: three strategy PDFs and Tom advice digest.
- Buyer reality: `canon/audience-canon.md`.
- Product truth: live Findrix methodology/product pages and internal product canon.
- Measurement standard: MASB MMAP.
- Executive context: The CMO Survey 2026.
- Platform truth: Google Search Console generative AI reporting and Bing AI Performance.

The complete source inventory and IDs are saved in `notebook-sources.json`.

## Queries and outputs

| Stage | Prompt | Output | Result |
|---|---|---|---|
| Strategy extraction | `notebook-strategy-query.md` | `strategy-extraction.json` | Identified buyer situations, trust objections, reporting concepts and overlap risk with the Share of Voice article. |
| Evidence synthesis | `notebook-research-query.md` | `notebook-research-output.json` | Produced the metric hierarchy, decision candidates, customer evidence and initial thesis. |
| Challenge pass | `notebook-challenge-query.md` | `notebook-challenge-output.json` | Rejected pilot uplift figures, universal attribution timings, unsupported ROI claims and deterministic budget rules. |

## Decisions taken after challenge pass

- Treat AI visibility as an intermediate marketing outcome unless a financial link is separately validated.
- Organize the article around decisions and evidence strength, not a KPI inventory.
- Keep factual-correction risk separate from growth reporting.
- Put provenance and uncertainty in the executive view, but compress them into a readable method line.
- Treat mention/citation budget separation as a diagnostic hypothesis, not a universal law.
- Keep AI Share of Voice calculation mechanics outside scope.

## NotebookLM boundary

NotebookLM outputs are research synthesis, not citable evidence. Public claims must resolve to the original sources listed in `research-dossier.md`.
