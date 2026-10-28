# How to write a Findrix article

For: long-form articles on the Findrix blog (findrix.ai/blog): case studies, buyer guides, comparisons, method notes.
Version: 1 Oct 2026.

This guide scales the LinkedIn system up to articles. The voice, the evidence rules and the STEPPS gate stay the same. Only the scale changes: one post carries one idea in about 1,100 characters, while an article carries one decision in about 10,000.

Read together with:
- `SMM/Findrix_Brand_TOV.md`: the voice, banned words, evidence rules. Everything there applies here.
- `02_reference-kinescope-article.md`: the reference article, annotated.
- `core-description/findrix-core-description.md`: product facts, plans, what Findrix does and does not do.
- `core-set-data/DECISIONS.md`: decisions that override older copy (dashes, measurement cadence, claims).
- `Customer-Development/Findrix_Audience_Knowledge_Canon_EN (for sharing).md`: what buyers think, fear and say.

---

## 0. Hard rule: the reference sets the form, never the content

`02_reference-kinescope-article.md` is the benchmark for **how** we write: structure, voice, how facts and limits are handled. It is never a source of **what** we write.

- Every article is original. Its subject, examples, customer, numbers and opening come from the topic of that article.
- Don't reuse the reference article's customer, story, figures or phrasing in another article. This includes using the Kinescope case as an opening example, an illustration or a sample buyer question.
- The only exception is an article whose topic *is* that case (a follow-up, an update on the same customer).
- Examples come from sources that belong to the topic: Radar data for the market in question, the methodology, our comparison pages, or a new case written for this article.

If a draft borrows from the reference, it fails the gate (§12) regardless of quality.

## 1. What an article is for

A post gives the reader one fact. An article helps the reader make one decision.

Every article answers a question a real buyer asks before they buy, while they compare options, or after the first report. The reader should leave able to do one of three things:
- decide (buy, wait, switch, keep what they have);
- diagnose their own situation;
- do a specific piece of work this week.

If the article can't name its decision in one sentence, it isn't ready to write.

The idea under every article is the same as in the posts:

> Findrix shortens the path from an AI visibility gap to an implemented fix, and helps you check whether it worked.

The article never has to say it. It should make it more believable.

---

## 2. Who we write for

The same reader as the posts: **the marketing or SEO owner at a small B2B team**, often new in the role, with no predecessor and no inherited stack. Agencies are the second reader.

What changes at article length is how much patience they give us. They arrive from Google, from an AI answer, or from a link a colleague sent. They skim first and read second. So:
- the TL;DR has to answer the question on its own;
- every H2 has to make sense if it's the only one they read;
- they will check our claims against another tool, their own ChatGPT, or a colleague (14 of 15 interviewees did). Write every claim so it survives that check.

---

## 3. The article types

| Type | The decision it serves | Shape | Reference |
|---|---|---|---|
| Case study | "Would this work for a team like mine?" | Situation → question → measurement → work → result → limits → what's next | Kinescope (Sep 4, 2026) |
| Buyer guide | "Do I need this, and what kind?" | The honest answer → what you already have → where it ends → questions to decide → a test → cost | "Do you need a dedicated GEO tool…" (draft, Oct 2026) |
| Head-to-head comparison | "This tool or that one?" | Choose X if / choose Y if → how we compared → difference by job → price → verdict | Findrix vs Semrush (Sep 1, 2026) |
| Method note | "Can I trust this number?" | The everyday problem → why it's hard → how we handle it → what we refuse to claim | /methodology |
| Radar research | "What does AI say about my market?" | The surprising number → the market → what it means for a brand there → how to read it | Radar pages |

Pick the type before writing. Each one has its own skeleton (section 5).

---

## 4. Length and rhythm

- **Target: about 10,000 characters** for the body, excluding the facts appendix. Cases can be shorter (the Kinescope case is about 7,000). Comparisons can run longer (Findrix vs Semrush is about 18,000).
- **TL;DR:** 300 to 600 characters. It answers the title question directly, including "it depends" with what it depends on.
- **H2 sections:** 6 to 9. Write them as questions or plain statements a buyer would recognise ("What your SEO suite already does well", "Can you tell a real change from noise?").
- **Paragraphs:** 2 to 4 sentences. One idea each.
- **Tables:** at least one, where the content really is a comparison or a mapping. Tables are what AI engines and skimmers lift first.
- **Lists:** at most one per section, only when the items are parallel.
- **Callouts:** one "The takeaway" box in the middle of the article and one at most elsewhere. Kinescope uses exactly one.
- **Em dashes:** none in body copy (DECISIONS, 20 Aug: at most 2 per 1,000 words, and we stay below).

