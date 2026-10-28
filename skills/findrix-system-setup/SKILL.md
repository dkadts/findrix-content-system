---
name: findrix-system-setup
description: Install, configure, verify or hand off the Findrix content system in a fresh clone. Use for first-time setup, new teammate onboarding, AI-client configuration and pre-handoff readiness checks; do not use for writing content.
---

# Findrix system setup

Set up a fresh clone without exposing credentials, silently changing accounts or weakening the article gates.

## Read first

Read `../../SETUP.md`, `../../README.md` and `../findrix-research-connectors/SKILL.md`.

## Workflow

1. Confirm the current directory is the repository root containing `AGENTS.md`, `skills/` and `system/`.
2. Detect the operating system, installed AI clients and required commands. Run `scripts/bootstrap.ps1`; do not install missing software without permission.
3. If `.env` is missing, copy `.env.example` to `.env`. Never overwrite an existing `.env`, print secret values or commit the file.
4. For Codex, start from the repository root and require the user to approve project trust before diagnosing `.codex/config.toml` or project MCP discovery.
5. Configure only the services the user needs:
   - NotebookLM: named local profile and interactive account login;
   - Ahrefs: MCP key in `AHREFS_MCP_TOKEN`, never the direct API key variable;
   - Notion: OAuth to the intended workspace;
   - Figma: one official plugin or one remote MCP connection, never both;
   - GitHub: local `gh` authentication and a private repository by default.
6. Verify each connection with a read-only status, list or fetch operation. A token existing in `.env` is not proof of a working connection.
7. Run `scripts/validate_repository.ps1` and `scripts/handoff_smoke_test.ps1`.
8. Report a checklist with `READY`, `OPTIONAL`, `MISSING` or `BLOCKED` for the repository, AI client, NotebookLM, Ahrefs, Notion, Figma and GitHub.

## Safety boundaries

- Stop for interactive OAuth or project-trust confirmation; do not automate browser account switching.
- Do not copy cookies, `storage_state.json`, OAuth state or another teammate's profile.
- Do not publish, upload, change permissions, create remote pages or push to GitHub without explicit authorization.
- Do not mark the system ready when required MCP tools are absent or when the smoke test fails.
- External services are optional only when the requested workflow does not need them.

## Completion criteria

The handoff is ready when repository validation and the local smoke test pass, the selected AI client discovers the skills, and every service required for the intended content mode has a verified read-only connection.
