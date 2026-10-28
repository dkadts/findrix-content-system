# Topic package: AI Share of Voice — Which measurement method is defensible?

## Review metadata

| Field | Value |
|---|---|
| Outline status | APPROVED |
| Human reviewer | Danil |
| Approval date | 2026-10-19 |
| Article slug | ai-share-of-voice-defensible-methodology |
| Body target | About 10,000 characters including spaces |
| Length exception | No |
| Research dossier | `SMM/articles/research/ai-share-of-voice-defensible-methodology/research-dossier.md` |
| NotebookLM notebook | `73fa9c8e-8123-4673-9913-91f978b1d8ea` |

## Reader problem

AI Share of Voice sounds like a standard metric, but different tools calculate it differently. A marketer choosing a measurement method cannot tell what each percentage actually represents, whether results from different tools are comparable, or whether a reported change reflects brand visibility or the measurement setup.

The reader needs a decision framework: define what must be measured, compare how each method constructs the number, and choose the method that can support that specific claim.

## Editorial question

What must an AI Share of Voice method disclose and control before a marketing team can use its number to compare brands or claim that visibility changed?

## Non-obvious findings

1. **There is no universally defensible AI SoV formula.** Defensibility depends on the claim and business decision.
2. **The denominator can change the meaning while the underlying AI answers stay identical.** Response rate, tracked-brand mention share and weighted exposure are not interchangeable.
3. **Prompt breadth and repeated runs solve different uncertainty problems.** Breadth estimates market coverage; repeats estimate answer noise and change.
4. **A stable-looking trend can be invalid.** Prompt, competitor, weighting, engine or model changes require a new baseline or explicit normalization.
5. **Google-search-weighted SoV is modeled exposure, not measured AI audience reach.** It can be useful if the claim remains narrow.
6. **Explainability is part of measurement quality.** A metric that cannot be recomputed or explained is weak for client and executive reporting.

## Editorial thesis

The defensible AI Share of Voice method is the one whose claim matches its denominator, whose prompt and competitor sample is explicit, whose engines remain separable, and whose changes exceed measured noise under a versioned design.

## Main practical artifact

**AI SoV Method Defensibility Matrix**

| Method | What it answers | Defensible use | Invalid interpretation |
|---|---|---|---|
| Response visibility | In what share of tracked answers did the brand appear? | Inclusion within a defined prompt portfolio | Competitive market share |
| Tracked-brand mention share | What share of all tracked-brand mentions belonged to the brand? | Competitive prominence inside a fixed prompt and competitor set | Actual audience reach |
| Search-weighted exposure | What share of modeled exposure belonged to the brand after applying search-demand weights? | Directional media/exposure modeling | Measured AI impressions or prompt frequency |
| Composite visibility index | How does the brand trend inside one platform's scoring system? | Internal directional comparison within an unchanged method | Independently reproducible SoV |

## Example plan

Use one explicitly hypothetical Brand A dataset across the article. These are calculations, not market observations.

| Example | Placement | Practical job | Evidence or label |
|---|---|---|---|
| 1. Same answers, different denominators | Opening / H2 1 | Show why 30% response visibility and 50% mention share can both be correct | A-002; hypothetical calculation |
| 2. Competitor added to the denominator | H2 5, competitor set | Show how SoV can fall from 50% to 30% without any answer changing | A-002; hypothetical recalculation |
| 3. Engine weighting changes | H2 5, engine and model | Show how a blended score can move while both engine-level results remain fixed | A-002; hypothetical recalculation |

## Reader journey

| Stage | Reader question | Conclusion | Reader action |
|---|---|---|---|
| 1 | Why do tools disagree? | They often calculate different constructs under one label. | Stop comparing headline percentages. |
| 2 | What should the metric help decide? | Inclusion, competitive prominence and modeled exposure are different jobs. | Write the decision in one sentence. |
| 3 | Which calculation matches that decision? | Each metric family has a defensible and an indefensible use. | Choose the metric family. |
| 4 | Why are visibility level and movement different? | Prompt breadth measures coverage; repeated observations measure noise and change. | Design both layers separately. |
| 5 | Can the measurement design support the claim? | Prompts, competitors, engine/model and version history define the measured market. | Audit inputs and rebaseline after material changes. |
| 6 | Which final configuration should be used? | Seven audit questions map the decision to a method and reporting grade. | Classify the setup as reporting-grade, directional-only or uninterpretable. |
| 7 | How is this operationalized in Findrix? | Findrix uses tracked-brand mention share with additional sampling and uncertainty controls. | Evaluate the product against the same independent framework. |

