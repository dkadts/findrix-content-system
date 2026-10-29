# Research dossier: How AI Search Engines Retrieve and Cite Sources — and What Brands Can Actually Influence

## Decision

| Field | Value |
|---|---|
| Article type | Evidence-led practical guide |
| Reader problem | A marketer sees competitors cited while their brand is missing, but cannot tell whether the failure is access, retrieval, evidence fit or source credibility, so the team publishes generic content instead of fixing the failed stage. |
| Buyer decision | Which surface should the team change first: technical access, an owned page, or third-party corroboration? |
| JTBD | Diagnose why a brand or page is absent from cited AI answers and choose the smallest defensible intervention. |
| Audience | B2B marketing, content and SEO leaders responsible for AI visibility |
| Why now | AI engines expose citations, but their retrieval and citation behavior differs by engine, query and interface; conventional rank-based reasoning does not fully explain the result. |
| Intended action | Build a query-level source map, classify the failed stage, fix the correct evidence surface and retest the same question set. |
| Draft path | `drafts/how-ai-search-engines-retrieve-and-cite-sources.md` after Human Gate 1 |
| Notebook ID | `7a58801e-4e0b-493a-9593-2fa00b0c3247` (historical example; access is account-specific) |

## Editorial question

What observable evidence tells a brand whether an AI citation gap is caused by inaccessible pages, weak query-to-page fit, the wrong source role, or the engine's own source selection — and which of those conditions can the brand actually change?

## Research design

| Evidence role | What we need | Why it could change the answer | Planned source |
|---|---|---|---|
| Platform truth | How search, indexing, query fan-out, crawlers and citations are described by engines | Separates documented controls from GEO speculation | OpenAI, Google, Perplexity and Bing official documentation |
| Real behavior | Evidence that retrieval, citation and answer support are different outcomes | Prevents citation count from becoming the only success metric | Independent generative-search measurement papers |
| Buyer reality | A decision tree for access vs owned evidence vs external corroboration | Converts research into the next action | Three practical claim scenarios |
| Independent check | Limits of citation faithfulness and observational GEO studies | Prevents causal promises | Stanford CRFM paper and study limitation sections |
| Findrix behavior | Which stages Findrix can observe, audit and retest | Keeps product claims specific | Internal product canon and methodology |
| Counterevidence | Evidence against special markup, one-format fixes and deterministic citation claims | Removes common but weak recommendations | Google guidance and recent observational research |

## Research questions

1. Which stages between a published page and a cited answer are observable to a brand?
2. Which controls affect eligibility, and which do not guarantee selection?
3. When should an owned source carry the claim, and when is independent corroboration required?
4. How should a marketer distinguish a citation from actual support for an answer claim?
5. What retest can show directional improvement without claiming deterministic causality?

## Source manifest

| ID | Title | Publisher | Type | URL or path | Published | Accessed | Tier | Notebook source ID | Notes |
|---|---|---|---|---|---|---|---|---|---|
| S-001 | Overview of OpenAI Crawlers | OpenAI | Official documentation | https://developers.openai.com/api/docs/bots | Live | 2026-10-21 | 1 | `4c2aa44e-583d-40f5-a8e5-a8444b4454f4` | Distinguishes OAI-SearchBot, GPTBot and ChatGPT-User. |
| S-002 | Searching the web with ChatGPT | OpenAI | Official help | https://help.openai.com/en/articles/9237897-chatgpt-search | Live | 2026-10-21 | 1 | import error | Directly verified outside NotebookLM. |
| S-003 | Optimizing your website for generative AI features on Google Search | Google Search Central | Official documentation | https://developers.google.com/search/docs/fundamentals/ai-optimization-guide | Live | 2026-10-21 | 1 | `97921f91-cd2a-4752-a999-ee133ce99f2c` | Documents RAG, core Search systems and query fan-out. |
| S-004 | AI features and your website | Google Search Central | Official documentation | https://developers.google.com/search/docs/appearance/ai-features | Live | 2026-10-21 | 1 | `19032d0e-a915-47cb-bb1b-26cd2386aecd` | Eligibility, controls and no special AI markup requirement. |
| S-005 | Perplexity Crawlers | Perplexity | Official documentation | https://docs.perplexity.ai/docs/resources/perplexity-crawlers | Live | 2026-10-21 | 1 | `3b51656c-d35a-459e-bba7-bb17cfdd09c5` | Distinguishes PerplexityBot from Perplexity-User. |
| S-006 | What is Pro Search? | Perplexity | Official help | https://www.perplexity.ai/help-center/en/articles/10352903-what-is-pro-search | 2026-07-21 update | 2026-10-21 | 1 | `a451951a-d467-4d7a-b127-94b3a8dc49a3` | Describes multiple searches, synthesis and direct source links. |
| S-007 | Introducing AI Performance in Bing Webmaster Tools Public Preview | Microsoft Bing | Official product documentation | https://blogs.bing.com/webmaster/2026/2/Introducing-AI-Performance-in-Bing-Webmaster-Tools-Public-Preview/ | 2026-02-10 | 2026-10-21 | 1 | `9df7268b-5276-4f84-86a2-27fa84fa0018` | Separates citation counts, cited pages and grounding-query samples. |
| S-008 | Evaluating Verifiability in Generative Search Engines | Stanford CRFM / arXiv | Peer-reviewed research preprint | https://arxiv.org/abs/2304.09848 | 2023-04-19 | 2026-10-21 | 2 | `0a7d8ae3-302c-411c-80be-2b3c23b29bdf` | Historic system audit; supports the distinction between citation presence and support, not current platform rates. |
| S-009 | What Drives AI Citations? Content, Retrieval and Model Knowledge in GEO | arXiv | 2026 preprint | https://arxiv.org/abs/2610.15033 | 2026-10-10 | 2026-10-21 | 2 | `1f56640d-efab-447e-9c90-9198c5223322` | Useful current evidence on retrieval and query-page match; English-US/API and observational limits. Treat as internal research unless competitor-link review clears it. |
| S-010 | From Citation Selection to Citation Absorption | arXiv | Pre-submission measurement draft | https://arxiv.org/abs/2604.25707 | 2026-04-28 | 2026-10-21 | 3 | `33cbdf11-9457-4e7a-ba9a-2fe70db33d66` | Framework and hypothesis generator only; no causal prescriptions. |
| S-011 | Findrix product core description | Findrix | Internal canonical source | `canon/product-core-description.md` | 2026-09-28 collection | 2026-10-21 | 1 internal | not uploaded | Product capabilities and public-claim restrictions. |
| S-012 | Findrix product methodology | Findrix | Internal canonical source | `canon/product-methodology.md` | Current internal canon | 2026-10-21 | 1 internal | not uploaded | Measurement and repeated-testing constraints. |

