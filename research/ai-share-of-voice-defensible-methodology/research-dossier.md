# Research dossier: AI Share of Voice — Which measurement method is defensible?

## Decision

| Field | Value |
|---|---|
| Article type | Buyer guide / measurement methodology |
| Reader problem | AI Share of Voice sounds like a standard metric, but different tools calculate it differently. A marketer choosing a method cannot tell what each percentage represents, whether results are comparable, or whether a reported change reflects brand visibility or the measurement setup. |
| Buyer decision | Choose a measurement method that can support a specific decision: competitive benchmarking, trend reporting, optimization or modeled market exposure. |
| JTBD | Understand what different AI SoV methods measure, select one for the intended decision, and interpret changes without confusing brand movement with methodology changes. |
| Audience | In-house SEO/GEO leads, brand and product marketers, and agencies accountable for AI visibility reporting. |
| Why now | Current vendors use the same labels for materially different calculations, while LLM answers and prompt portfolios introduce sampling variation. |
| Intended action | Audit an existing report with the proposed checklist; keep or replace the metric based on its decision fit; create a new baseline after material methodology changes. |
| Draft path | `SMM/articles/research/ai-share-of-voice-defensible-methodology/article-draft.md` until Human Gate 2; release path is `SMM/articles/final/ai-share-of-voice-defensible-methodology.md` |
| Notebook ID | `73fa9c8e-8123-4673-9913-91f978b1d8ea` (`myrookagency@gmail.com`) |

## Editorial question

What must an AI Share of Voice method disclose and control before a marketing team can use its number to compare brands or claim that visibility changed?

## Research design

| Evidence role | What we need | Why it could change the answer | Planned source |
|---|---|---|---|
| Platform truth | Current public definitions and formulas used by major tools | Establishes whether “SoV” is one metric or several | Ahrefs, Peec AI, Semrush, Scrunch official documentation |
| Real behavior | Evidence that prompt wording and repeated runs change model outputs | Determines whether one answer or one prompt can support a trend | Peec dataset, OpenAI documentation, ACL research |
| Buyer reality | Evidence about what makes a metric usable in client and executive reporting | Tests whether mathematical sophistication alone creates trust | Findrix customer-development canon; publication permission required |
| Independent check | Statistical guidance for proportions and uncertainty | Tests whether point estimates need intervals | NIST Statistical Handbook |
| Findrix behavior | Current SoV definition, prompt treatment, engine treatment and ranges | Supports a late product section without inventing capabilities | Public methodology plus confirmed internal canon |
| Counterevidence | Cases where a simpler point estimate is sufficient | Prevents the article from treating every dashboard as a scientific study | Fixed-prompt directional tracking, disclosed as such |

## Research questions

1. Which materially different calculations are currently sold or described as AI Share of Voice?
2. What decision does each calculation answer, and what decision can it not answer?
3. How do prompt selection, branded prompts, competitor selection and engine mixing alter the result?
4. Which uncertainty comes from prompt coverage, and which comes from repeated model runs?
5. What must remain fixed for a before/after comparison to be interpretable?
6. What minimum disclosure lets another person explain or challenge the number?

## Source manifest

