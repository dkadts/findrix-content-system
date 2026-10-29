# Topic package: How AI Search Engines Retrieve and Cite Sources

Approved topic package, refreshed 2026-10-29. Supersedes the 2026-10-21 package approved by Danil (preserved in git history and in `research/how-ai-search-engines-retrieve-and-cite-sources/outline-review-v1-2026-10-21.md`). Research dossier: `research/how-ai-search-engines-retrieve-and-cite-sources/research-dossier.md`.


Refresh of the outline approved by Danil on 2026-10-21. The previous version is preserved as `outline-review-v1-2026-10-21.md`. The thesis changes from diagnosis-first to mechanism-first, so the article returns to Human Gate 1.

## Review metadata

| Field | Value |
|---|---|
| Outline status | APPROVED |
| Prepared by | Claude (pipeline refresh, 2026-10-29) |
| Human reviewer | Evgenia |
| Approval date | 2026-10-29 |
| Article slug | how-ai-search-engines-retrieve-and-cite-sources |
| Body target | About 10,000 characters including spaces |
| Length exception | Yes: up to 20,000 characters approved by Evgenia on 2026-10-29 (mechanism detail from verified sources, no padding) |

## Reader problem

When an in-house or agency marketer sees competitors cited in ChatGPT, Google AI Mode or Gemini answers, they need to understand how each engine turns a buyer's prompt into searches, picks sources and shows links, so they can decide which engine-specific lever to work on and how to read citation reports without comparing unlike units.

## Editorial question

What actually happens between a buyer's prompt and the links in an AI answer, where do ChatGPT, Google AI Mode and Gemini diverge, and which of those steps can a brand influence?

## Research design

- Official evidence required: search decision, query rewriting and fan-out (R-01a, R-02a, R-04, R-05, R-07); retrieval pools and crawlers (R-09, R-11, R-12a, R-14–R-18); citation mechanics (R-26–R-29a).
- Field evidence required: Findrix Radar golden set v2 (S-015): links per answer, placement, cross-engine overlap, source concentration, brand-owned share, ghost citations.
- Buyer evidence required: none new; reader problem follows the audience canon (in-house SEO/content and agencies comparing engines).
- Counterargument required: display changes fast (R-31); one run per question (S-015); retrieval dominance is a ChatGPT-centric preprint (S-009).
- Product evidence required: Findrix Product Features (S-031); Query fan-out live status needs product-owner confirmation (X-009).

## Real-material inventory

| Artifact | Source | What it can show | Approved for publication? |
|---|---|---|---|
| A-010 Radar golden set v2 citation stats | S-015 | Links per answer, placement (ChatGPT), share of answers with links, cross-engine URL overlap, source concentration, brand-owned share, ghost citations | Placement table approved by Evgenia on 2026-10-29; other figures pending this gate |
| A-011 Findrix Query fan-out screen for one real question | Findrix product (if P-06a confirmed) | The actual searches an engine ran for a buyer question and the pages it opened | Pending: needs a client-safe or Radar question and product-owner confirmation |
| A-013 Fan-out illustration for one buyer prompt | Built from patent variant types (S-034, C-031) | What sub-searches look like | Illustration, labelled as such; no observed run (Evgenia, 2026-10-29) |
| A-012 One Radar question traced across three engines | S-015 raw export (to be pulled) | Same question, different cited domains and placement per engine | Pending: needs the export and choice of question |

## Example plan

| Example | Placement | Practical job | Evidence or label |
|---|---|---|---|
| One real buyer question from the Radar golden set (A-012), e.g. a "best [service] in [city]" question from an AU niche | Opening, then H2 2, 3, 6 | Shows the same question being searched, sourced and linked differently by each engine | observed (pending export) |
| Radar aggregate tables (A-010) | H2 3, 4, 5, 6 | Turns single-question observations into a pattern across 38,400 questions | observed |
| Query fan-out screenshot (A-011) | H2 2 and H2 8 | Makes fan-out visible instead of described | observed (pending) |

Fallback if A-012 cannot be exported: no running example; the article uses aggregates only and the opening leads with the placement contrast.

## Non-obvious findings

1. **Finding:** The same buyer question is answered from different source pools.
   **Evidence:** C-020 (95.2% of cited URLs appear in only one engine, 0.8% in all three); R-09, R-12a, R-16.
   **Why it changes the reader's action:** Each engine has to be measured and worked on separately; a win in one engine says little about another.
