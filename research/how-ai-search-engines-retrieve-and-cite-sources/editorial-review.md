# Editorial review: How AI Search Engines Retrieve and Cite Sources

## Review metadata

| Field | Value |
|---|---|
| Editorial status | APPROVED |
| Working copy | Google Doc 1cvCY_7aEGwLohmZP1NWzj9UpmaQDuAsi2PVFqugE8eM (canonical text from 2026-10-29); local `drafts/how-ai-search-engines-retrieve-and-cite-sources.md` lags behind it |
| Public body characters | ~16,700 without captions, ~17,500 with captions (Gate 1 exception: up to 20,000) |
| Human reviewer | Evgenia |
| Review date | 2026-10-29 |
| Final local path | `final/how-ai-search-engines-retrieve-and-cite-sources.md` |
| Notion page URL | not mirrored |
| Published URL | https://www.findrix.ai/blog/how-ai-search-engines-retrieve-and-cite-sources (2026-10-29) |

## Fact-check 2026-10-29

Checked against the paper texts on arXiv (2610.15033 HTML, 2601.16858 v2 HTML, 2311.09735 abstract), S-015 Radar file, S-031 Product Features rev 48 and the dossier.

### Confirmed

- Radar: 38,400 questions, 39 niches, AU and US, 14–19 Oct 2026, one run; 95% of URLs in one engine, 0.8% in all three; 24.6 / 3.7 / 5.2 URLs per answer; ~65% of ChatGPT URLs only in the Sources panel; 99.9 / 95 / 87% answers with a link; own sites 6–9%; top 10 domains 37%; ~400 domains per niche and engine (median 408), half cited once (51%); ghost citations ~1 in 8, ChatGPT 9% vs AI Mode 18% and Gemini 19%, mapping caveat kept.
- Chen and Koudas 2610.15033: 158,099 answers, two 90-day collections; 2.7% same-day query overlap; 10.8× odds for pages returned by several searches; 26 consulted / 3 cited; 22,315 cited URLs all retrieved; 97% absent from Google top 50, 99% from Bing top 30; 43.8 / 12.2 / 3.5% by rank; rank 26.8%, rank + content 32.5% (article 27% / 33%); retrieval 32% vs page features 2.8%; 40% / 14% ChatGPT and 47% / 29% Gemini carry-over; ~10% day-to-day chance; FAQ +18.1% across sites, not significant within sites; links +33.7% (Gemini) vs +3.7% (ChatGPT) per SD, measured after citations; meaning rho 0.20 vs BM25 0.08; brand in queries 67% vs 11%; 47% of citations from websites named without search; prior 2–16% (ChatGPT) vs 60–96% (Gemini) in the small-vendor market; brand-name experiments reorder rankings.
- 2601.16858: Jaccard domain overlap with Google top 10 on 1,000 ranking queries 4.0% (GPT-4o) to 15.2% (Perplexity Sonar Pro).
- Aggarwal et al.: visibility up to 40%.
- Findrix (S-031 rev 48): Site Check 29 checks incl. AI crawler access; Query fan-out live in Your Prompts, Owned sources and AI Source Map; AI Source Map; Ghost citations; Fact checker against confirmed facts.

### Required changes

1. Placement table, rows AI Mode and Gemini: "mostly in or next to the answer" / "mostly in the answer" have no data in S-015 (C-018 note, X-006). Replace with measured facts only or obtain the split from Radar.
2. Replay-study scope: the study ran ChatGPT through the API (GPT-5.4 nano with the web search tool) and Gemini 3.1 Flash Lite with Google Search grounding. Say so once where the study is introduced; findings are about these API models, not the consumer ChatGPT app.
3. "1.6 times as likely to be cited at the same rank": the paper reports 1.60 times the odds. Write "had 1.6 times the odds of being cited at the same rank".
4. "46% of its brand mentions had no cited page naming that brand": the paper scopes this to mentions of brands the question did not name. Add the scope.

Applied in the Google Doc on 2026-10-29: (1) AI Mode and Gemini placement cells now read "not measured separately"; (2) API scope sentence added after the study introduction; (3) odds wording; (4) 46% scope.

### Optional improvements

