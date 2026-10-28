# AI Share of Voice: Which Measurement Method Is Defensible?

Two dashboards can process the same AI answers and report 30% and 50% Share of Voice for the same brand. Neither calculation has to be wrong.

One may measure how often the brand appears. The other may measure the brand's share of all tracked-brand mentions. A third may weight the answers by estimated search demand. The percentages look comparable because they carry the same label, but they support different claims.

**TL;DR**

There is no universally correct AI Share of Voice formula. A defensible method matches a stated decision, discloses its numerator and denominator, makes the prompt and competitor sample inspectable, keeps engines separable and measures enough repeated observations to distinguish movement from answer noise.

## AI Share of Voice is not one metric

**Worked example 1: Same answers, different denominators.**

Take a deliberately simple set of 100 AI answers. Brand A appears in 30, Brand B in 20 and Brand C in 10. The remaining 40 mention none of the tracked brands. Each answer in this example contains at most one tracked brand.

Response visibility reports Brand A at **30%**:

`30 answers mentioning Brand A / 100 tracked answers`

Tracked-brand mention share reports **50%**:

`30 Brand A mentions / 60 mentions of all tracked brands`

The answers did not change. The denominator did. The first result describes inclusion across a prompt portfolio. The second describes competitive prominence among selected brands. Neither measures audience reach or market share.

![The same AI answers produce different Share of Voice percentages when the denominator changes](../banners/ai-share-of-voice-defensible-methodology/preview/01-same-answers-different-denominator.png)

Current tools use both approaches. Peec separates response visibility from mention share, while Scrunch calculates against a tracked competitive set. Ahrefs uses estimated-impression weighting. Semrush publishes a normalized AI Visibility Score as a directional index.

These are different constructs sold under overlapping language. “LLM Share of Voice” and “Share of Voice in AI search” are not comparable until their formulas and inputs match.

## Start with the decision the number must support

Before choosing a formula, write a metric contract:

> We use this number to decide ______. It does not measure ______.

If the decision is whether the brand appears across discovery questions, use response visibility. If it is how prominently the brand appears beside fixed competitors, use mention share. If the team wants to model where visibility may carry more demand, a weighted method can help, provided the weighting assumption remains visible.

This prevents a common escalation in meaning. “Our share of mentions in these tracked answers” often reaches an executive deck as “our share of the AI market.” No evidence was added along the way. Only the label became broader.

## Three defensible methods for three different claims

The question of how to measure AI Share of Voice has no useful answer until the intended claim is fixed.

| Method | What it answers | Defensible use | Invalid interpretation |
|---|---|---|---|
| Response visibility | In what share of tracked answers did the brand appear? | Inclusion within a defined prompt portfolio | Competitive market share |
| Tracked-brand mention share | What share of all tracked-brand mentions belonged to the brand? | Competitive prominence inside a fixed prompt and competitor set | Actual audience reach |
| Search-weighted exposure | What share of modeled exposure belonged to the brand after applying demand weights? | Directional exposure modeling | Measured AI impressions or prompt frequency |

![Response visibility, mention share and modeled exposure support different claims](../banners/ai-share-of-voice-defensible-methodology/preview/02-three-methods-three-claims.png)

Response visibility is easy to inspect because the answers sit behind the percentage. Its limit is the prompt portfolio: a narrow set produces a narrow claim.

Mention share is suitable for competitive benchmarking, but the competitor list is part of the denominator. Add a weak competitor or remove a category leader and the percentage can rise without any change in brand visibility.

Search weighting acknowledges that topics may differ in commercial importance. Ahrefs also states that Google search volume is a modeling input, not a validated measure of AI prompt frequency. The result may represent modeled exposure. It should not be presented as observed AI reach.

Composite indexes belong in a separate category. They can track direction inside one platform, but they should not be compared with response rates or mention shares as if all three measured the same object.

Choosing the formula settles what the number means. It does not prove that movement in the number is real.

## Measuring a level and proving a change are different jobs

A broad prompt portfolio estimates where the brand stands. Repeated observations help determine whether that position changed. More of one does not replace the other.

- **Distinct prompts test coverage.** Do the questions represent the market, buyer stages and use cases the report claims to cover?
- **Repeated runs test answer variation.** Does the result survive another collection using the same design?
- **Repeated time windows test persistence.** Is the movement still visible after one noisy snapshot?