2. **Finding:** A ChatGPT citation is usually a panel entry, not an in-text link.
   **Evidence:** C-016 (24.6 URLs per answer vs 3.7 in AI Mode, 5.2 in Gemini), C-018 (~65% panel-only), C-012 and R-27 (OpenAI separates inline citations from the longer list of consulted sources), R-29a.
   **Why it changes the reader's action:** Citation reports must split in-answer and panel-only links before engines are compared.
3. **Finding:** Retrieval, not on-page formatting, is the gate, and fan-out decides which sub-questions get searched.
   **Evidence:** R-05, R-07, R-11, R-21, R-22.
   **Why it changes the reader's action:** Teams cover the sub-questions engines actually search and secure access before adding markup or "AI formatting".
4. **Finding:** Brand-owned sites carry only 6–9% of citations, and in about 1 of 8 cases a cited brand site does not get the brand named.
   **Evidence:** C-022, C-023.
   **Why it changes the reader's action:** Off-site presence and explicit brand naming on owned pages move into the plan.

## Editorial thesis

AI search engines assemble answers through the same chain (decide to search, fan out the prompt, retrieve a shortlist from their own pool, select, compose, attach links), but they diverge at retrieval and at how they show links, so a citation in one engine is not the same thing as a citation in another.

Scope decision (Evgenia, 2026-10-29, after approval): the article explains the mechanism; it is not an action guide. The per-step action section (former H2 7) and the diagnostic action map are removed. Practical consequences stay as one-line takeaways inside the mechanism sections where the evidence supports them.

## Opening contract

- **Strongest conclusion for the first 150-250 words:** ChatGPT, Google AI Mode and Gemini build the same kind of answer in very different ways, and they almost never cite the same page.
- **Concrete observation, contrast or result:** Across 38,400 buyer questions (Findrix Radar, Oct 2026), ChatGPT showed 24.6 cited URLs per answer with about 65% only in the Sources panel, AI Mode 3.7; 95% of cited URLs appeared in only one engine. If A-012 is available, open with one real question and its three different source lists.
- **Practical consequence for the reader:** A single "AI citations" number mixes different things; each engine has to be read on its own terms.
- **Definitions or methodology deliberately deferred:** RAG terminology, Radar method details (moved to a short method note at the end), crawler names (H2 3).

## Diagnostic action map

Not used in the article (Evgenia, 2026-10-29, after approval). Kept below as internal reasoning only; no diagnostic table appears in the text.

| What the reader finds | What it means | What to do first | Exception or boundary |
|---|---|---|---|
| Brand absent in one engine, present in another | Different retrieval pools | Check that engine's search crawler access and index eligibility | Blocking: if OAI-SearchBot is blocked or the page is not snippet-eligible in Google, nothing below matters |
| Pages exist but competitors' pages answer the sub-questions | Fan-out searched sub-topics your pages do not cover | Map the searches behind the question and cover the missing sub-questions | Fan-out query counts are not published; work from observed searches, not guesses |
| Your URL appears only in ChatGPT's Sources panel | Consulted, not featured | Report it separately from in-answer citations; strengthen the passage that answers the question | Panel presence still counts as consulted; do not discard it |
| Your site is cited but the brand is not named | Ghost citation | Name the brand explicitly in the passages that answer the question | Figure is approximate (mapping error ~16%) |
| Most citations go to third-party sites | Selection favors independent sources for this question type | Plan presence on the third-party domains the engine already cites | Owned-page work still matters for factual claims |

## Running-example progression

| Article stage | Example state before | New finding or action | Example state after | Evidence boundary |
|---|---|---|---|---|
| Opening | Reader sees one buyer question | Three engines give three answers with different links | Reader expects one mechanism, sees three outcomes | observed (A-012) |
| H2 2 Fan-out | One prompt | The engine runs several searches on sub-topics | Prompt is now a set of searches | observed if A-011 exists, otherwise documented (R-05) |
| H2 3 Retrieval | Searches issued | Each engine pulls from a different pool | Different candidate sets per engine | observed (A-012) plus documented |
| H2 6 Placement | Answers written | Links land in text or only in the panel | Same "citation" has different weight | observed (A-012, A-010) |
| H2 7 Action | Reader knows where the chain differs | Picks the step to work on per engine | Engine-specific to-do | interpretation from the map above |

