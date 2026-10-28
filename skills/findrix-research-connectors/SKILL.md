---
name: findrix-research-connectors
description: Configure or diagnose the Findrix content system's NotebookLM, Ahrefs, Notion and Figma connections without exposing credentials or confusing synthesis with evidence. Use for setup, authentication checks and service troubleshooting; do not use for writing content.
---

# Findrix research connectors

Read `../../SETUP.md` and the relevant service rulebook before changing configuration.

## Service boundaries

- **NotebookLM:** use the `notebooklm-py` CLI with a named local profile. It is a retrieval and synthesis tool, not a citable source.
- **Ahrefs:** prefer the hosted MCP; use the direct API script only as a documented fallback. Never invent metrics.
- **Notion:** use OAuth. Markdown remains canonical and remote writes require the applicable content approval.
- **Figma:** verify the active MCP account has edit access. Local layered SVG remains the portable source.

## Diagnostic sequence

1. Identify the active agent client and project root.
2. Confirm required commands are installed without installing anything automatically.
3. Confirm the local environment variable is present without printing its value.
4. Test authentication using the service's read-only status or list command.
5. Confirm the expected account, workspace, notebook or destination.
6. Report the smallest corrective action.
7. Stop before destructive operations, permission changes or remote writes unless explicitly approved.

## NotebookLM checks

Use an explicit profile and notebook UUID:

```powershell
notebooklm -p findrix auth check --test --json
notebooklm -p findrix list --json
```

If stale, refresh the same profile before creating another one. Never copy authentication state into the repository.

## Ahrefs checks

Verify that the client exposes `keywords-explorer`, `serp-overview` or `content-helper`. A token existing in `.env` does not prove the MCP server started successfully.

## Notion and Figma checks

Read the destination before writing. Confirm the exact page/file identity and access level. Browser authentication and MCP authentication may belong to different accounts.