## Section cards

### H2: AI Share of Voice is not one metric

- **Question:** Why can two credible tools return different SoV numbers for the same brand?
- **Answer:** They may calculate response presence, mention share, modeled impression share or a composite index.
- **Evidence:** C-001–C-007.
- **Artifact:** Method matrix plus one hypothetical 100-answer calculation.
- **Reader output:** Never compare percentages before matching numerator, denominator and weights.
- **Findrix role:** None.

### H2: Start with the decision the number must support

- **Question:** What should be defined before choosing a formula?
- **Answer:** Whether the number must measure inclusion, competitive prominence, modeled exposure or an internal trend.
- **Evidence:** C-001–C-006.
- **Artifact:** One-sentence metric contract: “We use this number to decide ___; it does not measure ___.”
- **Reader output:** A precise claim the method must support.
- **Findrix role:** None.

### H2: Three defensible methods, for three different claims

- **Question:** When is each common method legitimate?
- **Answer:** Response rate fits inclusion, mention share fits competitive prominence, and impression weighting fits explicitly modeled exposure.
- **Evidence:** C-001–C-007.
- **Artifact:** AI SoV Method Defensibility Matrix.
- **Reader output:** “Use when / do not use when” guidance; composite scores remain a separate directional-index sidebar.
- **Findrix role:** None.

### H2: Measuring a level and proving a change are different jobs

- **Question:** Why does estimating today's visibility require a different design from proving movement?
- **Answer:** Prompt breadth addresses market coverage; repeated observations and time windows address answer noise and change detection.
- **Evidence:** C-008–C-012.
- **Artifact:** Two-axis diagram: distinct prompts versus repeated observations.
- **Reader output:** No magic sample-size answer; each design choice gets a defined job.
- **Findrix role:** None.

### H2: A correct formula can still fail at the sample

- **Question:** Which setup choices can bias a valid formula or break a valid trend?
- **Answer:** Prompt origin, buyer-stage coverage, branded prompts, competitors, locale, engine/model and silent methodology changes define the result.
- **Evidence:** C-003, C-008–C-011 and C-013–C-016.
- **Artifact:** Sample-hygiene and rebaseline checklist; optional anonymized agency episode if approved.
- **Reader output:** A versioned baseline and explicit comparability boundary.
- **Findrix role:** None.

### H2: The defensible method-selection framework

- **Question:** What must be disclosed before acting, and which method fits the use case?
- **Answer:** Seven questions connect the business decision to a method and a reporting grade.
- **Evidence:** C-001–C-016.
- **Artifact:** Seven-question decision path covering claim, formula, prompt population, competitor set, engine/model, uncertainty and version history.
- **Reader output:** Reporting-grade, directional-only or uninterpretable verdict plus the matching method.
- **Findrix role:** One short bridge to the implementation section.

### H2: How Findrix measures AI Share of Voice

- **Question:** How does Findrix operationalize the independent framework?
- **Answer:** It uses tracked-brand mention share with non-branded prompts, one-count-per-brand-per-answer logic, separate engine lanes and ranges.
- **Evidence:** C-013–C-015; product owner reconfirmation required before release.
- **Artifact:** Apply the same seven questions to Findrix.
- **Reader output:** Product-method summary with explicit limits.
- **Findrix role:** Main product section, after the manual framework.

## Exclusions

- General GEO tactics, citation optimization, sentiment scoring and referral attribution.
- Causal attribution and Difference-in-Differences.
- Universal AI prompt frequency or universal minimum prompt count.
- Claims that one optimization caused SoV growth without a valid causal design.
- Ahrefs keyword clusters until Human Gate 1 is approved.

## Human Gate 1

- [x] Reader problem and editorial question approved.
- [x] Non-obvious findings approved or edited.
- [x] Editorial thesis approved or edited.
- [x] Reader journey approved or edited.
- [x] H2 topics and order approved or edited.
- [x] Method matrix approved.
- [x] Optional agency example approved or excluded.
- [x] Findrix disclosure level approved.
- [x] Scope and exclusions approved.

Reviewer notes:

- Exclude the anonymized agency methodology-change episode; use a transparent hypothetical 100-answer example instead.
- Confirm disclosure of branded-prompt exclusion and uncertainty controls.
- Keep composite visibility scores as a sidebar, not a fourth SoV formula.

Outline status: APPROVED