| ID | Title | Publisher | Type | URL or path | Published | Accessed | Tier | Notebook source ID | Notes |
|---|---|---|---|---|---|---|---|---|---|
| S-001 | AI Visibility Metrics | Ahrefs Help Center | Official product documentation | https://help.ahrefs.com/en/articles/15501968-ai-visibility-metrics | 2026-09-03 | 2026-10-19 | Primary | `20eebf81-3b4e-4dc2-b6d4-ac4d9d8caae6` | Exact current metric definitions |
| S-002 | Brand Radar Methodology | Ahrefs | Official methodology | https://ahrefs.com/blog/brand-radar-methodology/ | updated 2026-02-26 | 2026-10-19 | Primary | `257f490f-5f42-451d-ad63-d52a6755dd29` | Sampling, weighting and limitations |
| S-003 | AI Instructions | Peec AI | Official product documentation | https://peec.ai/ai-instructions | updated 2026-07 | 2026-10-19 | Primary | `318c79e5-d239-4672-ba77-7e2b29f838ca` | Visibility and SoV definitions |
| S-004 | The key to prompt tracking | Peec AI | First-party analysis of 120M chats | https://peec.ai/blog/the-key-to-prompt-tracking | 2026-09-29 | 2026-10-19 | Primary, vendor-owned | `257db1ee-41f5-44ad-986f-ada96b5033e0` | Prompt breadth, repeats and time comparisons |
| S-005 | Where does the data in Semrush's AI Visibility Toolkit come from? | Semrush | Official product documentation | https://www.semrush.com/kb/1607-semrush-ai-visibility-data | current | 2026-10-19 | Primary | `94f93ae6-0ca5-4f5a-8bcd-e67825bf1515` | Composite visibility score and directional limitation |
| S-006 | How does Scrunch measure AI share of voice? | Scrunch | Official product documentation | https://scrunch.com/faqs/how-does-scrunch-measure-ai-share-of-voice | current | 2026-10-19 | Primary | `256861a3-9d39-4636-aedb-11a343d299ba` | Mention/citation share across tracked competitors |
| S-007 | Findrix Methodology | Findrix | Official methodology | https://www.findrix.ai/methodology | v2, 2026-09 | 2026-10-19 | Primary | import error; verified directly | Public measurement commitments |
| S-008 | Confidence intervals | NIST/SEMATECH | Statistical reference | https://www.itl.nist.gov/div898/handbook/prc/section2/prc241.htm | current handbook | 2026-10-19 | Primary reference | `c21e6dff-d96a-44f4-992e-046c88b3617a` | Wilson interval for proportions |
| S-009 | Demystifying Prompts in Language Models via Perplexity Estimation | ACL Anthology | Peer-reviewed research | https://aclanthology.org/2023.findings-emnlp.679/ | 2023-12 | 2026-10-19 | Primary research | `801606f1-df60-4ac4-8f9f-df6f10f0048b` | Prompt choice changes measured performance |
| S-010 | Chat Completions API reference | OpenAI | Official technical documentation | https://platform.openai.com/docs/api-reference/chat/object | current | 2026-10-19 | Primary | `c7939beb-7a53-4c7a-8683-9d005c8024bb` | Determinism is not guaranteed even with a seed |
| S-011 | Audience canon | Findrix | Internal customer research synthesis | `SMM/articles/canon/audience-canon.md` | updated 2026 | 2026-10-19 | Internal primary synthesis | `6050ddbc-ca45-4b40-af90-828d196cd9fb` | Explainability and silent methodology changes |
| S-012 | Product methodology | Findrix | Internal product canon | `SMM/articles/canon/product-methodology.md` | updated 2026 | 2026-10-19 | Internal canonical | `0318a132-eccb-4e7d-9c3f-08bf2ce8c995` | Formula design and uncertainty treatment |
| S-013 | Decision log | Findrix | Internal confirmed decisions | `SMM/articles/canon/decisions.md` | updated 2026 | 2026-10-19 | Internal canonical | `0f595559-c1de-4de0-83fe-6fffa308982b` | Branded prompts excluded from Findrix SoV |

## Real-material inventory

| Artifact ID | Artifact | Source | What it shows | Publication permission | Intended use |
|---|---|---|---|---|---|
| A-001 | Side-by-side metric definition matrix | S-001, S-003, S-005, S-006, S-007 | The same category contains response rate, mention share, impression-weighted share and composite scores | Yes, paraphrased with links | Main diagnostic table |
| A-002 | Three calculations using one hypothetical Brand A answer set | Author calculation based on published formulas | The same raw answers can produce different results when the denominator, tracked competitors or engine weighting changes | Yes; clearly label every calculation as hypothetical | Explain method choice, sample drift and engine blending |
| A-003 | Seven-question defensibility audit | Synthesis of C-001–C-016 | Gives the reader a reusable tool for evaluating any report | Yes | Main practical output |
| A-004 | Agency abandoned a tracker after an undisclosed counting change | S-011 | A methodology change can destroy a client's ability to explain a report even if the new method is better | Not yet; anonymization and permission required | Optional opening or trend-versioning section |