## Framework continuity

- **Name of the shared decision framework:** The six-step chain (decide and rewrite → fan out → retrieve → select → compose → attach links).
- **Where it first appears:** H2 1, as one diagram.
- **How the example uses it:** The running question moves through the steps in H2 2–6.
- **How the Findrix section maps to it without adding a second taxonomy:** One line per step: access → Site Check; fan-out → Query fan-out; retrieval and selection → AI Source Map; compose and links → Ghost citations and Fact checker; engines shown separately in AI Visibility.

## Reader journey

| Stage | Reader state before | Question | Conclusion | Evidence and real material | Action | Why next |
|---|---|---|---|---|---|---|
| 1 | Treats AI search as one system | What happens between a prompt and a link? | It is a six-step chain, and engines diverge at some steps | R-01a, R-05, R-26, C-020 | Use the chain as the map for the rest | Need to see each step |
| 2 | Thinks the engine searches the prompt | What does the engine actually search? | It decides to search and splits the prompt into sub-searches | R-01a, R-02a, R-04, R-05–R-08 | Think in sub-questions, not one keyword | Searches go somewhere |
| 3 | Assumes one shared index | Where do those searches go? | Each engine searches its own pool, behind its own crawler | R-09, R-11, R-12a, R-14–R-18, C-020 | Check access per engine | A pool is only candidates |
| 4 | Hopes for a public ranking formula | What decides which sources make the cut? | No published rules; retrieval dominates; citations are long-tail and mostly third-party | R-20–R-22, C-021, C-022 | Prioritize retrieval and third-party presence over formatting | Selected sources must be attached |
| 5 | Treats a link as proof | How are links attached to the answer? | Links attach to text spans, but a link is not proof of support, and a cited site can go unnamed | R-26–R-28, R-32, C-023 | Check the passage and the brand name | Where the link sits matters too |
| 6 | Counts all citations equally | Is a link in the text worth the same as one in the panel? | No: ChatGPT shows many links, mostly in the panel; AI Mode shows few | C-016, C-018, C-019, R-29a | Split in-answer and panel-only in reporting | Reader wants to act |
| 7 | Knows the mechanism | How does Findrix show each step? | Each step maps to a live module | S-031, P-01–P-05, P-06a | Run the free audit or the module per step | End |

## Section cards

### H2 1: Six steps from a prompt to a cited answer

- **Question:** What happens between a buyer's prompt and the links in the answer?
- **One-sentence answer:** The engine decides to search, splits the prompt into searches, retrieves candidates from its pool, selects a few, writes the answer and attaches links.
- **Role in argument:** Sets the shared framework and shows where engines diverge.
- **Approved claim IDs:** R-01a, R-02a, R-04, R-05, R-26, R-28, C-020.
- **Real example or artifact:** Banner 1: the six-step chain with the three engines marked where they differ.
- **Diagnostic branch, if applicable:** None.
- **Practical output:** A map the reader uses for the rest of the article.
- **Findrix role, if any:** None.
- **Source scope and where the guidance stops:** Documented for APIs and Google; consumer apps disclose less.
- **Transition:** The first divergence happens before any page is read: in what the engine searches.
- **Why this deserves an H2:** It is the frame every later section reuses.

### H2 2: From one prompt to many searches: query fan-out

- **Question:** What does the engine actually search, and what is a sub-question?
- **One-sentence answer:** For buyer questions the engine almost always searches, and it does not search the prompt as written: it rewrites it into several narrower searches (sub-questions), each of which goes to the index separately.
- **Role in argument:** Moves the reader from "my keyword" to "the sub-questions the engine searches".
- **Approved claim IDs:** R-01a, R-02a, R-03, R-04, R-05, R-06, R-07, C-019, C-028, C-031.
- **Real example or artifact:** Worked illustration (decided by Evgenia 2026-10-29, no observed run available), labelled in the article as an illustration built from the query-variant types in a Google patent (C-031), not as an engine's real output:
  - Prompt: "Which CRM should a 10-person marketing agency in Sydney use?"
  - Broader: best CRM for small marketing agencies 2026
  - Narrower: CRM pricing per user Australia
  - Next step: HubSpot vs Pipedrive for agencies
  - What the task implies: CRM with client reporting for agencies Boxed insight, Findrix data only (decided by Evgenia 2026-10-29): for buyer questions the answer almost always comes with links: ChatGPT 99.9%, AI Mode 95%, Gemini 87% of answers have at least one (Findrix Radar, 38,400 questions); so when a buyer is choosing a product, the answer leans on web sources, not only on what the model remembers. No comparison with third-party trigger-rate figures (C-032 to C-034 stay internal).