## Real-material inventory

| Artifact ID | Artifact | Source | What it shows | Publication permission | Intended use |
|---|---|---|---|---|---|
| A-001 | Crawler-control comparison: OpenAI, Google and Perplexity | S-001, S-004, S-005 | Search discovery, training and user-initiated fetching are not the same control | Yes, paraphrased | Diagnostic table under the retrieval pipeline |
| A-002 | Three-claim source-role matrix | S-001–S-010 plus editorial synthesis | Product facts, category evidence and comparative judgments need different source surfaces | Yes; label as decision framework | Main practical element |
| A-003 | Query-level citation audit sheet | S-002, S-007, S-008, S-012 | A source URL, cited claim and support check must be recorded separately | Yes; original framework | Measurement section |

## Evidence ledger

| Claim ID | Claim | Kind | Source | Exact support | Checked | Expires | Status | Intended use | Limitation |
|---|---|---|---|---|---|---|---|---|---|
| C-001 | Google says its generative Search features retrieve current pages from the Search index and may issue multiple related queries through query fan-out. | documented mechanism | S-003, S-004 | Google documentation explicitly describes RAG over the core Search index and query fan-out. | 2026-10-21 | 2027-01-21 | approved | Explain why one buyer question can create several source pools. | Google-specific; implementation can change. |
| C-002 | A page must be indexed and snippet-eligible to be eligible as a supporting link in Google AI features, but eligibility does not guarantee crawl, index or serving. | documented eligibility | S-004 | Technical requirements and non-guarantee appear together in official guidance. | 2026-10-21 | 2027-01-21 | approved | Separate access from selection. | Google-specific. |
| C-003 | Google says no special schema.org type, AI text file or special machine-readable file is required for AI Overviews or AI Mode. | counterclaim | S-004 | Official page states there are no additional technical requirements or special schema. | 2026-10-21 | 2027-01-21 | approved | Reject markup-as-shortcut advice. | Structured data can still support ordinary Search understanding when it matches visible text. |
| C-004 | OpenAI exposes separate controls for ChatGPT search discovery, model-training crawling and some user-initiated visits. | documented control | S-001 | OAI-SearchBot, GPTBot and ChatGPT-User have separate descriptions and controls. | 2026-10-21 | 2027-01-21 | approved | Show why allowing a training bot is not the same as search eligibility. | Does not reveal source-ranking logic. |
| C-005 | Perplexity also separates automated search crawling from some user-requested fetching. | documented control | S-005 | PerplexityBot surfaces links in search; Perplexity-User can visit pages in response to a user request. | 2026-10-21 | 2027-01-21 | approved | Reinforce engine-specific access audit. | User fetch behavior and robots handling differ. |
| C-006 | Bing's publisher reporting treats citation count, cited URLs and grounding-query phrases as different observations and says citation activity does not indicate ranking or page importance. | documented metric meaning | S-007 | Metric definitions explicitly limit interpretation. | 2026-10-21 | 2027-01-21 | approved | Define what citation monitoring can and cannot prove. | Preview product; data is sampled and Microsoft-specific. |
| C-007 | A visible citation is not proof that every answer claim is supported by that source. | independent research | S-008 | Human audit defines citation recall and precision and found mismatches in evaluated 2023 systems. | 2026-10-21 | none | approved with limit | Require claim-level source checking. | Historic platforms and rates must not be presented as current performance. |
| C-008 | A current 2026 preprint found query-page semantic match remained associated with citation within websites, while retrieval explained more variation than the tested page features for ChatGPT. | observational finding | S-009 | Within-website comparisons and API replay reported in the paper. | 2026-10-21 | 2027-01-21 | internal support | Support diagnosis before generic formatting changes. | Association, API replay, English US questions, changing engines; do not turn into a universal causal rule. |
| C-009 | Selection into a citation list and contribution to the answer are useful separate measurement concepts. | conceptual framework | S-008, S-010 | One study evaluates source support; the other separates selection and a constructed absorption proxy. | 2026-10-21 | 2027-01-21 | approved as framework | Build the article's three-stage model. | “Absorption” is not directly observable model attention. |
| C-010 | Findrix can audit deterministic site-access conditions, monitor brand mentions and citations across a fixed question set, prepare fixes and rerun the same set to check change. | product capability | S-011, S-012 | Internal product canon. | 2026-10-21 | 2027-01-21 | pending product-owner review | Product section after the manual workflow. | Do not claim deterministic citation gains or automatic deployment. |

## Contradictions

| ID | Claims or sources in conflict | Resolution | Article treatment |
|---|---|---|---|
| X-001 | Platform guidance offers eligibility controls; commercial GEO advice often presents them as ranking levers. | Eligibility is necessary in some systems but not sufficient for citation. | Use “can make eligible/discoverable,” never “will earn a citation.” |
| X-002 | Structured data is often promoted as an AI citation tactic; Google says no special schema is required, while observational studies cannot isolate a within-site citation effect. | Keep schema as a consistency and Search-understanding tool, not a citation shortcut. | Mention only inside technical eligibility and visible-fact consistency. |
| X-003 | Citation count looks like source influence; research separates appearance from actual claim support or answer contribution. | Track source presence and claim support separately. | Make the citation audit sheet a central artifact. |
| X-004 | Owned pages are authoritative for product facts but self-interested for comparative superiority. | Assign the claim to the source role capable of carrying it. | Use the source-role matrix rather than “get more backlinks.” |