## Evidence ledger

| Claim ID | Claim | Kind | Source | Exact support | Checked | Expires | Status | Intended use | Limitation |
|---|---|---|---|---|---|---|---|---|---|
| C-001 | Peec defines visibility as the percentage of AI responses in which a brand appears. | Product definition | S-003 | Lines 446–448 distinguish visibility from SoV. | 2026-10-19 | 2027-01-19 | approved | Separate inclusion rate from competitive share | Vendor definition, not an industry standard |
| C-002 | Peec defines SoV as a brand's mentions divided by all tracked-brand mentions. | Product definition | S-003 | Lines 446–448. | 2026-10-19 | 2027-01-19 | approved | Mention-share method | Depends on tracked competitors and prompts |
| C-003 | Ahrefs currently defines AI SoV as a brand's share of estimated impressions versus other tracked brands. | Product definition | S-001 | Lines 83–89. | 2026-10-19 | 2027-01-19 | approved | Impression-weighted method | Entity setup and competitor set can change the result |
| C-004 | Ahrefs estimates impressions using Google search volume and explicitly says this is a modeling choice, not a validated measure of AI prompt frequency. | Method limitation | S-001, S-002 | S-001 lines 76–85; S-002 lines 68–71. | 2026-10-19 | 2027-01-19 | approved | Draw boundary between modeled exposure and actual reach | Search demand may still be a useful proxy |
| C-005 | Semrush's AI Visibility Score combines topic coverage and mention consistency into a normalized 0–100 score. | Product definition | S-005 | Lines 164–174. | 2026-10-19 | 2027-01-19 | approved | Distinguish a composite index from a directly recomputable SoV formula | This is visibility score, not Semrush's separate SoV widget |
| C-006 | Semrush says no platform can provide exact AI visibility numbers and positions its metrics as directional signals. | Method limitation | S-005 | Lines 228–232. | 2026-10-19 | 2027-01-19 | approved | Counter false precision | Vendor statement |
| C-007 | Scrunch defines AI SoV as a brand's mentions or citations as a share of the same metric across a tracked competitive set. | Product definition | S-006 | FAQ definition and example. | 2026-10-19 | 2027-01-19 | approved | Confirm mention-share family across another vendor | Public docs also use “competitive presence,” so labels need care |
| C-008 | In Peec's analysis, portfolio-level sample variance depends on which prompts are selected; adding prompt breadth and adding repeated runs solve different problems. | Empirical analysis | S-004 | Lines 86–94 and 110–128. | 2026-10-19 | 2027-01-19 | approved | Separate coverage precision from run-to-run precision | Vendor-owned analysis; assumptions must be stated |
| C-009 | Peec recommends separating branded and non-branded prompts because branded prompts behave differently and can make visibility appear structurally high. | Empirical analysis | S-004 | Lines 61–70, 91–94 and 121–128. | 2026-10-19 | 2027-01-19 | approved | Prompt-set audit | Evidence concerns visibility; application to SoV depends on formula |
| C-010 | Prompt wording can materially change language-model performance across otherwise reasonable prompts. | Independent research | S-009 | Abstract, lines 57–60. | 2026-10-19 | none | approved | Justify prompt portfolio scrutiny | Study evaluates task performance, not commercial AI SoV directly |
| C-011 | Even OpenAI's seed control is best-effort; determinism is not guaranteed. | Technical behavior | S-010 | Chat Completions `seed` description. | 2026-10-19 | 2027-01-19 | approved | Explain why one run is not a measurement | API behavior is not identical to consumer interfaces |
| C-012 | NIST documents the Wilson method for confidence intervals around a binomial proportion and notes advantages over the common symmetric normal interval. | Statistical reference | S-008 | Lines 4–10 and 44. | 2026-10-19 | none | approved | Support interval reporting for mention rates | Independent runs and sampling assumptions still matter |
| C-013 | Findrix publicly defines SoV as brand mentions divided by mentions of the brand plus named competitors, and reports metrics per engine with ranges. | Product behavior | S-007 | Lines 146–162. | 2026-10-19 | 2027-01-19 | approved | Late product implementation section | Public page does not publish the full formula or calibration internals |
| C-014 | Findrix's confirmed implementation excludes branded prompts from SoV. | Product behavior | S-013 | Lines 25–29. | 2026-10-19 | 2027-01-19 | approved | Explain a concrete sampling choice | Internal canon; product owner should reconfirm before release |
| C-015 | Findrix's internal method treats distinct prompts as the main precision lever, repeats as within-prompt noise measurement and engines separately. | Product behavior | S-012 | Lines 223–229. | 2026-10-19 | 2027-01-19 | approved | Explain product method without publishing protected constants | Constants and calibration details must remain internal |
| C-016 | In internal buyer research, agencies valued arithmetic they could explain and reacted strongly to silent methodology changes. | Buyer evidence | S-011 | Lines 136–143. | 2026-10-19 | none | approved | Human consequence of measurement design | Small qualitative sample; external publication permission not confirmed |

