# Research dossier: How to Fix Incorrect AI Brand Information

## Decision

| Field | Value |
|---|---|
| Article type | Buyer guide / practical playbook |
| Buyer decision | Decide whether monitoring is enough or whether the team needs a controlled correction workflow |
| JTBD | When AI systems repeat wrong facts about my company, I want to know what can actually be corrected and how to verify the change, so I do not waste time editing the wrong surfaces |
| Audience | Marketing or SEO owner at a small B2B team; agencies second |
| Why now | Findrix strategy identifies correction work as the clearest proof of action-based GEO |
| Intended action | Run a baseline, identify the likely source of each error, apply one controlled correction and re-check the same prompts |
| Draft path | Not created until the central claims are approved |
| Notebook ID | Strategy: `41374bc7-9dd6-4357-bc95-22cd39d69b1a`; article research: `7c638df3-b43e-4da2-af49-8eaf19e9a50d` |
| Deep research task | `3d9a69f5-c39e-4140-9ac7-a9e5ff99a5f1` started 2026-10-14 |

## Editorial question

How can a team identify which evidence surface is carrying a wrong brand fact before it edits the wrong page or mistakes discoverability work for a correction?

## Research design

- **Official evidence:** current Google structured-data and recrawling guidance, IndexNow limits, and OpenAI and Perplexity crawler roles.
- **Field evidence:** Findrix customer research on how buyers verify tool outputs and repeat checks.
- **Independent evidence:** prompt-sensitivity and conflicting-evidence RAG research.
- **Counterargument:** one screenshot is a useful alert, but it cannot diagnose the cause or prove that a correction worked.
- **Product evidence:** current Findrix methodology and portable product canon, rechecked before release.

## Research questions

1. What types of incorrect brand information can be observed and recorded reproducibly across AI engines?
2. Which first-party surfaces and structured data are officially supported ways to clarify organization facts?
3. What can re-indexing change, and what does Google explicitly refuse to guarantee?
4. How should a team distinguish a corrected source from normal answer variation?
5. When does a correction require third-party source work rather than a website edit?
6. What proof artifact can Findrix publish without implying causation?

## Source manifest

| ID | Title | Publisher | Type | URL or path | Published | Accessed | Tier | Notebook source ID | Notes |
|---|---|---|---|---|---|---|---|---|---|
| S-001 | Findrix Strategy Brief | Findrix / Tom Wells | internal | `strategy-sources/Findrix-Strategy-Brief.pdf` | 2026-08-05 | 2026-10-14 | 5 | `8350c506-f27a-425e-8916-517327c8bae2` | Strategy and hypotheses, not public evidence |
| S-002 | Findrix GEO Strategy | Findrix / Tom Wells | internal | `strategy-sources/Findrix_GEO_Strategy.pdf` | 2026-08-07 | 2026-10-14 | 5 | `aaa59097-3b91-4cc8-87cc-64f04747483f` | Contains proposed topic and answer-block strategy |
| S-003 | Findrix GEO Competitor Landscape | Findrix | internal | `strategy-sources/Findrix-GEO-Competitor-Landscape.pdf` | 2026-08-05 | 2026-10-14 | 5 | `bc8412fd-c575-4dc3-9260-ca6057692486` | Market evidence; methodology must be checked before publication |
| S-004 | Tom Wells marketing/GEO advice digest | Findrix | internal | `strategy-sources/Tom-Telegram-Advice-Digest.md` | 2026-08-12 | 2026-10-14 | 5 | `851a8a1c-4644-412f-87f1-5a8eb43c742e` | Advice and research leads only |
| S-005 | Findrix Methodology | Findrix | findrix-public | `https://www.findrix.ai/methodology` | v2, Sep 2026 | 2026-10-19 | 1 | ingestion error | Verified directly; one run is described as a screenshot, not a measurement |
| S-006 | Organization Schema Markup | Google Search Central | platform | `https://developers.google.com/search/docs/appearance/structured-data/organization` | live documentation | 2026-10-14 | 2 | `2ebc948d-e979-439b-99db-eb5e2b986125` | Official scope and recommended properties |
| S-007 | General Structured Data Guidelines | Google Search Central | platform | `https://developers.google.com/search/docs/appearance/structured-data/sd-policies` | live documentation | 2026-10-14 | 2 | `392c3f4d-1422-4699-9272-dec235db7e6c` | Explicit no-guarantee language |
| S-008 | Ask Google to Recrawl Your Website | Google Search Central | platform | `https://developers.google.com/search/docs/crawling-indexing/ask-google-to-recrawl` | live documentation | 2026-10-14 | 2 | `c68973cf-6f33-44c1-bd1a-ffa676f1b01a` | Timing and indexing limits |
| S-009 | Overview of OpenAI Crawlers | OpenAI | platform | `https://developers.openai.com/api/docs/bots` | live documentation | 2026-10-14 | 2 | `d30a3118-8511-4713-ae05-a841752ba9fb` | Search, training and user-fetch crawlers are distinct |
| S-010 | Perplexity Crawlers | Perplexity | platform | `https://docs.perplexity.ai/guides/bots` | live documentation | 2026-10-14 | 2 | `cb915975-d479-467e-a68a-0fa1b99b1de0` | Search and user-fetch crawlers are distinct |
| S-011 | IndexNow FAQ | IndexNow | platform | `https://www.indexnow.org/faq` | live documentation | 2026-10-14 | 2 | `bd66bded-5781-494a-9461-46000d406653` | Notification scope and no indexing guarantee |
| S-012 | How to write a Findrix article | Findrix | internal | `SMM/articles/01_article-writing-guide.md` | 2026-10-01 | 2026-10-14 | 5 | `fb55de41-d3a4-45f2-9b0e-6353d9bcb3c3` | Product behavior and article rules; public product claims need live confirmation |
| S-013 | Retrieval-Augmented Generation with Conflicting Evidence | Shiri et al. | study | `https://arxiv.org/abs/2504.13079` | 2025 | 2026-10-19 | 3 | `a1933bc6-35cc-4708-950b-901e60efea2e` | Experimental RAG evidence; supports conflict risk, not attribution to a specific commercial engine |
| S-014 | POSIX: A Prompt Sensitivity Index for Large Language Models | EMNLP Findings | study | `https://aclanthology.org/2024.findings-emnlp.852/` | 2024 | 2026-10-19 | 3 | `d56bd929-8aeb-4826-91ae-ed664e467ea3` | Supports prompt sensitivity; does not define a commercial monitoring threshold |
| S-015 | Findrix audience canon | Findrix customer research | internal | `SMM/articles/canon/audience-canon.md` | snapshot 2026-10-19 | 2026-10-19 | 5 | not uploaded | Primary buyer evidence retained locally; publication permission not assumed |