## Research memo

### What sources agree on

- AI search answers can retrieve several sources and present links, but retrieval and presentation are platform-dependent.
- Technical access and index eligibility are prerequisites, not citation guarantees.
- Query context changes which supporting pages are considered.
- A citation should be inspected, not treated as proof by itself.

### What sources disagree on

- Platforms expose different crawler and user-fetch controls; there is no single universal “AI bot” setting.
- Studies use different units: citation appearance, source influence proxies or sentence support. Their metrics should not be merged.
- Observational content-feature findings are unstable across websites, engines and study designs.

### What surprised us

- Blocking a training crawler can coexist with allowing a separate search crawler; training access and search visibility are not the same decision.
- A page can be technically eligible yet absent because the engine rewrites the question into subqueries the page does not answer.
- A cited URL can be a weak reference while another source supplies the substantive evidence; counting links alone misses this.

### Common mistake or failed assumption

- Treating “make the page AI-friendly” as one task. It hides four different failures: inaccessible, not retrieved, wrong source role, or cited without supporting the claim.

### Priority rule

- Diagnose the earliest failed stage first: access before retrieval fit, retrieval fit before source-role expansion, and source presence before answer-support quality.

### What remains unknown

- The exact ranking and source-selection functions of commercial engines.
- Whether a specific page change will cause a citation change on a live engine.
- How stable the recent 2026 retrieval findings remain across languages, markets and future model versions.
- Parametric model memory may help explain uncited brand mentions, but it is not treated as a stage in the live citation path.

## Non-obvious findings

| Finding ID | Finding | Supporting claim or artifact IDs | Why it changes reader action |
|---|---|---|---|
| F-001 | “Not cited” is not one problem; it can fail at access, retrieval, source-role fit or answer support. | C-001–C-009, A-001 | The team stops applying the same content rewrite to every visibility gap. |
| F-002 | Bot access must be audited by use case, not by a generic allow/block decision. | C-004, C-005, A-001 | The team checks the search crawler that affects discoverability instead of changing an unrelated training control. |
| F-003 | The right source depends on the claim: owned pages establish product truth, while comparative judgments need independent corroboration. | X-004, A-002 | The team fixes the evidence surface, not merely the wording of one article. |
| F-004 | Citation presence and citation quality are separate outcomes. | C-006, C-007, C-009, A-003 | Reporting includes whether the linked source actually supports the answer claim. |
| F-005 | Query-to-page fit is more actionable than generic “AI formatting,” but it remains a probability lever, not a guarantee. | C-001, C-003, C-008 | Content is built around real buyer subquestions and evidence units rather than cosmetic FAQ/schema changes. |

## Editorial thesis

Brands cannot choose the citation directly; they can improve the odds by diagnosing the earliest failed stage, placing each claim on the source surface qualified to carry it, and retesting whether the same buyer questions retrieve and accurately use that evidence.

## Argument map

| Section question | Conclusion | Approved claim IDs | Real artifact | Practical value |
|---|---|---|---|---|
| Why is “get more AI citations” a weak brief? | A missing citation can represent several different failures. | C-001, C-002, C-007, C-009 | Opening integration example | Reframes the task as diagnosis. |
| What happens between publication and a cited answer? | Eligibility, retrieval/selection and answer support are distinct stages. | C-001–C-009 | A-001 | Gives the reader a usable mental model. |
| Where is the brand actually losing? | Inspect access, retrieved source set, source role and claim support in order. | C-002, C-004–C-009 | Diagnostic decision table | Produces the next action. |
| Which source should carry the fact? | Match product facts, category evidence and comparative judgments to different source roles. | C-007–C-009 | A-002 | Prevents first-party and third-party content from doing the wrong job. |
| What can the brand influence? | Access, explicitness, consistency, query fit and corroboration are influenceable; exact source choice is not. | C-001–C-008 | Three examples | Creates realistic scope. |
| How do we know the intervention worked? | Repeat the same question set and inspect source presence and support separately. | C-006, C-007, C-010 | A-003 | Avoids one-screenshot conclusions. |
| How does Findrix operationalize this? | Findrix turns repeated diagnosis, fixes and retesting into a managed loop. | C-010 | Product workflow | Introduces the tool after the manual method. |

## Exclusions

- Claims deliberately left out: hidden ranking-factor lists, guaranteed citation tactics, universal source-authority weights, causal uplift percentages.
- Sources used only for discovery: S-009 and S-010 unless editorial and competitor-link review clear them for public linking.
- Topics outside article scope: model training optimization, prompt injection, classic backlink campaigns, full technical SEO audit, AI Share of Voice methodology.

## Gate

- [x] The editorial question creates a real choice or uncertainty.
- [x] Source roles are covered, not merely a source count.
- [x] At least one real-material artifact is approved.
- [x] At least three non-obvious findings are documented.
- [x] The thesis is supported and includes an action consequence.
- [x] Every factual sentence can map to an approved claim.
- [x] Every number has exact support and a checked date.
- [x] Volatile claims remain inside their freshness window.
- [x] Primary sources replace discovery sources where available.
- [x] Contradictions are resolved or disclosed.
- [x] NotebookLM challenge pass complete.
- [ ] Product owner reviewed Findrix behavior claims.

## Refresh 2026-10-29: engine-by-engine mechanism

Requested by Evgenia on 2026-10-29. The article moves from a diagnosis-first guide to an engine-by-engine explanation of the retrieval and citation mechanism; diagnosis is compressed into one closing practical section. This is a material structural change and returns the article to Human Gate 1.

### Revised decision

| Field | Value |
|---|---|
| Reader problem | Marketers treat "AI search" as one system and read every citation the same way, so they cannot tell what a link in ChatGPT, Google AI Mode or Gemini is actually worth or which engine-specific lever applies. |
| Editorial question | How does each major AI search engine turn a prompt into searches, choose sources and display citations — and what does that difference change for a brand? |
| Buyer decision | Which engine's behavior should shape the team's first content, access and measurement decisions? |

### Additional sources