- **Diagnostic branch, if applicable:** None.
- **Practical output:** List the sub-questions behind one buyer question and check which of them your pages answer.
- **Findrix role, if any:** Source of the observed example only; product placement stays in H2 8.
- **Source scope and where the guidance stops:** No engine publishes query counts; Deep Search "hundreds" is an upper bound; the patent describes a possible mechanism, not proof of deployment. C-028 (brand in prior → brand in searches) needs a recheck on the paper.
- **Transition:** Each of those searches goes to a different pool depending on the engine.
- **Why this deserves an H2:** Fan-out is the step most teams do not know exists.

### H2 3: Retrieval: each engine searches its own pool

- **Question:** Where do the searches go?
- **One-sentence answer:** AI Mode retrieves from Google's Search index, ChatGPT from third-party providers such as Bing plus its own OAI-SearchBot crawl; so 95% of cited URLs show up in only one engine.
- **Role in argument:** Establishes access and eligibility as the blocking condition, per engine.
- **Approved claim IDs:** R-09, R-11, R-12a, R-14, R-15, R-18, C-020, optional C-024.
- **Real example or artifact:** A-010 overlap figure; A-012 three source lists.
- **Diagnostic branch, if applicable:** None; access stays the first item in H2 7.
- **Practical output:** Per-engine access check: OAI-SearchBot, Googlebot and snippet eligibility; training crawlers are separate.
- **Findrix role, if any:** None here.
- **Source scope and where the guidance stops:** Gemini app's search path is not documented; only the Gemini API grounding is. Google-Extended's effect on AIO/AI Mode is not stated by Google.
- **Transition:** Being in the pool only makes a page a candidate.
- **Why this deserves an H2:** It explains the cross-engine divergence and holds the blocking exception.
- **Explainer block "The engine's shortlist" (approved by Evgenia 2026-10-29):**
  - Definition: the shortlist is the set of pages an engine gets back from its own searches before it writes the answer; it cites only from this set.
  - How it forms: ChatGPT rewrites the question into searches and sends them to its search providers (such as Bing) and its own crawl; AI Mode searches Google's index. Different providers and different sub-searches give each engine a different shortlist.
  - Why it is not the Google results a person sees: cited domains overlap with Google's top 10 by only 4–15% depending on the model (R-19, S-025).
  - Evidence: Chen and Koudas logged the shortlist for each question and checked every citation; all 22,315 cited URLs were on it, none came from outside (R-21). The reverse does not hold: only 43.8% of first-ranked pages were cited.
  - Consequence: a page that does not reach the shortlist for the engine's sub-searches cannot be cited, however well it is formatted. This is why retrieval comes before selection in the article.
  - Recheck before drafting: how the authors captured the shortlist (API replay) and the exact counts (S-009).

### H2 4: Selection: what research has found so far

- **Question:** Why are some candidates cited and others not?
- **One-sentence answer:** No engine publishes its rules, so the evidence comes from independent studies, and together they point the same way: being retrieved and answering the question in a specific passage matters far more than page formatting, and engines lean heavily on third-party sources.
- **Role in argument:** A "who found what" review that replaces myths with what each study actually measured.
- **Approved claim IDs:** R-20, R-21, R-22, R-23, R-24, R-25, C-021, C-022, C-025, C-026, C-029, C-030.
- **Real example or artifact:** Review table, one row per study: who, when, what they measured, what they found, limitation. Studies: Aggarwal et al. (KDD 2024, S-032); Chen et al. (University of Toronto, 2025, S-033); Chen and Koudas (2026, S-009); Allaham and Diakopoulos (AIES 2026, S-026); cited-domain overlap with Google top 10 (S-025). Findrix Radar (S-015) as the closing row.
- **Diagnostic branch, if applicable:** None.
- **Practical output:** Priority order: access, then passage-level answers to sub-questions, then third-party presence.
- **Findrix role, if any:** Radar row only.
- **Source scope and where the guidance stops:** Preprints are labelled; associations are not presented as causes; the 2024 GEO results come from an earlier generation of engines. S-009 figures must be rechecked on the paper before drafting.
- **Transition:** Selected sources still have to be attached to sentences.
- **Why this deserves an H2:** It is the question readers search for most and the one most often answered with myths.
- **Key-findings box (approved by Evgenia 2026-10-29, Chen and Koudas 2026, S-009):** six short points, plain language, numbers to be rechecked on the paper:
  1. The engine cites only from its own shortlist: every cited page was among the pages it had pulled for its searches (R-21).
  2. Getting on the shortlist matters ten times more than page formatting: retrieval explains about 32% of the differences in which pages get cited, page features about 3% (R-21).
  3. A top spot on the shortlist is not a citation: fewer than half (43.8%) of the pages ranked first were cited (R-21).
  4. Within one site, the page whose title and best paragraph answer the question wins; FAQ blocks, schema and page speed did not explain the difference (R-22, C-029).
  5. Meaning beats keywords: citations tracked how close a page was in meaning to the question more than exact keyword overlap, though both links were weak (R-23).
  6. About a tenth of the result is chance: the same question cites different pages on different days, so one check proves nothing (R-24).
