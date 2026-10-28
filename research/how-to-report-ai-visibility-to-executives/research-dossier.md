# Research dossier: How to Report AI Visibility to Executives — Which Metrics Can Support a Budget Decision?

## Decision

| Field | Value |
|---|---|
| Article type | Evidence-led executive reporting guide |
| Reader problem | A marketing or GEO lead has AI visibility metrics but cannot explain which change deserves budget, which only supports another test, and which cannot be called business impact. |
| Buyer decision | Maintain, increase, redirect or pause AI-visibility spending based on the strength and business relevance of the available evidence. |
| JTBD | Turn AI visibility observations into a defensible executive decision without presenting intermediate metrics as ROI. |
| Audience | B2B marketing, GEO and content leaders reporting to a CEO, CFO, CMO or client executive |
| Intended action | Produce a one-page decision memo connecting each finding to evidence strength, business exposure, owner, budget action and next validation. |
| Draft path | `SMM/articles/drafts/how-to-report-ai-visibility-to-executives.md` after Human Gate 1 |
| Notebook ID | `0c0c04d8-5fe0-43be-a899-abc7cc9811d5` (`myrookagency@gmail.com`) |

## Editorial question

Which AI visibility evidence is strong enough to support a budget decision, and how should a report distinguish a direct observation, a directional marketing outcome and a demonstrated financial result?

## Research design

| Evidence role | What is required | Why it could change the answer | Source |
|---|---|---|---|
| Executive pressure | Current evidence about how marketers demonstrate value and build budget cases | Establishes the decision context without assuming executives want another dashboard | The CMO Survey 2026 |
| Measurement standard | A defensible boundary between activity, intermediate outcomes and financial results | Prevents visibility metrics from being mislabeled as ROI | MASB MMAP |
| Platform truth | Exact meaning and limitations of Google and Bing AI reporting fields | Shows what first-party platform data can and cannot prove | Google Search Console; Bing Webmaster Tools |
| Buyer reality | What users distrust and why reports fail to travel from operator to decision maker | Determines what belongs in the executive view | Findrix audience canon and customer interviews |
| Product behavior | Which observations, ranges, actions and reruns Findrix can expose | Keeps product placement specific | Live Findrix methodology and product canon |
| Counterevidence | Cases where a simple score or visibility increase does not support more spend | Avoids a generic KPI list and causal overclaiming | MASB, platform limitations, NotebookLM challenge pass |

## Source manifest

| ID | Source | Publisher / role | Type | URL or path | Checked | Use | Limitation |
|---|---|---|---|---|---|---|---|
| S-001 | Marketing Metric Accountability Protocol | MASB | Measurement standard | https://themasb.org/projects/marketing-metric-accountability/ | 2026-10-21 | Metric hierarchy and causal boundary | General marketing framework, not AI-specific |
| S-002 | The CMO Survey Topline Report 2026 | Duke / Deloitte / AMA | Current primary survey | https://cmosurvey.org/wp-content/uploads/2026/03/The_CMO_Survey-Topline_Report-2026.pdf | 2026-10-21 | Executive pressure and business-case context | Survey describes marketing broadly |
| S-003 | Generative AI performance report | Google Search Console | Official platform documentation | https://support.google.com/webmasters/answer/16984139?hl=en | 2026-10-21 | Meaning and scope of Google AI impressions | Google-only; report fields can change |
| S-004 | AI Performance in Bing Webmaster Tools | Microsoft Bing | Official platform documentation | https://blogs.bing.com/webmaster/2026/2/Introducing-AI-Performance-in-Bing-Webmaster-Tools-Public-Preview/ | 2026-10-21 | Citation, page and grounding-query limits | Preview product; sampled and aggregated data |
| S-005 | Findrix methodology | Findrix | Live product source | https://www.findrix.ai/methodology | 2026-10-21 | Per-engine reporting, fixed questions, ranges and reruns | Product-owned methodology; behavior needs owner review before release |
| S-006 | Findrix product page | Findrix | Live product source | https://www.findrix.ai/product | 2026-10-21 | Current product/reporting capabilities | Product-owned source |
| S-007 | Findrix audience canon | Findrix | Internal customer evidence | `SMM/articles/canon/audience-canon.md` | 2026-10-21 | Trust, interpretation and decision-maker handoff | Qualitative sample; frequencies must retain denominators and limits |
| S-008 | Product core description | Findrix | Internal product canon | `SMM/articles/canon/product-core-description.md` | 2026-10-21 | Workflow and report objects | Requires product-owner verification |
| S-009 | Product methodology | Findrix | Internal methodology canon | `SMM/articles/canon/product-methodology.md` | 2026-10-21 | Measurement constraints and terminology | Proprietary method is not an industry standard |
| S-010 | Findrix Strategy Brief | Findrix | Internal strategy | `SMM/articles/strategy-sources/Findrix-Strategy-Brief.pdf` | 2026-10-21 | Commercial hypotheses and proposed proof artifacts | Discovery only; not public evidence by itself |
| S-011 | GEO Competitor Landscape | Findrix | Internal market audit | `SMM/articles/strategy-sources/Findrix-GEO-Competitor-Landscape.pdf` | 2026-10-21 | Hypotheses about mention/citation budget paths | Dated category sample; not universal |