- Sources entry for 2601.16858: use the paper title "Navigating the Shift: A Comparative Analysis of Web Search and Generative AI Response Generation (EDBT/ICDT 2026 Workshops)".
- Links per SD: "per step up in referring sites" → "for each standard-deviation increase in linking websites" or keep plain wording.
- Writing-set phrases not used: "how does google ai mode work", "how does chatgpt search select and cite sources". Can be added as natural questions in the Retrieval and Selection sections.
- "Sites that block OAI-SearchBot do not appear in ChatGPT search answers": OpenAI notes they can still appear as navigational links.
- Product-owner confirmation of P-06a (Query fan-out live) before release.

## Human decision

Required changes: applied 2026-10-29 (see Fact-check).

Optional improvements: not applied.

Editorial status: APPROVED — Evgenia, 2026-10-29

## Topic Notion publishing verification

- Attempt date: 2026-10-21.
- Artifact: approved topic `topics/how-ai-search-engines-retrieve-and-cite-sources.md`.
- Required parent: `Findrix Articles`, page ID `3fe6adb77884806b926ac23225bcc019`.
- Configuration check: `NOTION_ARTICLES_PARENT_PAGE_URL` matches the required parent ID.
- Verification status: BLOCKED — official Notion MCP returned `404 object_not_found` for the required parent; workspace search for `Findrix Articles` returned no results. Exact-title, slug and `TOPIC -` searches scoped to the parent failed because the parent was unavailable.
- Resulting Notion URL: none; no page was created or overwritten. Title, headings, tables and final APPROVED status could not be verified in Notion.
- Recovery: make the required parent accessible to the connected official Notion MCP account in the correct workspace, then repeat parent and duplicate checks before publishing.

### Superseding publication result — 2026-10-21

- The required parent was confirmed as `Findrix Articles`, page ID `3fe6adb77884806b926ac23225bcc019`.
- Exact-title and exact-slug duplicate searches under that parent returned no match before creation.
- Resulting Notion URL: https://app.notion.com/p/4006adb778848179957bd07896240d33
- Read-back verification: title, parent, all 11 H2 headings, all 3 Markdown tables, and final `Outline status: APPROVED` confirmed.
- Verification status: VERIFIED — all mojibake sequences were corrected in the existing Notion page and a complete read-back found no remaining malformed Unicode punctuation.

## Draft review for Human Gate 2

### Review metadata

| Field | Value |
|---|---|
| Editorial status | DRAFT |
| Draft path | `drafts/how-ai-search-engines-retrieve-and-cite-sources.md` |
| Public body characters | 10,891 including spaces |
| Human reviewer | Pending |
| Review date | Pending |
| Final local path | Pending approval |
| Notion page URL | https://app.notion.com/p/4006adb778848185a502faf6d433f4af |

### Thesis and logic

- [x] The article delivers the approved thesis.
- [x] Each section changes the reader's understanding or action.
- [x] The sequence moves from diagnosis to intervention and retesting.
- [x] The diagnostic and source-role decisions receive the most space.
- [x] The ending gives one specific starting action instead of restating the thesis.

### Depth and human material

- [x] The five approved non-obvious findings remain visible.
- [x] The article uses the three approved examples only.
- [x] The diagnostic table, source-role matrix and audit sheet carry the practical claims.
- [x] Hypothetical scenarios are used as decision examples, not evidence.
- [x] No invented performance numbers appear.

### Prose

- [x] Section lengths vary according to importance.
- [x] Repeated conclusions and generic transitions were removed.
- [x] The opening uses the approved CRM integration scenario.
- [x] The prose avoids the banned template constructions and hype language.

### Findrix

- [x] Findrix appears only after the manual workflow.
- [x] The product section describes the local job, objects and output.
- [ ] Product owner must confirm the Findrix behavior language before release.
- [x] The article remains useful without buying Findrix.

### Keywords and evidence

- [x] The primary phrase `ai search citations` matches the article's intent.
- [x] All seven active phrases are used exactly or conceptually under their approved H2.
- [x] No parked keyword created a new section.
- [x] Factual statements map to approved dossier claims C-001 through C-010.
- [x] Public links point only to official platforms and independent research.
- [x] No outbound link points to a blocked competitor-owned domain.

### Human decision

Required changes:

- Product owner review of the Findrix capability paragraph.
- Human review of argument, voice and factual interpretation.

Optional improvements:

- Tighten any section the reviewer finds repetitive without removing the diagnostic table or source-role matrix.

Editorial status: DRAFT