## Evidence ledger

| Claim ID | Claim | Kind | Source | Exact support | Checked | Expires | Status | Intended use | Limitation |
|---|---|---|---|---|---|---|---|---|---|
| C-001 | Incorrect AI brand information is a priority article topic in the Findrix strategy | fact | S-002 | Topic list includes “How to fix incorrect AI brand information” | 2026-10-14 | stable | approved | Internal rationale | Does not prove the buyer problem or remediation mechanism |
| C-002 | Findrix strategy positions correction count as a proposed proof artifact | fact | S-001 | Strategy names a count of corrected facts as a proof artifact | 2026-10-14 | stable | approved | Research framing | Proposed internal artifact; no public count approved yet |
| C-003 | A website edit causes an AI answer to update | interpretation | S-006, S-008 | Official sources provide no causal guarantee for AI answers | 2026-10-14 | stable | rejected | Central mechanism | Article must describe a testable workflow, not a promised outcome |
| C-004 | Organization structured data directly fixes AI hallucinations | interpretation | S-006, S-007 | Google says markup helps understanding and disambiguation but does not guarantee search presentation | 2026-10-14 | stable | rejected | Correction options | Narrow to what Google explicitly documents |
| C-005 | A recrawl request controls how quickly an AI answer updates | interpretation | S-008 | Google says crawling may take days to weeks and inclusion is not guaranteed | 2026-10-14 | stable | rejected | Timeline section | No engine-update SLA may be stated |
| C-006 | Organization markup can help Google understand administrative details and disambiguate an organization | fact | S-006 | Google Organization documentation, opening section | 2026-10-14 | 2026-10-28 | approved | First-party correction surface | Does not prove correction of generated answers |
| C-007 | Google has no required Organization properties and recommends relevant properties | fact | S-006 | Google Organization property definitions | 2026-10-14 | 2026-10-28 | approved | Implementation checklist | Relevance depends on organization type |
| C-008 | Correct structured data does not guarantee a rich result | fact | S-007 | General guidelines: Google does not guarantee display even when markup is correct | 2026-10-14 | 2026-10-28 | approved | Limits | Rich results are not AI answers |
| C-009 | Google recrawling can take days to weeks | fact | S-008 | “Crawling can take anywhere from a few days to a few weeks” | 2026-10-14 | 2026-10-28 | approved | Notification step | Crawl timing is not answer-update timing |
| C-010 | A Google crawl request does not guarantee immediate inclusion or inclusion at all | fact | S-008 | Explicit no-guarantee statement in recrawl documentation | 2026-10-14 | 2026-10-28 | approved | Limits | Applies to Google Search indexing |
| C-011 | OpenAI uses OAI-SearchBot for ChatGPT search visibility and GPTBot for potential training use | fact | S-009 | OpenAI crawler table | 2026-10-14 | 2026-10-28 | approved | Crawler diagnosis | Access does not guarantee accurate answers |
| C-012 | ChatGPT-User handles user-initiated fetches and is not used to determine Search appearance | fact | S-009 | OpenAI ChatGPT-User section | 2026-10-14 | 2026-10-28 | approved | Crawler diagnosis | User fetches may not follow robots.txt |
| C-013 | PerplexityBot surfaces and links sites in search and is not a foundation-model training crawler | fact | S-010 | PerplexityBot section | 2026-10-14 | 2026-10-28 | approved | Crawler diagnosis | Access does not guarantee a citation |
| C-014 | Perplexity-User performs user-requested page visits and is separate from background crawling | fact | S-010 | Perplexity-User section | 2026-10-14 | 2026-10-28 | approved | Crawler diagnosis | User fetches generally ignore robots.txt |
| C-015 | IndexNow notifies participating engines about recent URL changes but each engine decides whether to index | fact | S-011 | IndexNow FAQ, indexing and URL submission sections | 2026-10-14 | 2026-10-28 | approved | Notification step | It does not update AI answers directly |
| C-016 | Findrix methodology keeps engines separate, uses an approved fixed question set and reports ranges | product | S-005 | Live methodology page title and description | 2026-10-14 | 2026-10-28 | approved | Verification protocol | Full page should be rechecked before publication |
| C-017 | Findrix drafts a correction and a person reviews and publishes it | product | S-012 | Guide §9 product behavior rule | 2026-10-14 | 2026-10-28 | approved | Findrix disclosure | Confirm against live product page before publication |
| C-018 | Each URL submitted through IndexNow counts toward the site's crawl quota | fact | S-011 | IndexNow FAQ, crawl quota question | 2026-10-14 | 2026-10-28 | approved | Notification limits | Quota policy may change |
| C-019 | Repeated Google recrawl requests for the same URL do not make crawling faster | fact | S-008 | Google recrawl documentation, URL Inspection guidance | 2026-10-14 | 2026-10-28 | approved | Notification limits | Applies to Google recrawl requests |
| C-020 | Minor intent-preserving prompt changes can produce divergent LLM outputs | measurement | S-014 | POSIX abstract and experiments report sensitivity to wording and template variation | 2026-10-19 | stable | approved | Verification design | Study tasks are not commercial brand-monitoring prompts |
| C-021 | Conflicting and noisy retrieved evidence remains difficult for evaluated RAG systems | measurement | S-013 | RAMDocs evaluation shows a substantial gap for RAG baselines under ambiguity, misinformation and noise | 2026-10-19 | stable | approved | Source-consistency rationale | Does not identify the source used by a proprietary engine |
| C-022 | Findrix treats one run as a screenshot rather than a measurement | product | S-005 | Live methodology page, “Same question, different answer” section | 2026-10-19 | on version change | approved | Verification protocol | Findrix methodology, not a universal statistical standard |
| C-023 | Buyer research repeatedly shows that teams re-check tool outputs rather than accepting one report | measurement | S-015 | Audience canon: 14 of 15 respondents rechecked data through another tool, their own AI, a human or live results | 2026-10-19 | stable | approved | Buyer reality | Internal only unless publication permission is confirmed |