## Real-material inventory

| Artifact ID | Artifact | Source | What it shows | Publication status | Intended use |
|---|---|---|---|---|---|
| A-001 | Customer trust pattern: 14 of 15 respondents distrust absolute AI-visibility numbers; six cross-check tools or sources | S-007 | Provenance and reproducibility are part of report value | Internal field evidence; paraphrase and preserve limits | Opening problem and reporting-integrity section |
| A-002 | Customer action pattern: 11 of 15 respondents see numbers but do not know what to do first | S-007 | A dashboard can measure correctly and still fail the budget decision | Internal field evidence; paraphrase and preserve limits | Decision-first argument |
| A-003 | Executive decision table | Editorial synthesis from S-001–S-009 | Connects finding, evidence tier, exposure, owner, budget action and next test | Original Findrix framework | Main practical artifact |
| A-004 | Platform metric comparison | S-003, S-004 | Google impressions and Bing citations answer different questions and neither equals ROI | Public, paraphrased | Metric-boundary section |

## Evidence ledger

| Claim ID | Claim | Kind | Source | Checked | Status | Intended use | Limitation |
|---|---|---|---|---|---|---|---|
| C-001 | In the 2026 CMO Survey, 86.3% of respondents selected stronger marketing performance tracking and 75.0% selected demonstrating financial impact as actions used to show marketing value to other functions. | survey result | S-002 | 2026-10-21 | approved | Establish executive reporting pressure | N=248; respondents could select multiple actions; marketing-wide, not AI-specific |
| C-002 | MASB separates intermediate marketing outcomes from financial cash-flow drivers and requires a conceptual and, where material, validated causal link before a metric supports a financial claim. | measurement standard | S-001 | 2026-10-21 | approved | Define why visibility is not automatically ROI | Framework, not proof that a particular metric predicts revenue |
| C-003 | Google’s generative AI report records impressions when links to a property are shown in supported generative Search features and groups them by page, country, date and device. | platform metric definition | S-003 | 2026-10-21 | approved | Show the exact observation Google provides | Does not measure every brand mention, recommendation or financial outcome |
| C-004 | Bing states that citation counts, average cited pages and page-level citation activity do not indicate ranking, authority, placement or a page’s role in an individual answer; grounding queries are sampled. | platform metric limitation | S-004 | 2026-10-21 | approved | Demonstrate why platform numbers need interpretation | Bing preview and supported surfaces only |
| C-005 | Findrix reports engines separately, freezes the approved question set, prints uncertainty ranges, distinguishes missing data from zero and reruns the same set after changes. | product behavior | S-005, S-008, S-009 | 2026-10-21 | pending product-owner review | Product section and disclosure pattern | Do not present proprietary rules as universal standards |
| C-006 | In Findrix customer research, 14 of 15 respondents distrusted absolute numbers and six independently used cross-checking to regain confidence. | buyer evidence | S-007 | 2026-10-21 | approved with sample limit | Make provenance and reproducibility central | Qualitative, non-representative sample |
| C-007 | In the same customer research, 11 of 15 respondents saw numbers but lacked a clear next action. | buyer evidence | S-007 | 2026-10-21 | approved with sample limit | Support decision-first report design | Qualitative, non-representative sample |
| C-008 | The most frequent explicit trust check in the internal interviews was where prompts came from; the canon records four such cases. | buyer evidence | S-007 | 2026-10-21 | approved with sample limit | Put prompt origin in the main report | Internal sample; not a market prevalence estimate |
| C-009 | A single blended score can summarize but cannot by itself allocate budget because engine movement, factual accuracy, mentions, citations and business outcomes answer different questions. | editorial synthesis | C-002–C-008 | 2026-10-21 | approved as synthesis | Core non-obvious finding | Must be framed as a decision rule, not a platform law |
| C-010 | A factual correction may justify action without a visibility increase when the claim is commercially material and repeatedly observed on buyer-relevant questions. | editorial synthesis | S-001, S-007, S-010 | 2026-10-21 | approved with boundary | Risk/correction branch | No universal legal or financial value; materiality must be assessed |
| C-011 | A visibility increase can support the next controlled investment decision but cannot be described as ROI without an observed or validated link to a business cash-flow driver. | synthesis from standard | S-001, S-002 | 2026-10-21 | approved | Causal-confidence section | Some pilot programs may legitimately use visibility as their milestone, but not as financial return |