The rhythm rule from the posts still holds: mix short and medium sentences, and don't write a whole section in three-word lines.

---

## 5. Skeletons

### 5.0 The problem-solving spine

Use this spine for practical guides, playbooks and any article whose reader needs to fix, diagnose or implement something:

> consequence → exact problem → diagnosis → decision branch → action → verification → scale

This is a reasoning order, not a list of topics. The article should follow the order in which the reader can safely act.

1. **Start with the consequence.** Show a specific commercial or operational moment in which the problem changes a decision. Do not open with definitions or platform mechanics.
2. **Define the exact problem.** Separate a reproducible fact from an opinion, an assumption or normal variation.
3. **Diagnose before prescribing.** Give the reader a way to identify which situation they are in before presenting fixes.
4. **Branch where the action changes.** If different causes require different actions, make that decision point the backbone of the article. Do not hide it in a supporting table.
5. **Write each branch as input → action → output.** State what the reader sees, what they should do and what they should have when the step is complete.
6. **Add technical detail just in time.** Explain schema, crawlers, APIs or methodology only inside the step where the reader needs them.
7. **Separate intervention from verification.** Changing something and proving that it worked are different steps. Verification repeats the original measurement under comparable conditions.
8. **Introduce Findrix at the relevant point, but dose it.** First explain the reader's task and the manual action. Then, where useful, show briefly how Findrix reduces that specific work, error or coordination cost. The final section may connect these appearances into the complete workflow.

Every practical section should answer one question and produce one usable result. If a section merely adds related facts, merge it into the step where those facts change an action or cut it.

**The strongest practical element sets the structure.** A diagnostic table, decision tree, calculator or checklist should sit at the exact decision point it supports. Build the surrounding section through its branches instead of treating it as an illustration after the prose.

**Use one running example.** Carry one realistic case from consequence through diagnosis, action and verification. Add a second example only when the first cannot represent an important branch.

**Product placement follows the work:** task → manual action → friction → relevant Findrix capability. Findrix may appear in several sections, but each mention must solve the problem discussed in that section. Do not insert generic product paragraphs, repeat the full feature list or turn every step into a pitch.

**Visuals have jobs:**

- the first visual helps the reader choose an action;
- the second visual helps the reader evaluate the result;
- decorative diagrams and repeated summary graphics do not count.

### 5.1 Case study (Kinescope pattern)
1. **TL;DR:** what changed, the two or three headline numbers, what the work actually was.
2. **Who the customer is and why their visibility is hard to read.** One paragraph on the product, one on how their buyers ask.
3. **The question they came with.** Name the person and the role, in their framing, from a published source only.
4. **Before Findrix.** What they already used and why it wasn't enough. This is where the reader recognises themselves.
5. **How we measured.** Prompt counts, the split between questions that name the brand and those that don't, engines measured separately.
6. **What they changed.** The weekly cycle, the number of releases, the three or four highest-priority fixes.
7. **What changed in the numbers.** Per engine, before → after, plus the paths that weren't linear.
8. **How to interpret the results.** The honest limit: no control group, directional trend, what we can and can't say.
9. **What's next.** The next experiment, which keeps the story open.
10. **One pointer** to a Findrix resource.

### 5.2 Buyer guide
1. **TL;DR:** the honest answer, including when the answer is "you don't need us".
2. **An opening scene or example** the reader recognises, original to this topic (see §0).
3. **What the reader already has does well.** Be fair. Name it, with facts.
4. **Where it ends.** Two to four differences that are structural, not feature gaps.
5. **The questions that decide it.** Four or five, each with what to look for and why it matters.
6. **A test the reader can run this week**, without us.
7. **When you don't need a dedicated tool / when you do.** Two short lists.
8. **What it costs**, with the date prices were checked.
9. **Where Findrix fits**, briefly, with a disclosure.
10. **One pointer.**