## Contradictions

| ID | Claims or sources in conflict | Resolution | Article treatment |
|---|---|---|---|
| X-001 | Strategy language implies that corrections can be “deployed”; product rules say Findrix drafts changes and a person publishes them | Use the product canon and public site as authority | Describe a human-reviewed correction workflow, never automatic deployment |
| X-002 | NotebookLM suggested few-shot prompts to reduce sensitivity; the article measures natural buyer questions | Freeze the exact approved buyer question and repeat it instead of changing the test | Do not add exemplars or optimized wording between baseline and recheck |

## Real-material inventory

| Artifact ID | Artifact | Source | What it shows | Publication permission | Intended use |
|---|---|---|---|---|---|
| A-001 | Customer-research pattern: 14 of 15 respondents independently rechecked tool outputs | S-015 | Buyers do not trust a single uninspectable result; verification is part of the job | internal only | Research design and Step 5 rationale |
| A-002 | Live Findrix methodology page | S-005 | A product implementation of fixed questions, repeated runs and separate engine treatment | approved | Final product section |
| A-003 | Salesforce integration walkthrough | Author decision model | One error moving through diagnosis, surface selection, correction and recheck | approved only as clearly illustrative | Running example across the article |
| A-004 | Surface-based diagnostic table | Synthesis of S-006–S-011, C-006–C-015 | Different evidence surfaces require different actions | approved | Main practical artifact in Step 3 |

