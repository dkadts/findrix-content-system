# Findrix Content System instructions

Read `AI_WORKFLOW.md` before producing or changing content.

## Routing

- Use `$findrix-system-setup` for first-time installation, teammate onboarding and handoff verification.
- Use `$findrix-article-pipeline` for long-form articles.
- Use `$findrix-content-pipeline` for Yosif LinkedIn posts and content grids.
- Use `$findrix-research-connectors` for NotebookLM, Ahrefs, Notion or Figma setup and diagnostics.
- Use `$findrix-visual-pipeline` for banners and post creatives.

## Repository rules

- Treat `system/` and `canon/` as maintained source-of-truth documentation.
- Preserve both human approval gates.
- Keep all project outputs inside this repository.
- Never commit `.env`, authentication state, cookies, local models or tool runtimes.
- Do not publish, overwrite remote documents, commit or push without explicit user approval.
- Prefer focused edits. Do not rewrite approved copy unless the task requires it.
