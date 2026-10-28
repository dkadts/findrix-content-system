# Universal AI workflow

This file is the model-neutral operating contract for the repository. Agent-specific files may route here but must not weaken these rules.

## Select the mode

- System installation or handoff: use `skills/findrix-system-setup/SKILL.md`.
- Long-form article: start with `skills/findrix-article-pipeline/SKILL.md`; it orchestrates the numbered article-stage skills in order.
- Yosif LinkedIn content: use `skills/findrix-content-pipeline/SKILL.md`.
- Service setup or diagnostics: use `skills/findrix-research-connectors/SKILL.md`.
- Article or LinkedIn visuals: use `skills/findrix-visual-pipeline/SKILL.md`.

## Non-negotiable boundaries

1. Use original sources for factual claims. NotebookLM output is never evidence by itself.
2. Never invent Ahrefs metrics, product behavior, customer results, quotes or examples presented as observed.
3. Preserve the two human gates: approve structure before prose; approve full copy before release.
4. Keep raw keyword pools out of prose. Draft only from the semantically pruned writing set.
5. Keep Markdown local files canonical. Notion and Figma are collaboration surfaces.
6. Do not expose credentials, cookies, private customer data or unpublished interview material.
7. Ask before external mutation: publishing, overwriting remote pages, changing access, committing or pushing.

## Required order

`reader problem → research design → real material → evidence → findings → thesis → reader journey → Human Gate 1 → keyword research → draft → Human Gate 2 → release → visuals`

## Where to start

Read only the files required by the selected skill. Do not load every canon, transcript and archive file into context by default.

## Output locations

- Article topic package: `topics/<slug>.md`
- Article research: `research/<slug>/`
- Keywords: `keywords/<slug>/`
- Article draft: `drafts/<slug>.md`
- Approved article: `final/<slug>.md`
- LinkedIn planning and output: `linkedin/yosif/`
- Visuals: `banners/` or the matching LinkedIn campaign directory