## Research memo

### What the sources agree on

- Structured data, recrawling and crawler access influence discoverability or machine understanding; none guarantees a generated answer change.
- Search, training and user-initiated crawlers have different purposes and controls.
- A before/after comparison must keep the test stable because model outputs are sensitive to prompt changes and repeated runs can vary.

### What they disagree on or cannot establish

- No source provides a deterministic way to trace an uncited answer to one page.
- No source provides a universal number of runs or a universal success threshold.
- The RAG research supports the danger of conflicting evidence but cannot reveal how a proprietary engine resolves a specific brand fact.

### What surprised us

- The most useful first action is not “improve the site”; it is to classify the surface carrying the fact.
- A crawler-access fix aimed at training can leave search discovery unchanged because the user agents are separate.
- Improving the prompt between baseline and recheck can make the answer look better while invalidating the comparison.

### Common reader mistakes

- Treating one screenshot as a reproducible factual error.
- Adding schema before correcting visible contradictory text.
- Repeatedly requesting recrawling as if it were an answer-update button.
- Editing first-party pages while leaving a cited third-party source untouched.

### Priority rule

Fix the surface carrying the wrong fact, then make that corrected surface discoverable, then repeat the unchanged test. Do not reverse this order.

### Remaining unknowns

- Which source, if any, caused an uncited answer in a proprietary engine.
- How long any specific engine will take to reflect a corrected source.
- Whether the illustrative Salesforce scenario can be replaced with a public customer case before release.

## Non-obvious findings

| Finding ID | Finding | Support | Action consequence |
|---|---|---|---|
| F-001 | The same wrong answer can require six different interventions depending on the evidence surface. | C-006–C-015, A-004 | Classify the surface before choosing the fix. |
| F-002 | Discoverability work is downstream of factual consistency, not a substitute for it. | C-004–C-010 | Correct visible content first; use schema and recrawling only after the fact is aligned. |
| F-003 | Conflicting evidence makes “we fixed the canonical page” an incomplete success criterion. | C-021, A-004 | Search for contradictory first-party and cited third-party surfaces before rechecking. |
| F-004 | Changing prompt wording between baseline and recheck can manufacture apparent improvement. | C-020, C-022 | Freeze the exact question set and keep engines separate. |
| F-005 | Crawler access is role-specific: training access, search discovery and user fetches are not one switch. | C-011–C-014 | Diagnose the exact crawler and access layer before changing robots or WAF rules. |

## Editorial thesis

You cannot correct an AI answer directly: isolate a reproducible factual error, identify the surface carrying it, correct that surface, make the correction discoverable and repeat the unchanged test before claiming improvement.

## Argument map

| Section | Buyer question | Conclusion | Approved claim IDs | Practical value |
|---|---|---|---|---|
| Opening | What counts as incorrect AI brand information? | Record a reproducible factual mismatch before choosing a fix | C-020, C-022, C-023 | Error taxonomy |
| Diagnosis | Where did the wrong fact come from? | Separate first-party facts, cited third-party pages and crawler access | C-011, C-012, C-013, C-014, C-021 | Source-tracing procedure |
| Correction | What can we change? | Correct the authoritative surface and use markup for clarity, without promising an AI update | C-006, C-007, C-008 | Decision table by error source |
| Notification | How do we surface the change? | Request recrawling or notify participating engines, with no SLA | C-009, C-010, C-015 | Notification checklist |
| Measurement | How will we know it changed? | Re-run the same questions by engine without changing the test | C-016, C-020, C-022 | Before/after protocol |
| Limits | What cannot be promised? | No documented control guarantees that a generated answer changes | C-003, C-004, C-005 | Safe expectations |

## Exclusions

- Claims deliberately left out: any correction count or preference-score movement not yet public and approved.
- Sources used only for discovery: the four internal strategy documents above.
- Do not cite NotebookLM as a source.

## Gate

- [x] Every factual sentence can be mapped to an approved claim.
- [x] Every number has exact support and a checked date.
- [x] Volatile claims remain inside their freshness window.
- [x] Primary sources replace discovery sources where available.
- [x] Contradictions are resolved or disclosed.
- [x] Interpretations are labelled and calibrated.
- [ ] Product owner reviewed Findrix behavior claims.
- [ ] Competitor descriptions pass the fairness test.