| ID | Title | Publisher | Type | URL | Published | Accessed | Tier | Notes |
|---|---|---|---|---|---|---|---|---|
| S-013 | Web search tool guide | OpenAI | Official API documentation | https://developers.openai.com/api/docs/guides/tools-web-search | Live, no date | 2026-10-29 | 1 | API behavior; consumer ChatGPT is not guaranteed to match. |
| S-014 | Grounding with Google Search | Google AI for Developers | Official API documentation | https://ai.google.dev/gemini-api/docs/google-search | 2026-10-28 update | 2026-10-29 | 1 | Gemini API behavior; display is left to the integrator. |
| S-004 | AI features and your website (rechecked) | Google Search Central | Official documentation | https://developers.google.com/search/docs/appearance/ai-features | 2025-12-10 update | 2026-10-29 | 1 | Fan-out wording rechecked. |
| S-015 | Findrix Radar citation-placement measurement, Oct 2026 | Findrix | Internal measurement | **missing — export or report required** | 2026-10 | — | 1 internal | Supplied in conversation only; not yet in repository. |

S-002 (ChatGPT search help) returned HTTP 403 on 2026-10-29; consumer ChatGPT claims must be rechecked manually before release.

### Additional claims

| Claim ID | Claim | Kind | Source | Checked | Expires | Status | Limitation |
|---|---|---|---|---|---|---|---|
| C-011 | In the OpenAI API, the model decides whether to search; reasoning models run agentic search and can open pages, search within pages and decide whether to keep searching. | documented mechanism | S-013 | 2026-10-29 | 2027-01-29 | approved | API, not consumer ChatGPT. |
| C-012 | OpenAI separates inline citations (most relevant references) from a `sources` list of every URL consulted, which is often longer. | documented mechanism | S-013 | 2026-10-29 | 2027-01-29 | approved | Explains, but does not prove, the consumer Sources-panel pattern. |
| C-013 | With Google Search grounding, Gemini decides whether search improves the answer, generates one or more queries and returns annotations tying text spans to source URLs. | documented mechanism | S-014 | 2026-10-29 | 2027-01-29 | approved | Gemini API only. |
| C-014 | The Gemini API leaves citation display to the developer, so link placement in an API-based answer reflects the integrating interface. | documented boundary | S-014 | 2026-10-29 | 2027-01-29 | approved | Constrains how Radar Gemini placement can be described. |
| C-015 | Google AI Overviews and AI Mode may issue multiple related searches across subtopics and data sources, identify further supporting pages while generating, and may use different models and techniques. | documented mechanism | S-004 | 2026-10-29 | 2027-01-29 | approved | No published selection function. |
| C-016 | Across 38,400 buyer questions in 39 niches (AU and US, Oct 2026): ChatGPT 24.6 cited URLs per answer, ~65% only in the Sources panel; Google AI Mode 3.7, mostly in or next to the answer; Gemini 3.1 Flash-Lite 5.2, mostly in the answer. | first-party measurement | S-015 | — | — | **blocked: source artifact and method missing** | Needs export, collection method, interface vs API, definition of "only in Sources panel". |
| C-017 | Gemini 3.1 Flash-Lite is not listed among Google Search grounding-supported models on 2026-10-28; 3.5 Flash-Lite and 3.1 Pro Preview are. | documented discrepancy | S-014 | 2026-10-29 | 2027-01-29 | open question | Radar may use another grounding path, a retired model or a mislabeled model. |

### Additional contradictions

| ID | Conflict | Resolution needed |
|---|---|---|
| X-005 | C-016 names Gemini 3.1 Flash-Lite; S-014 does not list it as grounding-supported. | Confirm the exact model ID and grounding method used by Radar. |
| X-006 | C-016 describes Gemini placement "in the answer", but C-014 says the API does not define placement. | Describe Gemini as "citations attached to answer spans" unless Radar captured a Google-rendered interface. |
| X-007 | C-016 measures ChatGPT, but S-013 documents the API; consumer ChatGPT may differ. | Confirm whether Radar captured the consumer interface or the API. |

### Revised non-obvious findings

| Finding ID | Finding | Support | Why it changes reader action |
|---|---|---|---|
| F-006 | Engines share one skeleton (decide → fan out → retrieve → select → compose → attach links) but differ most at the last step: how many links they show and where. | C-001, C-011–C-015, C-016 pending | The team stops reading a citation count as one comparable metric across engines. |
| F-007 | In OpenAI's documented design, being consulted and being cited are different lists; a URL can shape the answer from a panel most readers never open. | C-012, C-016 pending | Reporting separates in-answer citations from panel-only sources. |
| F-008 | Google's AI features use the ordinary Search index and eligibility rules, so classic indexing and snippet eligibility remain the entry ticket there. | C-002, C-003, C-015 | Google work starts with Search fundamentals, not AI-specific markup. |
| F-009 | Gemini API citations attach to specific answer spans; whether a reader sees them depends on the product that renders them. | C-013, C-014 | Brands evaluating Gemini-powered tools must check the interface, not only the model. |

### Revised editorial thesis

AI search engines follow a similar retrieval skeleton but expose sources very differently, so a citation is not one unit of value: a brand should first understand how the specific engine fans out a buyer question and where it places links, then decide what to fix and how to measure it.

## Refresh 2026-10-29, part 2: evidence resolution and final thesis

Continues the refresh above and `retrieval-research-2026-10-29.md` (claims R-01 to R-34, P-01 to P-08). Work moved from the Cursor session to the Claude app session on 2026-10-29; the earlier refresh sections are kept unchanged.

### Source updates

