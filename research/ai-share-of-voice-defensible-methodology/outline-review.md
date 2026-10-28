# Outline review: AI Share of Voice — Which measurement method is defensible?

Working research copy. The Human Gate 1 document lives at `SMM/articles/topics/ai-share-of-voice-defensible-methodology.md`.

## Review metadata

| Field | Value |
|---|---|
| Outline status | APPROVED |
| Prepared by | Codex |
| Human reviewer | Danil |
| Approval date | 2026-10-19 |
| Article slug | ai-share-of-voice-defensible-methodology |
| Body target | About 10,000 characters including spaces |
| Length exception | No |

## Reader problem

AI Share of Voice sounds like a standard metric, but different tools calculate it differently. A marketer choosing a measurement method cannot tell what each percentage actually represents, whether results from different tools are comparable, or whether a reported change reflects brand visibility or the measurement setup.

The reader needs a decision framework: define what must be measured, compare how each method constructs the number, and choose the method that can support that specific claim.

## Editorial question

What must an AI Share of Voice method disclose and control before a marketing team can use its number to compare brands or claim that visibility changed?

## Research design

- Official evidence required: exact formulas and limitations from current Ahrefs, Peec AI, Semrush, Scrunch and Findrix documentation.
- Field evidence required: published analysis of prompt breadth, repeated runs and time-window effects.
- Buyer evidence required: a real reporting failure caused by an unexplained methodology change; use only with permission.
- Counterargument required: a simple point estimate is adequate for a directional dashboard when its scope is explicit and the measurement design remains fixed.
- Product evidence required: current Findrix SoV denominator, exclusion of branded prompts, per-engine treatment and uncertainty ranges.

## Real-material inventory

| Artifact | Source | What it can show | Approved for publication? |
|---|---|---|---|
| Vendor metric-definition matrix | Ahrefs, Peec AI, Semrush, Scrunch, Findrix official docs | Same label, different estimands and denominators | Yes |
| Worked 100-answer example | Author calculation using published formulas | Identical raw answers can produce different percentages | Yes, label hypothetical |
| Seven-question defensibility audit | Research synthesis | A reusable buyer checklist | Yes |
| Agency methodology-change episode | Internal customer research | Explainability and versioning have a direct commercial consequence | Pending permission |

## Example plan

Use one explicitly hypothetical Brand A dataset across the article. These are calculations, not market observations.

| Example | Placement | Practical job | Evidence or label |
|---|---|---|---|
| 1. Same answers, different denominators | Opening / H2 1 | Show why 30% response visibility and 50% mention share can both be correct | A-002; hypothetical calculation |
| 2. Competitor added to the denominator | H2 5, competitor set | Show how SoV can fall from 50% to 30% without any answer changing | A-002; hypothetical recalculation |
| 3. Engine weighting changes | H2 5, engine and model | Show how a blended score can move while both engine-level results remain fixed | A-002; hypothetical recalculation |

## Non-obvious findings

1. **Finding:** There is no universally defensible AI SoV formula; defensibility is conditional on the decision and claim.  
   **Evidence:** C-001–C-007.  
   **Why it changes the reader's action:** The reader chooses an estimand before comparing tools.
2. **Finding:** The denominator can change the business meaning while the underlying AI answers remain identical.  
   **Evidence:** C-001–C-005 and worked example A-002.  
   **Why it changes the reader's action:** The reader compares numerator, denominator and weights before comparing percentages.
3. **Finding:** Prompt breadth and repeated runs solve different uncertainty problems and cannot replace each other.  
   **Evidence:** C-008–C-011.  
   **Why it changes the reader's action:** The reader designs both market coverage and repeat measurement instead of asking for one magic sample size.
4. **Finding:** A stable-looking trend is invalid when its prompt set, competitor set, weighting or engine mix changes silently.  
   **Evidence:** C-003, C-008, C-009, C-013–C-016.  
   **Why it changes the reader's action:** The reader versions the method and starts a new baseline after material changes.
5. **Finding:** Search-weighted SoV can be useful, but only as modeled exposure, not observed AI audience reach.  
   **Evidence:** C-003 and C-004.  
   **Why it changes the reader's action:** The reader keeps the proxy but narrows the claim.

## Editorial thesis