## Contradictions and resolutions

| ID | Tension | Resolution | Article treatment |
|---|---|---|---|
| X-001 | Executives want a simple headline; the evidence requires separation and uncertainty. | Lead with one recommendation, not one blended metric. Put the arithmetic and range directly below the recommendation. | Decision summary first, audit trail second. |
| X-002 | A visibility increase is a valid pilot milestone but is not ROI. | Label it an intermediate outcome and state the next business validation required. | Use an evidence ladder rather than rejecting visibility metrics. |
| X-003 | Provenance detail can build trust but overload an executive report. | Show a compact method line: engines, question set, period, repetitions/range and any trend break. Link to the detailed method. | Keep methodology visible but brief. |
| X-004 | Factual errors feel urgent, but not every wrong answer deserves budget. | Prioritize only repeated errors on commercially material buyer questions, with the source and owner identified. | Add a materiality gate before correction funding. |
| X-005 | Internal strategy proposes distinct mention and citation budgets. | Use this as a diagnostic hypothesis, not a universal market law. Budget follows the source gap observed in the company’s own data. | Exclude category-wide percentages and deterministic channel prescriptions. |

## Research memo

### What the sources agree on

- Marketing measurement is useful when it supports a pending action and can be connected to a business outcome.
- Platform-native AI metrics have precise scopes and explicit limits.
- Visibility, citations and impressions are observations or intermediate outcomes, not financial return by themselves.
- A report needs both a concise recommendation and enough provenance to survive scrutiny.

### What surprised us

- The best headline for an executive report is a decision, not a score.
- A factual correction can be the strongest budget case even when share of voice is unchanged.
- Provenance is not merely methodology housekeeping; in Findrix customer research it is a recurring trust checkpoint.
- A point estimate can be easier to present yet less useful for allocating money than a range with a clear decision threshold.

### Common failed assumption

The common reporting pattern starts with every available metric and asks the executive to infer a decision. The stronger pattern starts with the decision, shows the minimum evidence supporting it and states what remains unproven.

### Priority rule

Prioritize findings by business exposure and evidence strength, not by dashboard prominence: material factual risk first, then stable movement on buyer-relevant questions, then unresolved directional signals that merit an experiment, and finally descriptive metrics that require no budget change.

### What remains unknown

- The financial value of a change in AI visibility for a particular company without its conversion and revenue data.
- Universal budget splits between owned content, technical work and third-party corroboration.
- The causal effect of any one page or placement without an appropriate experimental design.
- Whether internal category-audit patterns generalize beyond their dated sample.

## Non-obvious findings

| Finding ID | Finding | Evidence | Action consequence |
|---|---|---|---|
| F-001 | The reporting unit is the pending budget decision, not the available metric. | C-001, C-002, C-007 | Begin with maintain, redirect, fund correction, fund experiment or pause. |
| F-002 | AI visibility is an intermediate outcome; a positive movement can justify another investment step without proving ROI. | C-002, C-011 | Label evidence tier and state the missing business validation. |
| F-003 | A commercially material factual error can deserve funding even when share of voice is flat. | C-010, X-004 | Add a correction-risk branch separate from growth reporting. |
| F-004 | Provenance and uncertainty belong beside the recommendation because they determine whether the number survives scrutiny. | C-003–C-008 | Include a compact method and confidence line on page one. |
| F-005 | One blended score cannot allocate budget because the underlying observations imply different owners and interventions. | C-003–C-005, C-009 | Keep engine, accuracy, source and business-outcome views separable. |
| F-006 | The most honest executive output is a decision with a next validation, not a claim that every visibility change caused revenue. | C-002, C-011 | End every funding recommendation with the measurement that can confirm or reject it. |

## Editorial thesis

An executive AI visibility report should function as a decision memo: separate direct observations, intermediate marketing outcomes and financial results; show provenance and uncertainty beside the recommendation; and connect each signal to one budget action and the next evidence required. A visibility gain can justify the next controlled investment, but it is not ROI until the business link is demonstrated.

## Exclusions

- AI Share of Voice calculation methodology and formula comparison.
- Universal budget percentages or channel allocations.
- Unvalidated Findrix pilot uplift figures.
- Category-wide causal claims from the internal competitor audit.
- Proprietary attribution steps presented as an industry standard.
- Prompt-volume estimates for ChatGPT or other AI engines.
- Generic executive-dashboard software recommendations.
- More than three article examples.

## Research gate

- [x] Current primary measurement and platform sources collected.
- [x] Internal customer evidence and product canon included.
- [x] Strategy hypotheses separated from public evidence.
- [x] Counterevidence and decision boundaries documented.
- [x] At least three non-obvious findings supported.
- [x] One practical artifact specified.
- [ ] Product owner review required before public release of Findrix behavior claims.