| ID | Title | Publisher | Type | URL or path | Published | Accessed | Tier | Notes |
|---|---|---|---|---|---|---|---|---|
| S-015 | Radar golden set v2: citation statistics | Findrix | internal | `research/how-ai-search-engines-retrieve-and-cite-sources/radar-golden-set-v2-citation-stats-2026-10-24.md` (copied from Research Hub `Claude outputs/`) | snapshot goldset-v2-prod-2026-10-22, computed 2026-10-24 | 2026-10-29 | 1 internal | 39 niches, 74 niche × market pairs (en-AU, en-US), 38,400 questions, ChatGPT (gpt-5.5), Google AI Mode, Gemini (3.1-flash-lite). One run per question. Answers collected 14–19 Oct 2026, `transport=scrape`. No Perplexity, Claude or Grok. |
| S-002 | Searching the web with ChatGPT (rechecked) | OpenAI | platform | https://help.openai.com/en/articles/9237897-chatgpt-search | "updated over a month ago" | 2026-10-29 | 1 | Opened successfully on 2026-10-29 via web fetch; supersedes the Tier B status in `retrieval-research-2026-10-29.md` for the wording below. |
| S-021 | ChatGPT search for Enterprise and Edu (rechecked) | OpenAI | platform | https://help.openai.com/en/articles/10093903-chatgpt-search-for-enterprise-and-edu | no date | 2026-10-29 | 1 | Opened successfully on 2026-10-29. |
| S-031 | Findrix Product Features | Findrix | internal | https://claude.ai/artifact/VLvToBCda7PnQoPaz1T6Mp (owner: Evgenia) | 2026-10-26, rev 48 | 2026-10-29 | 1 internal | Built from the 19 Oct product dossier and checked against PROJECT_STATE; main list contains only features live in production. |

### Claim updates

| Claim ID | Claim | Kind | Source | Exact support | Checked | Expires | Status | Intended use | Limitation |
|---|---|---|---|---|---|---|---|---|---|
| R-01a | ChatGPT searches automatically when a question might benefit from web information; users can also trigger search manually. | fact | S-002 | "will automatically search the web if your question might benefit from information on the web" | 2026-10-29 | 2026-11-12 | approved | Step 1 | Decision logic undisclosed. |
| R-12a | Consumer ChatGPT search may send queries to "third-party search providers such as Bing". | fact | S-002 | Search providers paragraph | 2026-10-29 | 2026-11-12 | approved | Retrieval section | Supersedes R-12. "Such as" names Bing as an example, not as the only provider; do not write "ChatGPT uses only Bing". |
| R-02a | In Enterprise and Edu, ChatGPT can turn a request into one or more search queries and may share disassociated queries with Bing. | fact | S-021 | "turn the request into one or more search queries"; "may share disassociated search queries with the Bing search engine" | 2026-10-29 | 2026-11-12 | approved | Steps 1–2 | Enterprise/Edu page; the consumer page does not describe query rewriting. Use for the mechanism only with that scope stated. |
| R-29a | ChatGPT answers that use search contain inline citations; all cited sources and other relevant links sit behind a Sources button at the end of the response. | fact | S-002 | Inline citations and Sources paragraph | 2026-10-29 | 2026-11-12 | approved | Citation placement section | UI wording can change. |
| C-016 | ChatGPT shows 24.6 cited URLs per answer, Google AI Mode 3.7, Gemini 5.2. | measurement | S-015 | Section 1 | 2026-10-29 | Before publication | approved, internal measurement | Citation placement section | One run per question; AU and US; 39 niches; Oct 2026. Gemini figure is the 3.1-flash-lite API model, not the Gemini app. |
| C-018 | About 65% of URLs in ChatGPT answers appear only in the Sources panel, not in the answer text. | measurement | S-015 | Section 1, `in_rail` vs `in_answer` | 2026-10-29 | Before publication | approved, internal measurement | Citation placement section | Placement shares for AI Mode and Gemini are not in the file; describe them qualitatively or obtain the figures. |
| C-019 | Share of answers with at least one link: ChatGPT 99.9%, AI Mode 95%, Gemini 87%. | measurement | S-015 | Section 1 | 2026-10-29 | Before publication | approved, internal measurement | Step 1 / placement | Same limits as C-016. |
| C-020 | 95.2% of 567,126 unique cited URLs were cited by only one of the three engines; 0.8% by all three. | measurement | S-015 | Section 2 | 2026-10-29 | Before publication | approved, internal measurement | Retrieval section | Counted within niche × market. |
| C-021 | Per niche and engine, the median number of cited domains is 408; the top 10 domains carry 37% of citations; 51% of domains are cited once. | measurement | S-015 | Section 3 | 2026-10-29 | Before publication | approved, internal measurement | Selection section | Distribution across questions, not run-to-run volatility (one run per question). |
| C-022 | Brand-owned sites in the niche receive 6–9% of cited URLs (ChatGPT 8.9%, AI Mode 6.3%, Gemini 6.4%); the rest are third-party sites. | measurement | S-015 | Section 5 | 2026-10-29 | Before publication | approved, internal measurement | Selection section | Brand domains from the niche gazetteer. |
| C-023 | When a niche brand's site is cited in the answer text, the brand itself is not named in about 1 of 8 cases (13%; ChatGPT 9%, AI Mode 18%, Gemini 19%). | measurement | S-015 | Section 4 | 2026-10-29 | Before publication | approved with limit | Answer-composition section | Spot check of 113 cases found ~16% domain-to-brand mapping errors; publish only as "about 1 in 8" with the caveat. |
| C-024 | Same engine and niche, AU vs US: on average 0.5 (Gemini), 1.6 (AI Mode) and 1.9 (ChatGPT) of the top 10 cited domains are shared. | measurement | S-015 | Section 6 | 2026-10-29 | Before publication | internal support | Optional, retrieval section | Question sets are localized; not a pure country effect; request origin not recorded. |
| P-06a | Query fan-out is live in production: it shows the searches engines ran behind each question (Your Prompts), subtopics and page coverage (Owned sources) and the pages engines actually opened (AI Source Map). | product | S-031 | "Query fan-out" section | 2026-10-29 | 2026-11-05 | approved by product canon, conflict noted | Findrix section | Conflicts with P-06 (19 Oct dossier: behind `FANOUT_ENABLED`, prod value unconfirmed). S-031 is newer (26 Oct) and lists only live features. Confirm with the product owner before release. |
| P-07a | Findrix shows the pages engines actually opened for a question, which is the closest observable proxy for "retrieved but not cited". | product | S-031 | AI Source Map, Query fan-out | 2026-10-29 | 2026-11-05 | conditional on P-06a | Findrix section | Not a dedicated "retrieved but not cited" report; do not describe it as one. |

