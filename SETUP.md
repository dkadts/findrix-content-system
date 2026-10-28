# Setup and service connections

The repository contains no credentials. Every teammate authenticates locally with the accounts and permissions assigned to them.

## 1. Prerequisites

Required:

- Git;
- PowerShell 7 on Windows or Bash on macOS/Linux;
- Python 3.11 or 3.12;
- at least one supported agent: Codex, Claude Code, Gemini CLI or GitHub Copilot.

Recommended:

- GitHub CLI `gh`;
- Node.js 20+ for MCP-compatible clients;
- Figma desktop or browser access when producing collaborative visuals.

Run the non-destructive environment check:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/bootstrap.ps1
```

## 2. Local environment file

```powershell
Copy-Item .env.example .env
```

Fill only the services you use. `.env` is ignored by Git. Never paste tokens into Markdown, agent prompts, committed MCP files or screenshots.

## 3. Codex

Open the repository root so Codex discovers `AGENTS.md`, `.agents/skills/` and `.codex/config.toml`.

```powershell
codex -C .
```

To load `.env` and start Codex on Windows:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/start_agent.ps1 -Agent codex
```

## 4. Claude Code

Claude Code reads `CLAUDE.md` and `.claude/skills/` from the project. Install and authenticate Claude Code, then run:

```powershell
claude
```

Use a local untracked `.mcp.json` for project MCP servers. Copy `.mcp.json.example`, replace placeholders locally and confirm the file remains ignored.

## 5. Gemini CLI

Gemini CLI reads `GEMINI.md`. Start it from the repository root:

```powershell
gemini
```

The canonical skills remain under `skills/`. If the client does not discover Agent Skills automatically, explicitly ask it to read the matching `SKILL.md` before acting.

## 6. Other AI models

Provide these files as project context:

1. `AI_WORKFLOW.md`;
2. the selected `skills/<name>/SKILL.md`;
3. only the rulebooks and canon files referenced by that skill.

The workflow does not depend on one model vendor. Tool names may differ, but evidence boundaries, output paths and human gates remain unchanged.

## 7. NotebookLM

NotebookLM is connected through the community `notebooklm-py` CLI and repository skill, not through a committed password or cookie file.

Install in an isolated environment:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install "notebooklm-py[browser]"
```

Create a named work profile and authenticate interactively in the browser:

```powershell
notebooklm profile create findrix
notebooklm -p findrix login
notebooklm -p findrix auth check --test --json
notebooklm -p findrix list --json
```

Rules:

- each teammate logs into their own authorized Google account;
- never copy `storage_state.json` into the repository;
- use explicit notebook UUIDs in automation;
- save useful queries and synthesis in the article research log;
- resolve every claim to the original source before publication.

If authentication expires:

```powershell
notebooklm -p findrix auth refresh
notebooklm -p findrix auth check --test --json
```

## 8. Ahrefs

Preferred connection: official hosted Ahrefs MCP with `keywords-explorer`, `serp-overview` and `content-helper`.

Add `AHREFS_MCP_TOKEN` to `.env`. Codex reads the project configuration from `.codex/config.toml` when started through `scripts/start_agent.ps1`.

For another MCP client configure:

- URL: `https://api.ahrefs.com/mcp/mcp?tools=keywords-explorer,serp-overview,content-helper`
- Authorization: bearer token from local environment variable `AHREFS_MCP_TOKEN`

Never commit the resolved header or token. Verify connection by listing the Ahrefs tools before topic research.

Fallback direct API collection uses `AHREFS_API_KEY`:

```powershell
powershell -ExecutionPolicy Bypass -File skills/findrix-article-pipeline/scripts/collect_ahrefs_keywords.ps1 `
  -SeedKeywords 'seed one','seed two' `
  -Country us `
  -OutputDirectory keywords/<slug>
```

## 9. Notion

Notion uses OAuth. Do not store an OAuth token in `.env`.

Codex:

```powershell
codex mcp add notion --url https://mcp.notion.com/mcp
codex mcp login notion
```

Claude Code:

```powershell
claude mcp add --transport http notion https://mcp.notion.com/mcp
```

Authorize the account that has access to the required Findrix workspace. Set `NOTION_ARTICLES_PARENT_PAGE_URL` locally, verify the exact parent title and search for duplicate pages before creating anything.

## 10. Figma

Use the official Figma MCP/plugin connection supported by the active agent client. The production file is configured in `system/08-article-visuals.md`.

- authenticate the account with edit access;
- verify the `Banners` page is visible and editable;
- keep layered SVG files in the repository as portable sources;
- never store Figma or Google credentials in this repository;
- do not treat a browser login as proof that the agent's MCP connection uses the same account.

## 11. GitHub

Authenticate locally:

```powershell
gh auth login --web
gh auth status
```

Use a private repository unless the internal canon, unpublished drafts and interview-derived material have been approved for public release.

## 12. Verification

```powershell
powershell -ExecutionPolicy Bypass -File scripts/validate_repository.ps1
```

The validator checks required files, forbidden tracked paths and skill manifests. It does not validate editorial quality or replace human review.