The defensible AI Share of Voice method is the one whose claim matches its denominator, whose prompt and competitor sample is explicit, whose engines remain separable, and whose changes exceed measured noise under a versioned design.

## Reader journey

| Stage | Reader state before | Question | Conclusion | Evidence and real material | Action | Why next |
|---|---|---|---|---|---|---|
| 1 | Assumes SoV is a standard percentage | Why do tools disagree? | They often calculate different constructs under one label. | A-001, A-002; C-001–C-007 | Stop comparing headline percentages | The reader needs to choose the construct |
| 2 | Wants the “best formula” | What decision must the metric support? | Inclusion, competitive prominence and modeled exposure are different jobs. | A-001; C-001–C-006 | Write the decision in one sentence | The chosen job determines the denominator |
| 3 | Knows the claim to estimate | Which common calculation matches it? | Response rate, tracked-brand mention share and weighted exposure answer different questions; composite scores are platform-specific indices. | A-001, A-002; C-001–C-007 | Choose the metric family | A correct formula still needs a defensible uncertainty design |
| 4 | Understands the formula | Why are a visibility level and a change not the same measurement job? | Prompt breadth estimates coverage; repeated runs and time windows estimate answer noise and movement. | C-008–C-012 | Separate the two uncertainty problems | The reader can now inspect the inputs that create both estimates |
| 5 | Has a baseline and trend | Can the measurement design support either claim? | Prompt origin, intent mix, branded split, competitors, engine/model and version history define the measured market. | C-008–C-016; optional A-004 | Audit the full design and rebaseline after material changes | The reader can now make a final method choice |
| 6 | Can evaluate methods | Which configuration fits the use case? | A seven-question framework maps the reader's decision to a method and a reporting grade. | A-001, A-003 | Choose method by decision, not vendor label | The independent framework is complete |
| 7 | Knows the manual standard | How is this operationalized at scale? | Findrix uses tracked-brand mention share with non-branded prompts, per-engine lanes and ranges. | C-013–C-015 | Evaluate Findrix against the same framework | Product appears as the tool solution, not the premise |

## Section cards

### H2: AI Share of Voice is not one metric

- **Question:** Why can two credible tools return different SoV numbers for the same brand?
- **One-sentence answer:** Because response presence, mention share, modeled impression share and composite visibility scores estimate different things.
- **Role in argument:** Break the false assumption that SoV is standardized.
- **Approved claim IDs:** C-001–C-007.
- **Real example or artifact:** A-001 plus the 100-answer worked example A-002.
- **Practical output:** A rule: do not compare percentages before matching the numerator, denominator and weights.
- **Findrix role, if any:** None.
- **Transition:** If there is no universal formula, the reader must start from the decision.
- **Why this deserves an H2:** It resolves the central conceptual error behind the buyer's confusion.

### H2: Start with the decision the number must support

- **Question:** What should the reader define before choosing a method?
- **One-sentence answer:** Decide whether the number must measure inclusion in a prompt set, competitive prominence, modeled exposure or only an internal directional index.
- **Role in argument:** Reframe method selection around the estimand and business use.
- **Approved claim IDs:** C-001–C-006.
- **Real example or artifact:** First four columns of A-001.
- **Practical output:** A one-sentence metric contract: “We use this number to decide ___; it does not measure ___.”
- **Findrix role, if any:** None.
- **Transition:** Once the claim is fixed, inspect how each method creates the number.
- **Why this deserves an H2:** It gives the reader the criterion for the comparison that follows.

### H2: Three defensible methods, for three different claims

- **Question:** When is each common method legitimate?
- **One-sentence answer:** Response rate fits inclusion, mention share fits competitive prominence inside a defined prompt portfolio, and impression weighting fits explicitly modeled exposure.
- **Role in argument:** Deliver the main buyer-guide comparison without declaring a universal winner.
- **Approved claim IDs:** C-001–C-007.
- **Real example or artifact:** Full A-001 matrix and A-002 calculation.
- **Practical output:** “Use when / do not use when” table for each method; composite scores treated separately as platform-specific directional indices.
- **Findrix role, if any:** None.
- **Transition:** A correct formula can still produce an indefensible claim if the sample is weak.
- **Why this deserves an H2:** This is the article's central practical comparison.

### H2: Measuring a level and proving a change are different jobs