### Contradiction resolution

| ID | Resolution |
|---|---|
| X-005 | Open. S-020 (model page) lists grounding support for Gemini 3.1 Flash-Lite; the grounding guide omits it. Label the Radar Gemini figures with the model name and do not generalize them to the Gemini app. |
| X-006 | Resolved by scope. Gemini placement is described as "citations attached to answer spans" (R-28); no visual placement claim is made for Gemini. |
| X-007 | Resolved. S-015 records `transport=scrape`, and the public methodology (P-08) says core engines are read from the consumer answer page. The ChatGPT figures describe the consumer interface. Confirm with the Radar owner before release. |
| X-008 | R-12 vs S-002: the consumer help page names Bing as an example of a third-party provider. Use R-12a wording. |
| X-009 | P-06 vs S-031 on Query fan-out. Use S-031 (newer, live-only list); product-owner confirmation required at Human Gate 2. |

### Research memo (refresh)

**What sources agree on.** All documented engines share one skeleton: decide whether to search, turn the prompt into one or more queries, retrieve candidates, compose an answer and attach links (R-01a, R-02a, R-04, R-05, R-07, R-26, R-28). None publishes its selection rules (R-20).

**What sources disagree on.** Which pool each engine searches: Google's own index for AI Mode (R-09), third-party providers such as Bing for ChatGPT (R-12a), Perplexity's own index (R-16). How many links an answer shows and where varies by an order of magnitude (C-016, C-018).

**What surprised us.** ChatGPT's answers carry the most links but hide most of them: about 65% of its URLs sit only in the Sources panel (C-018), which matches OpenAI's documented split between inline citations and the longer list of consulted sources (C-012, R-27). The three engines almost never cite the same page (C-020).

**Common failed assumption.** "A citation is a citation." A panel-only link in ChatGPT, one of ~4 links in AI Mode and a span-level link in Gemini are different units of visibility (C-016, C-018, R-26, R-28).

**What readers usually do wrong.** They add AI-specific formatting or markup, while the strongest available evidence points to retrieval as the gate: every page ChatGPT cited was in its retrieved set, and retrieval explained far more citation variance than page features (R-11, R-21, R-22).

**Priority rule.** Get into each engine's retrieval pool first (crawler access, index eligibility), then cover the sub-questions fan-out actually searches, then build the third-party presence that carries most citations (C-022). Measure engines separately.

**What remains unknown.** Fan-out query counts; selection weights; the Gemini app's search path; current AI Mode model; whether Google-Extended affects AI Overviews or AI Mode.

**Real artifacts that can appear.** S-015 aggregate tables (approved by Evgenia for the citation-placement figures on 2026-10-29; the other Radar figures need approval at Gate 1). A Findrix Query fan-out screenshot for one real question, if P-06a is confirmed.

**Counterarguments.** (1) Engines change display fast; Google reported more inline links in October 2026 (R-31), so placement figures expire quickly. (2) Radar uses one run per question, so it shows distribution across questions, not run-to-run stability. (3) Retrieval dominance comes from a ChatGPT-centric preprint (S-009) and may not hold for Google.

### Final non-obvious findings for Gate 1

| Finding ID | Finding | Support | Action consequence |
|---|---|---|---|
| F-010 | The same buyer question is answered from different source pools: 95% of cited URLs appear in only one engine. | C-020, R-09, R-12a, R-16 | Measure and optimize each engine separately; a win in one engine says little about another. |
| F-011 | A ChatGPT citation is usually a panel entry, not an in-text link: ~65% of its URLs are panel-only, while AI Mode shows ~4 links per answer. | C-016, C-018, C-012, R-29a | Report in-answer and panel-only citations separately before comparing engines. |
| F-012 | Retrieval, not on-page formatting, is the gate: cited pages come from the engine's own retrieved set, and fan-out decides which sub-questions get searched. | R-05, R-07, R-21, R-22 | Cover the sub-questions engines actually search before adding markup or "AI formatting". |
| F-013 | Brands' own sites carry only 6–9% of citations; the rest come from third parties, and in ~1 of 8 cases a cited brand site does not even get the brand named. | C-022, C-023 | Plan off-site presence and explicit brand naming on owned pages, not only owned-page optimization. |

### Final editorial thesis

AI search engines assemble answers through the same chain (decide to search, fan out the prompt, retrieve from their own pool, select, compose, attach links), but they diverge at retrieval and display, so a brand should treat each engine as a separate channel: get into that engine's pool, cover the sub-questions it actually searches, and measure where its links appear before reading any citation count.

## Refresh 2026-10-29, part 3: research review for selection, fan-out example, search-trigger insight

Requested by Evgenia on 2026-10-29: (1) explain sub-questions through one worked example (prompt → the sub-searches that go to the index); (2) turn the selection section into a review of studies, organized as "who found what"; (3) show the share of buyer questions that trigger links as a boxed insight.

### Additional sources

| ID | Title | Publisher | Type | URL | Published | Accessed | Tier | Notes |
|---|---|---|---|---|---|---|---|---|
| S-032 | GEO: Generative Engine Optimization (Aggarwal, Murahari, Rajpurohit, Kalyan, Narasimhan, Deshpande) | IIT Delhi, Princeton; KDD 2024 | study | https://arxiv.org/abs/2311.09735 | 2024-08 (KDD '24) | 2026-10-29 | 2 | GEO-bench 10K queries; tested on a simulated engine and Perplexity. |
| S-033 | Generative Engine Optimization: How to Dominate AI Search (Chen, Wang, Chen, Koudas) | University of Toronto | study | https://arxiv.org/abs/2509.08919 | 2025-09-10 | 2026-10-29 | 2 | Preprint; ranking-style consumer queries; ChatGPT, Perplexity, Gemini, Claude vs Google; US and Canada. |
| S-034 | Generating query variants using a trained generative model | Google (patent application US 2023/0281193; related grant US 11,663,201) | patent | https://patents.justia.com/patent/20230281193 | filed 2023-05-12, published 2023-09-07 | 2026-10-29 | 3 | Describes possible mechanism; a patent does not prove deployment in AI Mode. Assignee not shown on the Justia page; confirm on USPTO before naming Google in print. |
| S-009 | What Drives AI Citations? (Chen, Koudas), details rechecked via secondary summary | arXiv 2610.15033 | study | https://arxiv.org/abs/2610.15033 | 2026-10 | 2026-10-29 | 2 | Daily collection 24 Jun–21 Sep 2026; 158,099 answers, 468,037 citations; ChatGPT, Gemini, Perplexity; within-website comparisons; API replay logging rewritten queries, ranked retrieved pages and cited pages. arXiv page blocked by session allowlist; numbers below taken from a secondary summary and must be rechecked on the paper before drafting. |