- **Research review rows approved by Evgenia 2026-10-29:**
  - Chen, Wang, Chen, Koudas (University of Toronto, 2025, S-033): AI search leans on earned (third-party) media far more than Google; consumer electronics US about 92% of citations go to third-party sites; cited domains change more when the query language changes than when it is paraphrased (C-026, C-027).
  - Chen and Koudas (2026, S-009): shortlist explains about 32% of citation differences, page features about 3%; FAQ "works" only across sites and disappears within one site; about 10% is chance; ChatGPT puts a brand into its own searches 67% of the time when it already knows the brand vs 11% when it does not (R-21, R-24, C-029, C-028).
  - Chen et al. (2026, S-025): cited domains overlap with Google's top 10 by only 4–15% depending on the model (R-19).
  - Findrix Radar (October 2026, S-015): 95% of cited URLs appear in only one engine; brand-owned sites get 6–9% of citations; the top 10 domains carry 37% of citations (C-020, C-022, C-021).
  - Aggarwal et al. (IIT Delhi and Princeton, KDD 2024, S-032), one row, approved 2026-10-29: adding quotations, statistics and source citations raised visibility by up to about 40% (37% on Perplexity); keyword stuffing did not help (C-025). Framed as contrast: in 2024 studies, page wording moved visibility; in 2026 studies, reaching the shortlist matters more. Allaham and Diakopoulos (S-026) not used.
- **Review conclusion (approved):** the studies agree on three things: first get onto the engine's shortlist; then what counts is the specific paragraph that answers the question, not page formatting; and engines rely on third-party sources far more than Google does.
- **Callout "Why FAQ and schema look like they work" (approved by Evgenia 2026-10-29):** compared across different sites, pages with FAQ blocks and schema get cited more, but strong sites that are cited anyway tend to have both. Compared page against page within the same site, the effect disappears; what separates cited pages is a title and a paragraph that directly answer the buyer's question (C-029, R-22). Placed directly after point 4 or merged with it.

### H2 5: Writing the answer and attaching links

- **Question:** How is a link tied to what the answer says?
- **One-sentence answer:** In both the OpenAI and Gemini APIs a citation is tied to a span of text, but a link is not proof the source supports the sentence, and a cited brand site can go unnamed.
- **Role in argument:** Separates "cited" from "supported" and "named".
- **Approved claim IDs:** R-26, R-27, R-28, R-32, R-34, C-023.
- **Real example or artifact:** A-010 ghost-citation figure.
- **Diagnostic branch, if applicable:** None.
- **Practical output:** Check the passage beside the link and whether the brand is named.
- **Findrix role, if any:** None here.
- **Source scope and where the guidance stops:** R-32 describes 2023 systems; present as a historical check, not a current rate.
- **Transition:** The last difference is where the link is shown.
- **Why this deserves an H2:** It explains why citation counts overstate visibility.
- **Model-memory finding (approved by Evgenia 2026-10-29):** when ChatGPT already knows a brand, it puts the brand into its own searches about six times as often (67% vs 11%, C-028). Brand awareness shapes what the engine searches for, not only what it writes. Place here, with a one-line forward reference in H2 2.

### H2 6: In the answer, or only in the Sources panel

