# Keyword brief: How AI Search Engines Retrieve and Cite Sources

Refreshed 2026-10-29 for the mechanism-first topic package approved by Evgenia. The 2026-10-21 brief (diagnosis thesis) is preserved in git history; its raw pool stays in `keywords-ahrefs.json` and `keywords-ahrefs.csv`.

## Collection

| Field | Value |
|---|---|
| Keyword status | READY FOR DRAFT — keyword pruning complete |
| Country / language | United States (`us`) / English |
| Search engine | Google |
| Collection date | 2026-10-29 (new calls); 2026-10-21 pool reused for citation and selection phrases |
| Access method | Ahrefs MCP connector in the Claude app (Keywords Explorer overview and matching terms) |
| Approved topic | [Approved topic package](../../topics/how-ai-search-engines-retrieve-and-cite-sources.md) |
| Supporting research | [Research dossier](../../research/how-ai-search-engines-retrieve-and-cite-sources/research-dossier.md) |
| Raw pool, new calls | [keywords-ahrefs-refresh-2026-10-29.csv](keywords-ahrefs-refresh-2026-10-29.csv) (40 relevant rows; 49 non-AI "fan-out" rows excluded as unrelated) |
| Raw pool, 2026-10-21 | [keywords-ahrefs.csv](keywords-ahrefs.csv), [keywords-ahrefs.json](keywords-ahrefs.json) |
| Curated writing set | [keywords-writing-set.csv](keywords-writing-set.csv) |
| Active phrases | 8 |
| Human Gate 1 return required | No |

Calls on 2026-10-29: one overview call for 14 seed strings (11 returned) and one matching-terms call (`match_mode=phrase`, `terms=all`, 100 rows, ordered by volume) for fan-out and "how does … work" seeds.

## Approved editorial thesis

AI search engines assemble answers through the same chain (decide to search, fan out the prompt, retrieve a shortlist from their own pool, select, compose, attach links), but they diverge at retrieval and at how they show links, so a citation in one engine is not the same thing as a citation in another.

## Seed terms

how ai search engines work; how does ai search work; query fan-out / query fan out; how does chatgpt search work; how does chatgpt choose sources; how does google ai mode work; how do ai overviews choose sources; how does ai search choose sources; how does perplexity work; ai search citations; chatgpt sources; how do llms choose sources; retrieval augmented generation search.

Not returned by the overview (no data, not zero): how do ai overviews choose sources, how does ai search choose sources, how do llms choose sources.

## Primary keyword

**how ai search engines work** (100 US / 150 global, KD 60, parent topic "ai search"). It names the article's job: explaining the mechanism. "how does ai search work" (200 US) means the same thing and is used once as a concept variant, not as a second target. The title stays "How AI Search Engines Retrieve and Cite Sources".

## Active writing set and H2 mapping

| Phrase | US / global | KD | H2 | Usage |
|---|---:|---:|---|---|
| how ai search engines work | 100 / 150 | 60 | H2 1 and intro | exact, once |
| query fan-out | 250 / 900 (plus "query fan out" 600 / 2,300) | 27 | H2 2 | exact in heading, defined once |
| how does google ai mode work? | 350 / 350 | n/a | H2 3 | concept |
| how does chatgpt search select and cite sources? | 400 / 400 | n/a | H2 4 | concept |
| ai search citations | 50 / 80 | 8 | H2 5 | exact |
| chatgpt sources | 100 / 300 | 0 | H2 6 | exact |
| where does ai get its information | 900 / 1,200 | 35 | H2 2 (opening) | exact |
| where does chatgpt get its information | 600 / 900 | 3 | H2 2 and H2 5 | exact |

No exact-match quota. The Findrix section (H2 7) gets no keyword. No H2 is added or renamed for keywords.

## Addition 2026-10-29 (Evgenia)

A second overview and a question-form matching call (seeds: chatgpt source, chatgpt sources, chatgpt citations, chatgpt information, chatgpt retrieve, chatgpt search, ai overview sources, ai citations) found demand for the memory-vs-search question. Evgenia added "where does ai get its information" and "where does chatgpt get its information". The two are kept as separate active phrases because the ChatGPT variant names the engine the memory finding (C-028) is about. Part of the reader intent is about training data; H2 2 answers that in one sentence and moves to the search path. Considered and not added: which ai provides citations (400), what are the ai overview sources (350), chatgpt citations (100), what search engine does chatgpt use (70). Parked as action or tool intent: how to rank in chatgpt search, how to increase ai citations, how can i get my website cited in chatgpt search, source trackers, llm citations (commercial). "chatgpt source" (20, KD 71) and "chatgpt retrieve" variants (0) have no usable demand.

## Semantic deduplication

| Meaning | Canonical | Parked variants | Decision |
|---|---|---|---|
| What fan-out is | query fan-out | query fan out, fan out query, fan-out query, what is query fan-out, query fan-out meaning, fan-out queries, engine-specific variants | One definition in H2 2; volumes not summed |
| How AI search works | how ai search engines work | how does ai search work (concept), punctuation variants | One framing in H2 1 |
| How AI Mode works | how does google ai mode work? | without "?", how does ai mode work, how does google ai search work | Concept inside H2 3 |
| How sources are chosen | how does chatgpt search select and cite sources? | how does ai choose sources to cite (concept), ChatGPT choose-sources variants (≤10 or 0) | Answered by the shortlist and research review |
| Citation display | chatgpt sources | — | H2 6 |

## Deliberately excluded intent

| Cluster | Why parked |
|---|---|
| query fan-out seo, content-cluster, tools, simulators, generators, tracking | Optimization and tool intent; the article explains the mechanism, not an action plan (Evgenia, 2026-10-29) |
| how does perplexity work (350) and Perplexity variants | Perplexity excluded from the article |
| Enterprise and Azure AI search | Internal search products, different topic |
| Non-AI "fan-out" (wafer packaging, system design, fiber kits) | Unrelated meaning |
| Tool lists, vendor names, "most cited sources" lists from the 2026-10-21 pool | Outside the approved thesis |

## SERP observations

Only "chatgpt sources" returned SERP features (AI Overview, AI Overview sitelinks, image thumbnails, questions, sitelinks, news). Empty arrays for the other phrases do not prove the absence of AI Overviews. SERP Overview and Content Helper were not used.

## Editorial effect and Human Gate 1

Keyword evidence fits the approved structure; no new H2 and no change to the argument. **Return to Human Gate 1: not required.** "query fan-out" has the most demand of the active set, which supports keeping it as its own H2.

**Volume does not override the editorial thesis. Ahrefs search volume measures Google demand, not AI prompt volume.**

Draft only from `keywords-writing-set.csv` and this brief.
