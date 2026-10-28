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
| Draft path | `SMM/articles/drafts/how-ai-search-engines-retrieve-and-cite-sources.md` after Human Gate 1 |
| Notebook ID | `7a58801e-4e0b-493a-9593-2fa00b0c3247` (`myrookagency@gmail.com`) |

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
| S-011 | Findrix product core description | Findrix | Internal canonical source | `SMM/articles/canon/product-core-description.md` | 2026-09-28 collection | 2026-10-21 | 1 internal | not uploaded | Product capabilities and public-claim restrictions. |
| S-012 | Findrix product methodology | Findrix | Internal canonical source | `SMM/articles/canon/product-methodology.md` | Current internal canon | 2026-10-21 | 1 internal | not uploaded | Measurement and repeated-testing constraints. |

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