### Additional claims

| Claim ID | Claim | Kind | Source | Checked | Expires | Status | Intended use | Limitation |
|---|---|---|---|---|---|---|---|---|
| C-025 | Adding quotations, statistics and source citations to a page raised its visibility in generative-engine answers by up to about 40% on GEO-bench and up to 37% on Perplexity; keyword stuffing did not help. | measurement | S-032 | 2026-10-29 | stable | approved | H2 4 research review | 2023–2024 setup; visibility measured as share of answer text, not citations in today's engines. |
| C-026 | AI search engines cited earned (third-party) media far more than brand-owned or social content compared with Google, e.g. consumer electronics US: about 92% earned in AI search. | measurement | S-033 | 2026-10-29 | 2027-01-29 | approved | H2 4 research review | Ranking-style queries in selected verticals; 2025 engines. |
| C-027 | Cited domains changed more when the query language changed than when the query was paraphrased; GPT showed the lowest cross-language overlap. | measurement | S-033 | 2026-10-29 | 2027-01-29 | internal support | Optional, H2 3 | 2025 engines. |
| C-028 | ChatGPT included a brand in its own search queries 67% of the time when the brand was in the model's prior knowledge, versus 11% when it was not. | measurement | S-009 | 2026-10-29 | 2027-01-29 | approved pending paper recheck | H2 2 and H2 5 | Secondary summary; recheck wording on arXiv. |
| C-029 | Across websites FAQ blocks correlated with about 18% more citations, but within the same website the effect largely disappeared. | measurement | S-009 | 2026-10-29 | 2027-01-29 | approved pending paper recheck | H2 4 | Association. |
| C-030 | About 75% of citation variation was repeatable but not explained by measured page features. | measurement | S-009 | 2026-10-29 | 2027-01-29 | approved pending paper recheck | H2 4 | Association. |
| C-031 | A Google patent application describes generating query variants of several types (equivalent, follow-up, generalization, canonicalization, translation, entailment, specification, clarification), possibly over several passes with a critic model deciding whether to generate more. | product/patent fact | S-034 | 2026-10-29 | stable | approved with label "patent, not proof of deployment" | H2 2 | Do not state that AI Mode uses this patent. |

### Worked fan-out example: evidence requirement

The example must be observed, not invented. Preferred source, in order:
1. Findrix Query fan-out for one Radar golden-set question (searches the engine ran, by round) — requires P-06a confirmation and a screenshot.
2. Gemini API grounding with Google Search for the same question, which returns the queries the model ran (R-04, S-014).
3. If neither is available: an explicitly labelled illustration built from the patent variant types (C-031), with no claim that an engine produced it.

### Boxed insight

C-019 (share of buyer-question answers with at least one link: ChatGPT 99.9%, AI Mode 95%, Gemini 87%) goes into a highlighted box in H2 2, approved for publication by Evgenia on 2026-10-29.

### Part 3 addendum: when engines decide to search (vendor evidence)

| ID | Title | Publisher | Type | URL | Published | Accessed | Tier | Notes |
|---|---|---|---|---|---|---|---|---|
| S-035 | How ChatGPT search will shape your strategy | Seer Interactive | reporting (agency test) | https://www.seerinteractive.com/insights/how-chatgpt-search-will-shape-your-strategy | 2025-01-30 | 2026-10-29 | 4 | Sample size undisclosed; default settings. |
| S-036 | How often does ChatGPT trigger a web search? | Otterly.AI | vendor (competitor) | https://otterly.ai/blog/how-often-does-chatgpt-trigger-a-web-search/ | undated, 2025 figures | 2026-10-29 | 5 | No measurement; modeled estimate and examples. Competitor-owned: no public link. |

| Claim ID | Claim | Kind | Source | Checked | Expires | Status | Intended use | Limitation |
|---|---|---|---|---|---|---|---|---|
| C-032 | In an early-2025 test, about 30–35% of ChatGPT prompts triggered a web search (free 30%, paid 35%); the rest were answered from training data. | measurement | S-035 | 2026-10-29 | 2026-11-29 | internal support | H2 2 boxed insight (contrast) | Undisclosed sample; early 2025; generic prompts, not buyer questions. |
| C-033 | Seer describes freshness, local intent, in-depth context and personalization (FLIP) as factors that generally trigger a web search. | interpretation (vendor heuristic) | S-035 | 2026-10-29 | 2027-01-29 | internal support | H2 2 | No rates given; heuristic, not a measured rule. |
| C-034 | Short definitional and how-to prompts usually do not trigger ChatGPT search; detailed category and time-bound prompts usually do. | interpretation (vendor examples) | S-036 | 2026-10-29 | 2027-01-29 | internal support | H2 2 | Examples only; competitor source; no public link. |

Interpretation for the box (label as interpretation): generic prompts trigger search in roughly a third of cases (C-032), while buyer questions in the Radar golden set almost always come back with links (C-019). The two figures use different methods (search triggered vs at least one link shown) and different periods, so present them as a contrast in kind, not as a precise comparison.

Decision 2026-10-29 (Evgenia): the H2 2 box uses Findrix Radar figures only (C-019). C-032 to C-034 remain internal support and do not appear in the article.