- **Question:** Why does estimating today's visibility require a different design from proving that visibility changed?
- **One-sentence answer:** Prompt breadth addresses coverage across the market, while repeated observations and time windows address answer noise and change detection.
- **Role in argument:** Separate the two uncertainty problems before asking the reader to audit the sample.
- **Approved claim IDs:** C-008–C-012.
- **Real example or artifact:** A two-axis diagram: more distinct prompts versus more repeated observations.
- **Practical output:** A rule assigning each design choice to either level estimation or change detection.
- **Findrix role, if any:** None.
- **Transition:** With both uncertainty sources clear, inspect the measurement inputs that can invalidate either result.
- **Why this deserves an H2:** It carries the strongest non-obvious research finding and prevents a magic-sample-size answer.

### H2: A correct formula can still fail at the sample

- **Question:** Which setup choices can bias a valid formula or break a valid trend?
- **One-sentence answer:** Prompt origin, buyer-stage coverage, branded prompts, competitor set, locale, engine/model and silent methodology changes define the result.
- **Role in argument:** Move from arithmetic validity to sampling and longitudinal validity.
- **Approved claim IDs:** C-003, C-008–C-011, C-013–C-016.
- **Real example or artifact:** A-003; branded versus non-branded contrast; optional A-004 if publication is approved.
- **Practical output:** Sample-hygiene checks plus a versioning and rebaseline rule.
- **Findrix role, if any:** None.
- **Transition:** The reader now has every input needed for one final decision framework.
- **Why this deserves an H2:** It shows why correct arithmetic cannot rescue an undefined or drifting measurement population.

### H2: The defensible method-selection framework

- **Question:** What should the reader choose, and what minimum disclosure is required before acting?
- **One-sentence answer:** Seven audit questions map the business decision to response rate, tracked-brand mention share, weighted exposure or a directional composite score.
- **Role in argument:** Merge verification and method choice into one reusable decision instrument.
- **Approved claim IDs:** C-001–C-016.
- **Real example or artifact:** A-001 as the method matrix and A-003 as the seven-question decision path.
- **Practical output:** A verdict for each setup: reporting-grade, directional-only or not interpretable, followed by the matching use case.
- **Findrix role, if any:** One short bridge: Findrix chooses the controlled competitive-tracking use case.
- **Transition:** Apply the same independent framework to the product implementation.
- **Why this deserves an H2:** This is the main take-away and resolves the choice promised by the title without repeating the audit.

### H2: How Findrix measures AI Share of Voice

- **Question:** How does Findrix operationalize the defensibility standard?
- **One-sentence answer:** It uses the tracked-brand mention-share family with non-branded prompts, one-count-per-brand-per-answer logic, separate engine lanes and ranges.
- **Role in argument:** Present Findrix as the tool solution after the manual framework is complete.
- **Approved claim IDs:** C-013–C-015.
- **Real example or artifact:** Apply A-003 to Findrix and show which questions the public method answers.
- **Practical output:** A transparent product-method summary plus explicit limits.
- **Findrix role, if any:** Main product section.
- **Transition:** Final recommendation: demand a method you can explain, reproduce and version.
- **Why this deserves an H2:** It connects the independent buyer framework to the product without turning the article into a disguised pitch.

## Exclusions

- Topics deliberately excluded: general GEO optimization, citation acquisition, sentiment methodology, referral attribution and revenue causality.
- Claims not strong enough: any universal AI prompt frequency, universal minimum prompt count or claim that one fix caused a SoV increase without a valid design.
- Keyword clusters not used: pending Human Gate 1 and Ahrefs collection.
- Product capabilities not relevant: audits, content fixes, fact checker and off-site workflows except where needed for a one-sentence product context.

## Human decision

- [x] Non-obvious findings approved or edited.
- [x] Editorial thesis approved or edited.
- [x] Reader journey approved or edited.
- [x] H2 topics and order approved or edited.
- [x] Real examples approved for use.
- [x] Findrix placement approved.
- [x] Scope and exclusions approved.

Reviewer notes:

- Decide whether to use the anonymized agency episode A-004 or keep the opening entirely public and hypothetical.
- Confirm that the product section may disclose exclusion of branded prompts and the described level of uncertainty treatment.
- Confirm that composite visibility scores remain a separate directional-index sidebar rather than a fourth SoV formula.

Outline status: APPROVED