Prompt wording can materially change model behavior, as research in the [ACL Anthology](https://aclanthology.org/2023.findings-emnlp.679/) shows. Peec's published prompt-tracking analysis also distinguishes prompt-selection variance from run-to-run variance. Even OpenAI describes seed-based consistency as best effort rather than guaranteed in its [API reference](https://platform.openai.com/docs/api-reference/chat/object).

A narrow portfolio repeated many times can measure the wrong slice precisely. A broad portfolio run once can cover the right territory without showing whether a small movement is signal or noise. There is no universal prompt count that solves both problems.

For AI Share of Voice tracking, report a range around the estimate and define when movement is large enough to call. The [NIST handbook](https://www.itl.nist.gov/div898/handbook/prc/section2/prc241.htm) documents the Wilson interval as one option for proportions.

## A correct formula can still fail at the sample

The formula is usually the easiest part to audit. Five setup choices quietly determine what it describes.

1. **Prompt population.** Record where prompts came from, which buyer stages they cover and whether near-duplicates inflate apparent breadth.
2. **Branded split.** “Is Brand A good?” starts with awareness supplied. “What is the best platform for this job?” tests whether the brand enters an unprompted recommendation. Published vendor analysis recommends separating these groups.
3. **Competitor set.** Name every tracked brand and version the list. A material addition or removal requires a new baseline or a historical recomputation.

   **Worked example 2: A new competitor changes the past.** In the opening calculation, Brand A owns 30 of 60 tracked-brand mentions, or 50%. Suppose Brand D was already present 40 times in those same answers but was not tracked. Adding it to the denominator changes Brand A to 30 of 100 mentions, or 30%. Brand A did not lose visibility. The market definition changed.

4. **Engine and model.** Keep ChatGPT, Gemini, Perplexity and other engines visible rather than hiding opposing movement in one blended score.

   **Worked example 3: A blended score moves while engines stay still.** Suppose Brand A is at 30% in one engine and 10% in another. An equal blend reports 20%. Changing the weights to 75% and 25% raises the blend to 25%, even though neither engine result moved. The methodology created the trend.
5. **Weighting and method version.** Preserve changes to prompt weights, parsing, aliases and deduplication rules. An improved method still breaks comparability when historical results are left untouched.

A stable chart can therefore be methodologically broken. If its prompt set, competitors, engine mix or weighting changed silently, the line may describe several different markets joined together.

## The defensible method-selection framework

Before accepting a reported percentage, ask seven questions:

![Audit the prompts, competitors, engines, repeats and method version behind the metric](../banners/ai-share-of-voice-defensible-methodology/preview/03-audit-the-measurement-design.png)

1. What decision will this number support: inclusion, competitive prominence, modeled exposure or an internal trend?
2. What exactly is the numerator: answers, mentions, citations, estimated impressions or a composite score?
3. What exactly is the denominator?
4. What population do the prompts represent, and how are branded prompts handled?
5. Which competitors define the market?
6. Are engines, collection windows and method versions separable?
7. How is movement distinguished from normal answer noise?

The answers produce three useful grades:

- **Reporting-grade:** the claim, formula, sample, competitors, engines, uncertainty and version history are disclosed.
- **Directional-only:** the setup is stable, but uncertainty or full reproducibility is missing.
- **Uninterpretable:** the denominator, sample or method changes cannot be reconstructed.

This framework does not crown one formula. It tests whether the claim can survive a client or executive question. A simple percentage with visible inputs is more defensible than a sophisticated score nobody can explain.

## How Findrix measures AI Share of Voice

The manual process becomes expensive across multiple products, markets and engines. Someone has to maintain the prompts and competitors, store raw answers, repeat measurements and preserve the method version behind every chart.

[Findrix](https://www.findrix.ai/methodology) uses tracked-brand mention share: the brand's mentions as a share of mentions for the brand plus named competitors. Branded prompts are excluded from this calculation. Results remain separate by engine rather than being blended into one cross-platform score.

Findrix also gives distinct prompts and repeated runs different jobs. Prompt breadth supports coverage; repeats estimate variation inside that prompt set. Results are reported as ranges, so a small numerical difference is not automatically treated as a clear competitive gap.

The claim remains narrow: competitive prominence inside a defined non-branded prompt portfolio, competitor set and engine. It is not measured audience reach, causal business impact or a number that can be compared directly with a tool using another denominator.

When the next SoV chart arrives, ask for its numerator, denominator, prompts, competitors, engine lanes, repeat design and method version. If those pieces cannot be shown, treat the percentage as directional rather than a number the business can defend.

# Sources

- Ahrefs: *AI Visibility Metrics* and *Brand Radar Methodology*. URLs retained in the internal dossier.
- Peec AI: *AI Instructions* and *The key to prompt tracking*. URLs retained in the internal dossier.
- Semrush: *AI Visibility Toolkit data and methodology*. URL retained in the internal dossier.
- Scrunch: *How AI Share of Voice is measured*. URL retained in the internal dossier.
- [Findrix Methodology](https://www.findrix.ai/methodology)
- [NIST/SEMATECH: Confidence intervals for a proportion](https://www.itl.nist.gov/div898/handbook/prc/section2/prc241.htm)
- [ACL Anthology: Demystifying Prompts in Language Models via Perplexity Estimation](https://aclanthology.org/2023.findings-emnlp.679/)
- [OpenAI API reference: seed and system fingerprint](https://platform.openai.com/docs/api-reference/chat/object)

# [Facts appendix: internal, remove before publishing]

| Article claim | Evidence |
|---|---|
| Response visibility and mention share are different constructs | C-001, C-002, C-007 |
| Ahrefs uses estimated-impression weighting and search demand is a modeling proxy | C-003, C-004 |
| Semrush publishes a normalized directional visibility score | C-005, C-006 |
| Prompt breadth and repeated runs address different uncertainty | C-008, C-010, C-011 |
| Branded and non-branded prompts require separate treatment | C-009, C-014 |
| Wilson intervals can be used for binomial proportions | C-012 |
| Findrix uses tracked-brand mention share, separate engine lanes and ranges | C-013, C-015 |
| The three worked calculations are hypothetical extensions of one answer set and use published formula families | A-002 |
| The seven-question audit is an editorial synthesis, not an external standard | A-003, C-001 through C-016 |

# [Check before publishing]

- Re-open C-001 through C-007 and C-010 because vendor and platform methodology pages are volatile.
- Reconfirm with the product owner that branded prompts remain excluded from Findrix SoV and that the public description of ranges and separate engine lanes is current.
- Confirm the exact brand-mention deduplication rule before adding any statement about one count per brand per answer. This draft deliberately omits that unverified detail.
- Keep the hypothetical 100-answer example labelled as a calculation, not observed market data.
- Remove the facts appendix and this checklist only after Human Gate 2.