- **Question:** Is every citation worth the same?
- **One-sentence answer:** No: ChatGPT lists about 25 URLs per answer and keeps about 65% of them only in the Sources panel, while AI Mode shows under four links, mostly next to the answer.
- **Role in argument:** Evgenia's core point; turns the mechanism into a measurement rule.
- **Approved claim IDs:** C-016, C-018, C-019, C-012, R-27, R-29a, R-31.
- **Real example or artifact:** A-010 table: engine, cited URLs per answer, where they appear. Placement wording decided by Evgenia 2026-10-29: ChatGPT "about 65% only in the Sources panel", Google AI Mode "mostly in or next to the answer", Gemini 3.1 Flash-Lite "mostly in the answer". AI Mode and Gemini placement shares are not in S-015; the source for this wording must be attached before Gate 2 fact-check.
- **Diagnostic branch, if applicable:** None.
- **Practical output:** Split in-answer and panel-only citations in reports; compare engines only on like units.
- **Findrix role, if any:** None here.
- **Source scope and where the guidance stops:** One run per question, AU and US, October 2026; Google is adding inline links (R-31), so placement figures expire.
- **Transition:** The last section shows how the same chain looks inside Findrix.
- **Why this deserves an H2:** It carries the article's own data and its most quotable finding.

### H2 7: How Findrix shows each step

- **Question:** How can a team see these steps for its own brand?
- **One-sentence answer:** Findrix maps to the same chain: Site Check for access, Query fan-out for the searches behind each question, AI Source Map for which sites engines rely on and open, Ghost citations and Fact checker for what the answer does with your site, each engine shown separately.
- **Role in argument:** Shows the mechanism on the reader's own brand, reusing the six-step framework.
- **Approved claim IDs:** P-01, P-02, P-03, P-04, P-05, P-06a, P-07a.
- **Real example or artifact:** Free AI Visibility Audit as entry point; a Query fan-out screenshot only if a tracked demo account becomes available.
- **Diagnostic branch, if applicable:** None.
- **Practical output:** Where to see each step for your own brand.
- **Findrix role, if any:** Primary.
- **Source scope and where the guidance stops:** Do not describe a "retrieved but not cited" report; do not promise in-answer vs panel split unless confirmed in the product.
- **Transition:** End, then a short Radar method note and sources.
- **Why this deserves an H2:** Required product placement, scoped to the framework.

## Exclusions

- Topics deliberately excluded: Perplexity (no Radar data; dropped by Evgenia 2026-10-29); the old diagnostic table, source-role matrix and audit sheet from the 2026-10-21 version (only the action map survives in H2 7); Claude and Grok; training-data influence beyond one line.
- Claims not strong enough: "ChatGPT uses Bing" as the only provider; anything about the Gemini app's search path; fan-out query counts; AI Mode's current model; Google-Extended's effect on AIO/AI Mode.
- Keyword clusters not used: decided at the keyword stage.
- Product capabilities not relevant: Reports, Work Log, AI Traffic, agency features.
- Placed outside the body per repo rules: answer block, FAQ, schema and takeaways go to `publication-package.md`.

## Open questions for the reviewer

1. Perplexity: dropped from the article (Evgenia, 2026-10-29).
2. Running example A-012: not available; the article opens with Radar aggregates (2026-10-29).
3. Additional Radar figures: C-019, C-020, C-021, C-022 approved by Evgenia 2026-10-29; C-023 (ghost citations, "about 1 in 8" with caveat) approved 2026-10-29; C-024 (AU vs US) not used.
4. AI Mode and Gemini placement: Evgenia's qualitative wording kept (2026-10-29); source to attach before Gate 2.
5. Query fan-out: confirmed live by Evgenia 2026-10-29.

## Human decision

- [x] Non-obvious findings approved or edited.
- [x] Editorial thesis approved or edited.
- [x] Reader journey approved or edited.
- [x] H2 topics and order approved or edited.
- [x] Real examples approved for use.
- [x] Findrix placement approved.
- [x] Scope and exclusions approved.
- [x] Opening contract approved.
- [x] Diagnostic action map and exceptions approved.
- [x] Running-example progression approved.
- [x] Framework continuity through the Findrix section approved.

Reviewer notes: Approved by Evgenia in chat on 2026-10-29 after the decisions recorded in the section cards and open questions.

Outline status: APPROVED
Reviewer: Evgenia
Approval date: 2026-10-29
