# Findrix portable content system

This package separates evidence, research depth, editorial structure, prose and release control across articles and founder LinkedIn posts. Copying `SMM/articles/` is sufficient to share the system with another Findrix colleague.

## Package map

| Path | Responsibility |
|---|---|
| `../01_article-writing-guide.md` | Entry point and mandatory sequence |
| `01-editorial-principles.md` | Reader problem, depth standard and thesis |
| `02-research-and-evidence.md` | Research design, NotebookLM, sources and claims |
| `03-keyword-research-ahrefs.md` | Ahrefs MCP/API keyword workflow |
| `04-outline-and-human-gate.md` | Reader journey, section cards and first approval |
| `05-writing-and-human-editing.md` | Prose, voice and human editorial pass |
| `06-release-and-maintenance.md` | Second approval, release and refresh |
| `07-notion-publishing.md` | Notion MCP publishing and collaboration |
| `08-article-visuals.md` | Post-draft banner extraction, layered SVG and Figma workflow |
| `09-content-modes.md` | Routing between long-form and founder LinkedIn content |
| `10-yosif-linkedin.md` | Yosif post stages, content grid, gates and creatives |
| `11-industry-radar.md` | Current-news intake, NotebookLM synthesis and novelty gate |
| `content-history-index.md` | Published/approved questions, conclusions and reuse boundaries |
| `EVIDENCE_SCHEMA.md` | Source and claim field specification |
| `templates/` | Dossier, keyword, outline and editorial review templates |
| `../canon/` | Portable product, audience and voice canon |
| `../strategy-sources/` | Portable topic-discovery inputs |
| `../topics/` | Human-approved Stage 1 topic packages |
| `../keywords/` | Ahrefs research for human-approved topics |
| `../final/` | Human-approved final Markdown articles |
| `../skills/findrix-article-pipeline/` | Agent instructions and scripts |
| `../skills/findrix-article-01-research/` through `findrix-article-06-visuals-publish/` | Sequential article stages with explicit inputs, outputs and human gates |
| `../skills/findrix-content-pipeline/` | Content router and Yosif LinkedIn workflow |
| `../linkedin/yosif/` | Founder post cards, drafts, approved posts and creatives |

## Master workflow

New users start with `findrix-article-pipeline`; it invokes the six numbered article skills in sequence and resumes from existing artifacts.

1. **Reader problem:** define the situation, job and consequence.
2. **Research design:** decide what official, field, buyer, independent, product and counterevidence is required.
3. **Real material:** collect cases, outputs, pages, logs, interviews or product data.
4. **Evidence:** build the source manifest, atomic claim ledger and contradiction log.
5. **Research memo:** identify agreements, contradictions, surprises, mistakes and priority rules.
6. **Non-obvious findings:** document at least three findings that change reader action.
7. **Editorial thesis:** state the researched answer and priority.
8. **Reader journey:** order the changes in reader understanding.
9. **Opening contract:** place the strongest conclusion, supporting observation and practical consequence within the first 150-250 words.
10. **Diagnostic action map:** connect each observed condition to its first action and blocking exception.
11. **Running-example progression:** show how one situation changes across the article while separating observed and illustrative material.
12. **Framework continuity:** reuse one decision model in the example, recommendations and Findrix mapping.
13. **Section cards:** specify each H2's answer, evidence, real material, source scope, action and transition.
14. **Human gate 1:** approve or edit topics, order, thesis, opening, action map, examples and product placement.
15. **Ahrefs research:** collect keyword demand for the approved topic without silently changing its argument.
16. **Semantic pruning:** collapse duplicate meanings and create a small `keywords-writing-set.csv` mapped to approved sections.
17. **Copywriting brief:** decide title language, terminology, questions and exclusions.
18. **Draft:** write only from the approved topic package and curated keyword brief; target about 10,000 public-body characters.
19. **Human editorial pass:** remove template rhythm, repetition, synthetic examples and generic product copy.
20. **Publication package:** prepare metadata, answer block, takeaways, schema, FAQ and internal next links separately from the article body.
21. **Decision log:** record material changes and unresolved publication checks.
22. **Human gate 2:** approve the complete text, packaging and factual/product treatment.
23. **Release:** refresh volatile evidence, run validation and save to `final/`.
24. **Banners:** extract three distinct visual jobs from the completed draft, create layered local SVGs and matching editable frames on Figma page `Banners`.
25. **Notion:** publish the unchanged final article and insert the exported banner PNGs at their approved anchors.