## Contradictions

| ID | Claims or sources in conflict | Resolution | Article treatment |
|---|---|---|---|
| X-001 | Peec/Scrunch/Findrix use tracked-brand mention share; Ahrefs uses impression share weighted by modeled exposure. | These are different estimands, not competing formulas for one universal truth. | Compare by the decision each can support; do not crown a universal winner. |
| X-002 | Ahrefs product language sometimes summarizes SoV as “how often” a brand appears, while its current Help Center defines an impression-weighted share. | Treat the exact Help Center formula as authoritative and use the discrepancy to show why buyers must inspect the denominator. | Paraphrase neutrally; link to both methodology and metric definition. |
| X-003 | More prompts improve coverage; more runs improve repeatability and change detection. | They address between-prompt and within-prompt uncertainty respectively. | Give each a separate job instead of prescribing one magic sample size. |
| X-004 | The live Findrix methodology says a fix “ships” and “can be rolled back,” while current internal canon says Findrix does not auto-deploy. | Follow the newer internal product canon; this article is about measurement and should not repeat deployment claims. | Exclude deployment language from the article and flag site copy separately. |

## Research memo

### What sources agree on

- AI visibility is a sampled, directional view rather than direct audience measurement.
- Prompt choice, tracked competitors, engine and time window are part of the metric, not neutral setup details.
- A raw answer should remain inspectable behind the aggregate.
- Branded and non-branded prompts answer different questions and should be separable.

### What sources disagree on

- The denominator: all responses, all tracked-brand mentions, estimated impressions or a proprietary composite.
- Weighting: equal prompt weight versus Google-search-derived or proprietary topic weights.
- Aggregation: per-engine reporting versus a cross-platform weighted or normalized headline score.
- How much statistical uncertainty is exposed to the buyer.

### What surprised us

- The strongest disagreement is not statistical technique but the question being estimated. Two methods can both be calculated correctly and still be non-comparable.
- A larger number of repeated runs cannot repair a narrow or biased prompt portfolio; it only estimates that narrow portfolio more precisely.
- Search-volume weighting may be useful, but it changes the claim from observed share in a prompt set to modeled potential exposure.
- NotebookLM initially misclassified Findrix as a separate formula family. Source-level verification showed that Findrix uses the same tracked-brand mention-share family as Peec and Scrunch; its distinction is implementation controls, not different arithmetic.

### Common mistake or failed assumption

- Treating “AI Share of Voice” as a standardized KPI and comparing percentages across tools.
- Reading a more precise decimal as a more defensible estimate.
- Letting branded prompts, competitor changes or engine-mix changes pass silently into a trend line.

### Priority rule