### 5.3 Head-to-head comparison
Follow Findrix vs Semrush: TL;DR with "choose X if / choose Y if", a disclosure, how we compared (and what we couldn't test), an at-a-glance table, sections by job, pricing by what the plan actually buys, verdict.

---

## 6. The voice at article scale

The brand character doesn't change: **the colleague who already checked.** Specific, honest about what we don't know, useful, calm.

What changes with length:

- **Explain before you claim.** Posts can lean on one number. Articles have room to say how the number was made: how many questions, which engines, which week. Use that room.
- **Be fair to the alternative.** A buyer guide that only lists a competitor's weaknesses reads like an ad. Give the alternative its strongest case first, with facts, then show where the job differs. The Semrush comparison opens "Choose Semrush for broad discovery inside an established SEO stack". That sentence is why the rest is believable.
- **Disclose.** When Findrix is one of the options, say so near the top: "Disclosure: I work at Findrix, so this is not an independent review."
- **One author, one "I".** Articles have a named author from the team. The author may use "I" for judgement and "we" for what the team measured.
- **Personal moments still rotate.** Use two or three in an article, from the TOV palette (§5), and never the same device twice. An article is not a post with more congratulations.
- **Plain words.** Use the jargon table from the TOV. If a term is unavoidable (GEO, mention rate), define it once, the first time it appears.

---

## 7. Methodology: what every article must pass

### 7.1 Delivery logic (from the posts, unchanged)
Before writing, answer in one sentence each:
1. What am I telling?
2. Why am I telling it now?
3. Why should the reader care?
4. What do they walk away with?

Write the four answers at the top of the draft. Delete them before publishing.

### 7.2 JTBD: the job behind the question
Name the job the reader is hiring this article for, in their words.

> When [situation], I want to [motivation], so I can [outcome].

Example for the SEO-suite guide: "When my boss asks whether we need another AI tool on top of Semrush, I want a fair way to answer, so I don't waste budget or miss something real."

Every section should move that job forward. If a section doesn't, cut it.

### 7.3 STEPPS at article scale
An article should hit at least five of six. Map each one to a specific section.

| Principle | What it looks like in an article |
|---|---|
| Social currency | One finding or framing the reader will repeat in a meeting ("one run is a sample, not a measurement") |
| Triggers | A recurring moment that brings the article back to mind: a budget review, a renewal, a monthly report |
| Emotion | Recognition and relief ("so that's why the numbers don't match"), healthy worry, respect for good work |
| Public | Something checkable: an open Radar page, a test the reader can run, a published case |
| Practical value | A table, a checklist or a test they can use without us |
| Stories | A real, published example that carries the argument |

### 7.4 Specificity test
Could a competitor publish this article after changing only the logo? If yes, it needs our data, our cases, or our method.

### 7.5 Fairness test
Would a product marketer at the tool we compare against call the description of their product accurate? If not, fix it or cut it.

---

## 8. Research comes before writing

No article is drafted until the research is done. The order is fixed: **sources → insights and news → writing.** The research is part of the article file, not a separate step someone remembers.

### 8.1 Step 1: collect sources by topic
Build a source list for the article's topic before writing a single paragraph. Cover all four groups:

| Group | What to collect | Examples |
|---|---|---|
| Our own published data | Radar pages for the relevant markets, published cases, methodology, pricing, comparison pages | findrix.ai/radar, /methodology, /pricing, /blog |
| Our internal knowledge | Product behaviour, decisions, audience patterns (used for accuracy, quoted only if already public) | `core-description/`, `core-set-data/DECISIONS.md`, the audience canon |
| Primary sources on the topic | The official pages of every company, tool or platform the article discusses: pricing pages, help centres, changelogs, press releases, filings | semrush.com/prices, ahrefs.com/blog product updates, Google Search Central, news.adobe.com |
| Independent coverage | Trade press and research that report on the topic | Search Engine Journal, Search Engine Land, Search Engine Roundtable, TIME, Axios |

Prefer primary sources. A review site or a competitor's blog can point you to a fact, but the fact is confirmed on the primary page before it goes in.

### 8.2 Step 2: find the insights and the last month's news
1. **Scan the last 30 days** of news on the topic: product launches and pricing changes by the companies involved, platform changes (Google, OpenAI, Microsoft), funding and acquisitions, new research.
2. **Verify every item on its primary source** and record the date. If you can't confirm it, it doesn't go in.
3. **Write down 3 to 6 insights**: what the news means for the reader's decision. An insight is a conclusion the reader wouldn't reach from one headline, for example "SEO suites now bundle AI tracking into base plans, so 'we already have it' is literally on the invoice".
4. **Decide which insight opens the article.** A recent, verified development is usually the strongest reason to read now.

### 8.3 Step 3: write
Only now write to the skeleton (§5). Every insight used in the text must trace back to a numbered source.

### 8.4 What the article file must contain
- **Research brief** (internal, top of file): the date of the news scan, the insights, and which section uses each one.
- **Sources** (end of file, always kept): a numbered list with title, publisher, URL, publication date and the date we accessed it. Internal files are listed by path.
- **Facts appendix** (end of file): every claim in the text mapped to a source number and the date it was checked.

The Sources list stays in the repo copy permanently. The published copy links to sources in context (§10).

---

## 9. Facts: the rules that never bend

1. **Every number has a source you can open.** Allowed sources, in order of preference:
   - a published Findrix page (blog, case, Radar, methodology, pricing);
   - a competitor's public page, with the date it was checked;
   - `core-description/findrix-core-description.md` for product behaviour, if it agrees with the live site.
2. **When sources disagree, the newest dated public source wins**, and the disagreement goes into the facts appendix. Example: the internal description lists Semrush at "130M+ prompts, from $139", while our Sep 1 comparison (checked Aug 31) says 317M+ and $99. The article uses the Aug 31 figures with the date.
3. **Competitor facts carry a date.** "As of August 31, 2026" in the text or the table caption. Prices change. A wrong price is the fastest way to lose a skeptic.
4. **No quote unless it's already public and approved.** Interview quotes from customer development are internal. Interview patterns may be described in aggregate only when they are already public (the Semrush comparison says B2B respondents found broad data didn't map to their market; that framing can be reused).
5. **No causal promises.** Before → after numbers always come with the limit: no control group, directional, what moved and what didn't.
6. **Radar measures visibility, not quality.** Say it every time Radar numbers appear.
7. **Planned features are labelled "in progress", with no dates.** Never describe a roadmap item as available.
8. **Product behaviour must match the product.** Findrix writes the fix; a person reviews and publishes it. Banned: ships, deploys, pushes the fix, auto-deploy, one-click, "Findrix fixes it for you".
9. **No search volume for AI prompts.** It doesn't exist (methodology, "Never invent search volume"). Don't quote it, even from other tools.