## Mandatory stop points

### Stop 1: before article prose

The agent must stop after creating `outline-review.md`. Drafting is blocked until a human sets:

`Outline status: APPROVED`

### Stop 2: before release

The agent must stop after creating `editorial-review.md`. Release is blocked until a human sets:

`Editorial status: APPROVED`

## Per-article research directory

Each article uses:

```text
research/<slug>/
  research-dossier.md
  notebook-research-log.md
  outline-review.md
  editorial-review.md
  publication-package.md

keywords/<slug>/
  keywords-ahrefs.json
  keywords-ahrefs.csv
  keywords-writing-set.csv
  keyword-brief.md

banners/<slug>/
  banner-brief.md
  svg/
    01-core-distinction.svg
    02-decision-aid.svg
    03-example.svg
  preview/
    01-core-distinction.png
    02-decision-aid.png
    03-example.png
```

## Source of truth

NotebookLM and Ahrefs are research tools. Neither decides the article angle.

- Original sources support factual claims.
- Real artifacts support practical depth.
- The research memo produces insights.
- The editorial thesis controls the article.
- Ahrefs informs packaging and search intent; only the semantically pruned writing set enters drafting.
- Human reviewers control outline approval and release.

## Commands

Create a new article research project:

```powershell
powershell -ExecutionPolicy Bypass -File SMM/articles/skills/findrix-article-pipeline/scripts/new_article_project.ps1 `
  -Slug <article-slug>
```

After Human Gate 1, create its keyword project:

```powershell
powershell -ExecutionPolicy Bypass -File SMM/articles/skills/findrix-article-pipeline/scripts/new_keyword_project.ps1 `
  -Slug <article-slug>
```

Collect Ahrefs keywords through API v3:

Load `AHREFS_API_KEY` from the local untracked `.env`, then run:

```powershell
powershell -ExecutionPolicy Bypass -File skills/findrix-article-pipeline/scripts/collect_ahrefs_keywords.ps1 `
  -SeedKeywords 'incorrect ai brand information','fix wrong ai answer' `
  -Country us `
  -OutputDirectory keywords/<slug>
```

Start Codex with the Ahrefs MCP token loaded from `.env`:

```powershell
powershell -ExecutionPolicy Bypass -File SMM/articles/skills/findrix-article-pipeline/scripts/start_articles_codex.ps1
```

After the full draft exists, scaffold its layered banner project:

```powershell
powershell -ExecutionPolicy Bypass -File SMM/articles/skills/findrix-article-pipeline/scripts/new_banner_project.ps1 `
  -Slug <article-slug> `
  -ArticleTitle '<article title>' `
  -DraftPath 'SMM/articles/<draft>.md'
```

Validate the outline before Human Gate 1:

```powershell
powershell -ExecutionPolicy Bypass -File SMM/articles/skills/findrix-article-pipeline/scripts/validate_article.ps1 `
  -DossierPath SMM/articles/research/<slug>/research-dossier.md `
  -Stage outline
```

Validate the approved topic and keyword brief before drafting:

```powershell
powershell -ExecutionPolicy Bypass -File SMM/articles/skills/findrix-article-pipeline/scripts/validate_article.ps1 `
  -DossierPath SMM/articles/research/<slug>/research-dossier.md `
  -Stage keywords
```

Validate before release:

```powershell
powershell -ExecutionPolicy Bypass -File SMM/articles/skills/findrix-article-pipeline/scripts/validate_article.ps1 `
  -DossierPath SMM/articles/research/<slug>/research-dossier.md `
  -ArticlePath SMM/articles/<article>.md `
  -Stage release
```
