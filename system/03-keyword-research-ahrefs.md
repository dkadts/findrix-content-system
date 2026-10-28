# Ahrefs keyword research

Keyword research happens only after Human Gate 1 approves the thesis, reader journey and section topics. Search demand helps package the approved article for final copywriting; it must not choose the thesis or silently redesign the structure.

## Supported access paths

### Preferred: official Ahrefs MCP

Use the hosted Ahrefs MCP server when the AI client exposes it:

`https://api.ahrefs.com/mcp/mcp`

Use only the official remote server. Select the needed Keywords Explorer, SERP Overview and Content Helper tools through the connected agent; do not filter tool groups by adding query parameters to the server URL. Do not build a custom HTTP or JSON-RPC bridge around the MCP endpoint. Ahrefs documents the MCP endpoint as an agent connection rather than a general-purpose programmatic API.

For a manually generated MCP key, store it locally as `AHREFS_MCP_TOKEN` in `SMM/articles/.env`. The Codex MCP configuration sends it as a Bearer token. Do not reuse the variable name `AHREFS_API_KEY`: that name is reserved for the direct API v3 fallback.

Start an article-scoped Codex session that loads the local secret:

```powershell
powershell -ExecutionPolicy Bypass -File SMM/articles/skills/findrix-article-pipeline/scripts/start_articles_codex.ps1
```

### Fallback: Ahrefs API v3

Use `skills/findrix-article-pipeline/scripts/collect_ahrefs_keywords.ps1` with an `AHREFS_API_KEY` environment variable.

The script uses the official Keywords Explorer `matching-terms` endpoint and saves raw JSON plus a normalized CSV in the article research directory.

## Required collection

For the approved editorial thesis, collect:

1. Three to eight seed phrases in the reader's language.
2. Matching terms.
3. Question-form matching terms.
4. Search volume and global volume.
5. Keyword difficulty.
6. Traffic potential.
7. Parent topic.
8. Search intent.
9. Relevant SERP features, especially AI Overview presence.

Optionally use SERP Overview and Content Helper for the final primary keyword and major secondary clusters.

## Semantic-pruning gate

Ahrefs output is a raw evidence pool, not a writing list. Before the brief can become `READY FOR DRAFT`, create `keywords-writing-set.csv` and reduce the raw pool by meaning.

Treat keywords as semantic duplicates when they have the same reader intent, require the same answer and belong in the same article section. Word order, singular/plural forms, hyphenation, question wording and close AI/LLM/search variants do not create a new topic by themselves.

For each semantic group:

1. Keep one canonical phrase using this priority: editorial fit, intent fit, natural language, then search demand.
2. Keep a second variant only when it adds terminology the reader genuinely uses or changes the question being answered.
3. Park broader, commercial, vendor, tool-list and optimization queries when they would widen the approved thesis.
4. Map every active phrase to one approved H2 and state whether it may be used exactly or only as a concept.
5. Never add an H2 to accommodate a duplicate or high-volume adjacent term.

The active writing set should normally contain 5-12 phrases and must never exceed 15. This is a ceiling, not a quota: a narrow article may use fewer. Raw keywords remain in `keywords-ahrefs.json` and `keywords-ahrefs.csv`; article drafting may use only the curated writing set and the keyword brief.

## Keyword brief

Save all outputs under `keywords/<slug>/`. The directory contains `keywords-ahrefs.json`, `keywords-ahrefs.csv`, `keywords-writing-set.csv` and `keyword-brief.md`.

The brief must contain:

- country and language;
- collection date and access method;
- seed terms;
- primary keyword;
- secondary clusters;
- question keywords;
- search intent;
- terms deliberately excluded;
- raw-pool size, active-set size and the semantic deduplication decisions;
- one approved H2 and one usage rule for every active phrase;
- how keyword evidence affects the title, headings or examples;
- a statement that volume does not override the editorial thesis.
- the path to the approved topic package.
- whether keyword evidence requires returning to Human Gate 1.

## Selection rules

- Choose a primary keyword that matches the reader job and article answer.
- Keep exactly one primary keyword.
- Select by unique reader meaning, not by the number of spelling variants returned by Ahrefs.
- Do not turn every keyword cluster into an H2.
- Do not add sections solely to capture volume.
- Use keywords naturally in titles and headings only when they preserve human language.
- Separate Google keyword demand from AI prompt demand. Ahrefs search volume is not AI prompt volume.
- Do not draft from `keywords-ahrefs.csv`; draft only from `keywords-writing-set.csv` and `keyword-brief.md`.
- If keyword evidence implies a new H2 or changes the argument, stop and return the structure for human approval.

Official references checked 19 Oct 2026:

- [Ahrefs Keywords Explorer API](https://docs.ahrefs.com/en/api/reference/keywords-explorer)
- [Ahrefs matching terms endpoint](https://docs.ahrefs.com/en/api/reference/keywords-explorer/get-matching-terms)
- [Ahrefs MCP introduction](https://docs.ahrefs.com/en/mcp/docs/introduction)
- [Ahrefs MCP tool categories](https://docs.ahrefs.com/en/mcp/docs/tool-categories)
