# Findrix article system entry point

This file is the portable entry point for writing a Findrix article. The former monolithic guide was split so editorial, research, SEO, writing and release rules do not compete. Its archived snapshot remains at `system/archive/01_article-writing-guide-v1.md`.

## Required reading order

1. `system/01-editorial-principles.md`
2. `system/02-research-and-evidence.md`
3. `system/03-keyword-research-ahrefs.md`
4. `system/04-outline-and-human-gate.md`
5. `system/05-writing-and-human-editing.md`
6. `system/06-release-and-maintenance.md`
7. `system/07-notion-publishing.md`

Supporting specifications:

- `system/README.md`: architecture and end-to-end workflow.
- `system/EVIDENCE_SCHEMA.md`: source and claim fields.
- `skills/findrix-article-pipeline/SKILL.md`: agent execution instructions.
- `canon/README.md`: portable product, audience and voice canon.
- `strategy-sources/README.md`: topic-discovery inputs.

## Two-stage production rule

### Stage 1: research and outline

The agent produces:

- reader problem;
- research design;
- real-material inventory;
- source manifest and evidence ledger;
- research memo;
- non-obvious findings;
- editorial thesis;
- reader journey;
- opening contract;
- diagnostic action map;
- running-example progression;
- shared decision framework;
- ordered section cards;
- proposed Findrix placement;
- exclusions.

Then the agent stops. No full article is written until a human marks the outline `APPROVED`.

### Stage 2: article and editorial review

After topic approval, the agent collects Ahrefs keywords in `keywords/<slug>/`, prepares the copywriting keyword brief, and then writes from the approved section cards. It performs a human-style editorial pass, maps factual claims and prepares the article for review.

Before the second gate, the agent also prepares a separate publication package and records material editorial decisions. Metadata, answer blocks, takeaways, schema, FAQ and internal-link choices never silently enter the public article body.

The default public-body target is about 10,000 characters including spaces. The active rules and exception policy live in `system/05-writing-and-human-editing.md`.

Then the agent stops again. Release requires a human to mark the editorial review `APPROVED`.

After the complete draft exists, extract and build three explanatory banners according to `system/08-article-visuals.md`. Keep layered SVG sources locally, matching editable frames on Figma page `Banners`, and PNG exports for the article and Notion. After approval, save the approved outline to `topics/<slug>.md`, save the release article to `final/<slug>.md`, and publish the final article to the configured Notion parent page when Notion MCP is connected.

## Master sequence

> reader problem -> research design -> real material -> non-obvious findings -> editorial thesis -> opening contract -> diagnostic action map -> reader journey -> human topic approval -> Ahrefs raw pool -> semantic pruning -> curated writing set -> article -> publication package and decision log -> human editorial approval -> release

The evidence system protects accuracy. The research system creates depth. The editorial system creates sequence. The writing system creates a human voice. None of these layers replaces another.