Decisions 2026-10-29 (Evgenia): C-023 ghost citations approved for H2 5 as "about 1 in 8" with the mapping caveat. Perplexity dropped from the article; R-08, R-16, R-17, R-30 stay in the dossier only. X-009 resolved: Query fan-out confirmed live (P-06a approved for H2 8).

### Part 4: S-009 verified on the paper (2026-10-29)

Opened https://arxiv.org/abs/2610.15033 and the HTML version in the browser. Confirmed: 158,099 answers and 468,037 citations in two 90-day collections (US fiber internet provider, 651 questions; small B2B vendors market); every page ChatGPT cites was returned by its own searches (100.0% of 22,315 cited URLs; 100.0% of 2,107 in the second dataset); ChatGPT consults 26 pages per question on average and cites 3; it cites 43.8% (95% CI 42.6–45.1%) of the pages it ranks first, 12.2% at ranks 6–10, 3.5% at 11–20; retrieval explains 32% [24, 42] vs page features 2.8% of within-website variation; across websites FAQ +18.1%, summary box +20.9%, author +14.9%, schema +7.5%, faster speed +11.7%, within websites none holds (FAQ −3.4%); title and best-paragraph match raise citation odds; rank correlates with embedding similarity (ρ = 0.20) more than BM25 (ρ = 0.08); about 10% of variation is day-to-day chance; ChatGPT writes a brand into its queries 67% vs 11%; 47% of citations come from websites the model names without search (baseline 25%); 46% of ChatGPT's mentions of an unnamed brand have no supporting cited page; sub-queries "rarely coincide with Google's or Bing's results".

New claims from the paper:

| Claim ID | Claim | Source | Checked | Status | Use |
|---|---|---|---|---|---|
| C-035 | ChatGPT consults 26 pages per question on average and cites 3. | S-009 Table 3 | 2026-10-29 | approved | H2 3 (consistent with Radar's 24.6 URLs per answer, C-016) |
| C-036 | A page returned by several of ChatGPT's search calls has 10.8 times the odds of being cited. | S-009 §6.2 | 2026-10-29 | approved | H2 2 |
| C-037 | For the same question on the same day, ChatGPT's sub-queries overlapped by only 2.7%. | S-009 Table 3 ("Same question, same day: query / cited-page overlap 2.7% / …") | 2026-10-29 | approved with limit | H2 2 | Table cell partly read; recheck the second value before release. |

Status changes: R-21, R-22, R-23, R-24, R-34, C-028, C-029, C-030 move from "pending paper recheck" to approved.
C-037 rechecked: same question, same day, ChatGPT query overlap 2.7% and cited-page overlap 15% (S-009 Table 3). Status: approved.
| C-038 | 97% of the pages ChatGPT retrieved were absent from Google's top 50 and 99% from Bing's top 30 for the same question. | S-009 Table 3 | 2026-10-29 | approved | H2 3 | Retrieved pages for the engine's own sub-queries, compared with results for the original question. |

### Part 5: additions for the expanded draft (2026-10-29)

Length exception approved by Evgenia (up to 20,000 characters). New claims used, all verified on the paper or source page in the browser on 2026-10-29:

| Claim ID | Claim | Source |
|---|---|---|
| C-039 | Within ChatGPT's shortlist, citation rate falls with rank: 43.8% at rank 1, 12.2% at ranks 6–10, 3.5% at ranks 11–20; rank alone explains 26.8% of the choice, rank plus content match 32.5%. | S-009 §6.2, Table 3 |
| C-040 | More referring websites went with more citations within websites, much more for Gemini (+33.7% per SD) than ChatGPT (+3.7%); links measured after citations, direction not established. | S-009 §4.1 |
| C-041 | Websites in the model's prior rank 1.38 times higher and have 1.60 times the odds of being cited at equal rank. | S-009 §6.5 |
| C-042 | In the small-B2B-vendor dataset, Gemini's model names the tracked vendors for 60–96% of questions without search, ChatGPT's for 2–16%. | S-009 §6.5 |
| C-043 | With identical product facts, brand names alone reordered rankings in controlled experiments. | S-009 abstract, §6 |
| C-044 | The share of the within-website citation pattern still shared two weeks later: ChatGPT 40%, Gemini 47%; ten weeks later 14% and 29%; engines regenerate searches per answer and results change over weeks. | S-009 §5 |
| C-045 | Allaham and Diakopoulos (AIES 2026): 712 queries on politics, health, environment across ChatGPT, Copilot, Gemini, Perplexity; ~16% of cited sources showed evidence of being AI-generated; a narrow set of repeatedly cited domains plus a long tail. | S-026 abstract |
| C-046 | Deep Search can issue hundreds of searches; AI Mode draws on the Knowledge Graph and shopping data (2025 wording). | S-017, S-016 (R-06, R-10) |
| C-047 | Google-Extended covers Gemini apps and training and does not affect inclusion in Google Search; ChatGPT-User fetches on user request. | S-018, S-001 (R-15, R-18) |
| C-021a | Radar: median about 400 cited domains per niche and engine; 51% of domains cited once. | S-015 §3 |
| C-023a | Ghost citations by engine: ChatGPT 9%, AI Mode 18%, Gemini 19%. | S-015 §4 |
| C-048 | Wallat, Heuss, de Rijke, Anand (arXiv 2412.18004, 2024): attributed answers often lack citation faithfulness, up to 57% of citations; model relies on prior beliefs and attaches agreeing documents (post-rationalization). Lab RAG setting, preprint. | S-027 abstract, verified 2026-10-29 |

Decision 2026-10-29 (Evgenia): a TL;DR goes in the article body directly under the H1. This overrides the repo default that answer blocks stay in the publication package; it also serves as the GEO answer block (names Findrix Radar, the engines and the date).
Decision 2026-10-29 (Evgenia): new H2 'Why a marketer needs to understand the mechanism' after the TL;DR and intro, before the six steps. Uses C-016/C-018 (placement), C-020 (one engine), R-21/R-22/C-029 (shortlist vs formatting), C-028 (brand in searches).