Define the decision and estimand first; then audit the denominator, sample, weighting, engine lane, repeat design and version history. Precision comes after construct validity.

### What remains unknown

- No public source gives a ground-truth distribution of how often users ask each commercial prompt across all AI engines.
- Public vendor pages do not expose enough detail to reproduce every cross-platform score exactly.
- Publication permission for the internal agency anecdote is not confirmed.
- Product owner must reconfirm C-014 and the allowed level of Findrix methodology disclosure before release.
- No public source supports a universal minimum of 200–500 prompts. Findrix thresholds are internal product choices and must not be presented as an industry requirement.

## Non-obvious findings

| Finding ID | Finding | Supporting claim or artifact IDs | Why it changes reader action |
|---|---|---|---|
| F-001 | There is no universally defensible AI SoV formula. A method is defensible only relative to the claim and decision it is used for. | C-001–C-007, A-001 | The reader must choose the decision before choosing the dashboard metric. |
| F-002 | The denominator can change the business meaning even when the underlying AI answers are identical. | C-001–C-005, A-002 | The reader should never compare percentages until numerator, denominator and weights match. |
| F-003 | Prompt breadth and repeated runs are not substitutes: breadth tests market coverage; repeats test answer noise and change. | C-008–C-011 | The reader stops asking for one magic sample size and designs both layers deliberately. |
| F-004 | A trend can be numerically stable but methodologically broken if prompts, competitors, weights or engine mix change without a new baseline. | C-003, C-008, C-009, C-013–C-016 | The reader versions the measurement design and restarts comparison after material changes. |
| F-005 | Google-search-weighted SoV can be defensible as modeled exposure, but not as measured AI audience reach. | C-003, C-004 | The reader can use the proxy without overstating what was observed. |
| F-006 | Explainability is part of measurement quality for agency and executive reporting, not merely a presentation preference. | C-016, A-003, A-004 | The reader requires a formula and change log that another person can retell. |

## Editorial thesis

The defensible AI Share of Voice method is not the one with the largest dataset or the most precise-looking score; it is the one whose claim matches its denominator, whose prompt and competitor sample is explicit, whose engines remain separable, and whose changes exceed measured noise under a versioned design.

## Argument map

| Section question | Conclusion | Approved claim IDs | Real artifact | Practical value |
|---|---|---|---|---|
| Why can two SoV tools disagree without either calculation being wrong? | They may estimate different things under the same label. | C-001–C-007 | A-001, A-002 | Stops invalid cross-tool comparisons |
| What decision should the reader define first? | Competitive prominence, inclusion frequency and modeled exposure require different metrics. | C-001–C-006 | A-001 | Selects a fit-for-purpose method |
| What makes the sample defensible? | Prompt origin, intent mix, branded split, competitor set and engine lane must be disclosed. | C-008–C-011, C-014 | A-003 | Reveals setup-driven bias |
| How should change be measured? | Freeze and version the design, use repeated observations, report uncertainty and rebaseline after material changes. | C-008, C-011–C-016 | A-003, optional A-004 | Prevents noise or methodology drift from being called growth |
| Which method should be used? | Use unweighted mention share for a defined competitive prompt portfolio; use weighted share only for explicitly modeled exposure; use composite scores only for internal directional benchmarking. | C-001–C-007 | A-001 | Produces a decision table rather than a generic recommendation |
| How does Findrix operationalize the standard? | Mention-share SoV on non-branded prompts, per-engine lanes, repeated calibration and ranges. | C-013–C-015 | A-003 | Introduces the product after the manual decision framework |

## Exclusions

- Claims deliberately left out: exact AI prompt frequency, universal minimum prompt count, causal revenue impact, unsupported product deployment claims.
- Sources used only for discovery: search-result snippets and vendor marketing pages without a metric definition.
- Topics outside article scope: full GEO strategy, citation optimization, sentiment scoring, referral attribution, causal attribution/DiD and Ahrefs keyword demand.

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
- [ ] Product owner reviewed Findrix behavior claims.
