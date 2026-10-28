---
name: findrix-article-pipeline
description: Research, outline, draft, review or refresh a Findrix long-form article using real material, NotebookLM retrieval, Ahrefs keyword data, an atomic evidence ledger and two mandatory human approval gates. Use from the content-system repository root; do not use for short social posts.
---

# Findrix article pipeline

Produce researched buyer-decision articles without collapsing research, structure and prose into one generation step.

## New-user entrypoint

When a user asks to write an article, run these stage skills in order. Do not skip a stage because a later deliverable looks easy:

1. `../findrix-article-01-research/SKILL.md`
2. `../findrix-article-02-outline/SKILL.md`
3. Human Gate 1
4. `../findrix-article-03-keywords/SKILL.md`
5. `../findrix-article-04-draft/SKILL.md`
6. `../findrix-article-05-review-release/SKILL.md`
7. Human Gate 2
8. `../findrix-article-06-visuals-publish/SKILL.md`

At the end of each stage, report the created files, the next stage and the exact human decision required. Resume from existing artifacts instead of restarting completed stages.

## Required reading

Read in order:

1. `../../01_article-writing-guide.md`
2. `../../system/01-editorial-principles.md`
3. `../../system/02-research-and-evidence.md`
4. `../../system/03-keyword-research-ahrefs.md`
5. `../../system/04-outline-and-human-gate.md`
6. `../../system/05-writing-and-human-editing.md`
7. `../../system/06-release-and-maintenance.md`
8. `../../system/07-notion-publishing.md`
9. `../../system/08-article-visuals.md`
10. `../../system/EVIDENCE_SCHEMA.md`
11. `../../canon/README.md`

Read the matching article research directory when it exists. Use the Kinescope reference only for editorial quality, never as topic evidence.

## Modes

- **Topic intake:** define the reader problem and editorial question.
- **Research:** build the research design, real-material inventory, sources, evidence and research memo.
- **Keyword research:** use official Ahrefs MCP or the API script after Human Gate 1 approves the topic.
- **Outline:** produce the reader journey and section cards, then stop for human approval.
- **Draft:** write only from an approved outline.
- **Editorial review:** remove template patterns and prepare the second human gate.
- **Fact-check:** map factual and product claims to approved evidence.
- **Refresh:** recheck evidence and search intent without silently changing the thesis.

## Tool boundaries

### NotebookLM

NotebookLM is a retrieval and synthesis assistant, not a citable source. Save important research questions and outputs in `notebook-research-log.md`, then verify the original sources.

### Ahrefs

Use the official hosted Ahrefs MCP when available. Use tool groups `keywords-explorer`, `serp-overview` and `content-helper` as needed.

If Ahrefs MCP is unavailable, use `skills/findrix-article-pipeline/scripts/collect_ahrefs_keywords.ps1` with `AHREFS_API_KEY`. Never invent search volume, difficulty, traffic potential or intent data. Never treat Google search volume as AI prompt demand.

## Stage 1: research and outline

1. Define one reader problem, buyer decision and editorial question.
2. Design the evidence required to answer it.
3. Collect at least one real-material artifact for a practical article.
4. Build the source manifest and atomic evidence ledger.
5. Resolve contradictions and seek counterevidence.
6. Write the research memo.
7. Document at least three non-obvious findings that change reader action.
8. Write one editorial thesis.
9. Design the opening contract so the strongest supported conclusion, its evidence and practical consequence appear within the first 150-250 words.
10. Build a diagnostic action map when recommendations depend on what the reader finds; identify blocking exceptions.
11. Map the running example as an accumulating sequence, separating observed facts from illustrative details.
12. Choose one shared decision framework that the example, recommendations and Findrix section will reuse.
13. Build the reader journey.
14. Build section cards with evidence, real material and source-scope boundaries.
15. Create `outline-review.md` from the template.
16. Stop and request human review.
17. After approval, save the approved topic package as `../../topics/<slug>.md`.

Do not write article prose until `outline-review.md` contains `Outline status: APPROVED` with reviewer and date.

## Stage 2: draft and editorial review

1. Re-read the approved topic package and reviewer edits.
2. Create `keywords/<slug>/` with `skills/findrix-article-pipeline/scripts/new_keyword_project.ps1`, then collect Ahrefs data for the approved topics.
3. Cluster the raw Ahrefs pool by reader intent, required answer and approved section; remove duplicate meanings.
4. Save only the curated active phrases to `../../keywords/<slug>/keywords-writing-set.csv`.
5. Complete `../../keywords/<slug>/keyword-brief.md` with status `READY FOR DRAFT` only after semantic pruning.
6. Return to Human Gate 1 if keyword evidence requires a structural change.
7. Draft one section at a time from its approved section card and the curated writing set, never from the raw Ahrefs CSV.
8. Open with the approved conclusion, supporting observation and practical consequence before definitions or methodology.
9. Follow the approved diagnostic action map instead of flattening conditional branches into one checklist.
10. Use one to three approved examples, preferably one running example that advances cumulatively before explanatory abstraction.
11. Bound official guidance at the point of use: state what it covers, where it stops and what is inference.
12. Add Findrix only where a specific capability changes the local task, using the same decision framework already taught manually.
13. Add curated keywords naturally without creating unsupported sections or repeating semantic variants.
14. Remove public outbound links to competitor-owned research or documentation; retain those URLs only in the dossier.
15. Perform a dedicated human-style edit for logic, rhythm and selection.
16. Map claims, links and facts appendix to the dossier.
17. Create `../../research/<slug>/publication-package.md` from the template.
18. Create `editorial-review.md`, including the material editorial decision log and pre-publication verification list.
19. Stop and request human review.
20. After approval and release validation, save the article as `../../final/<slug>.md`.
21. If Notion MCP and a parent page are configured, publish the unchanged final article and record its URL.
22. After the full draft exists, extract its thesis, decision model and running example into `../../banners/<slug>/banner-brief.md`.
23. Generate exactly three 1600 x 900 layered SVG sources with the naming and layer contract in `08-article-visuals.md`.
24. Verify edit access through the authorized Findrix Figma account, create the matching section and three editable frames on page `Banners`, then export review PNGs.
25. Add the PNGs at the approved reasoning transitions in local Markdown and the matching Notion draft. Never place a banner before the opening text or after the closing text.

Do not release until `editorial-review.md` contains `Editorial status: APPROVED` with reviewer and date.

## Stop conditions

Stop before outline review when:

- no real-material artifact exists for a practical article;
- fewer than three non-obvious findings are supported;
- the thesis only restates the topic;
- the central practical advice depends only on official documentation;
- product behavior lacks a live or canonical product source;

Stop before drafting when the outline is not human-approved.

Stop before drafting when the approved topic has no `READY FOR DRAFT` keyword brief and no validated `keywords-writing-set.csv`, unless a human explicitly waives keyword research.

Stop before release when the editorial review is not human-approved, claims are expired, sources disagree or product behavior is unverified.

Stop before Human Gate 2 when the publication package is missing or material changes from the approved outline are absent from the editorial decision log.

Stop the banner stage when the full draft is missing, three distinct evidence-safe visual jobs cannot be extracted, or Figma has only view/comment access. Do not replace editable SVG/Figma sources with flattened generated images.