Every article file ends with a numbered **Sources** list and a **facts appendix** (§8.4).

---

## 10. Structure for search and AI engines

Articles are read by people and by engines. The second reader rewards the same things as the first.

- **Title:** the buyer's question or the decision, in their words. Under 70 characters if possible.
- **TL;DR at the top**, answering the title directly. This is the passage most likely to be quoted.
- **H2s as questions buyers actually ask.** They become the anchors an engine can cite.
- **One definition per term**, written so it can be lifted out of context ("Mention rate is the share of answers that name your brand").
- **A table** for any comparison.
- **Dates** on anything that can change.
- **One clear "what Findrix is" sentence**, matching the canonical line: "Findrix is an action-based AI visibility and GEO platform…" Use the exact wording, because comparison pages must agree with each other (DECISIONS, 20 Aug).
- **Internal links** to the case, Radar, methodology and pricing, in context, not in a list at the end.

---

## 11. The ending

The last section is calm and points to one thing. The Kinescope case ends: "Findrix connects buyer prompts to specific content and technical gaps, so your team knows what to fix first. Run a free audit."

- One pointer: a free audit, a trial, a Radar page or another article.
- No urgency theatre, no "don't get left behind".
- No moral that restates the article.

---

## 12. The gate: before an article goes to review

1. Original content: nothing borrowed from the reference article (§0).
2. Research done first: sources collected, last-30-days news scanned and verified, insights written down (§8).
3. Delivery logic and JTBD answered and visible at the top of the draft.
4. STEPPS: at least five of six, mapped to sections.
5. Structural spine: sections follow the reader's action order, not a list of related topics (§5.0).
6. Diagnosis comes before recommendations, and every decision branch leads to a distinct action.
7. The strongest practical element is the backbone of its section, not a detached illustration.
8. One running example carries the argument from consequence through verification.
9. Specificity test and fairness test passed.
10. Every number in the facts appendix, with source and date.
11. No banned claims, no em dashes, no "X isn't Y, it's Z" constructions, no repeated personal device.
12. TL;DR answers the title on its own.
13. Body length about 10,000 characters (count it).
14. Read aloud once. Cut 10%.
15. Review: product marketing for positioning, the author for voice, and the product owner for anything describing product behaviour.

---

## 13. File conventions

- Drafts live in `SMM/articles/` as Markdown, one article per file, numbered from `03_`.
- Each draft starts with an internal header (type, decision, JTBD, delivery logic, STEPPS map, research brief) and ends with Sources, the facts appendix and a "check before publishing" list. The header, appendix and checklist are removed for publishing. Sources stay in the repo copy.
- Article text is in English.
- When an article is published, add its URL and date to `README.md`.
