# Notion publishing

Notion is a collaboration destination, not the canonical article store. The approved Markdown file in `final/` remains the release artifact.

## Connection

Use the official hosted Notion MCP server:

`https://mcp.notion.com/mcp`

Authentication uses OAuth. Do not put OAuth tokens in `.env` or repository files. Each colleague authorizes their own Notion account and receives only the access allowed by that account.

The shared server configuration lives in `.codex/config.toml`. Open the cloned repository as the Codex project root so the project-level configuration is discovered, then run `codex mcp login notion` locally.

## Destination

Use the shared Notion parent page `Findrix Articles`:

`https://app.notion.com/p/Findrix-Articles-3fe6adb77884806b926ac23225bcc019`

Keep the same URL in `NOTION_ARTICLES_PARENT_PAGE_URL=` in `.env`.

Notion uses pages and databases rather than filesystem folders. The configured parent page is the team's article folder.

## Publishing contract

Publish both collaboration artifacts as separate child pages under this exact parent:

- `TOPIC - <approved title>` after Human Gate 1;
- `DRAFT - <approved title>` when the full draft is ready for Human Gate 2.

After Human Gate 2 and release validation, the approved Markdown in `final/` remains the canonical release artifact.

1. Save the approved topic as `topics/<slug>.md` or the working article in its declared draft path.
2. Read `NOTION_ARTICLES_PARENT_PAGE_URL` from `.env` and confirm the exact page ID.
3. Confirm the parent title is `Findrix Articles` and the URL ends in `3fe6adb77884806b926ac23225bcc019`.
4. Search by slug, title and `TOPIC -` or `DRAFT -` prefix to avoid duplicates.
5. Create the matching child page under that parent, never under a same-named page elsewhere.
6. Transfer the complete document without silently rewriting it.
7. Read the page back and compare headings, tables and links with the Markdown source.
8. Record the draft or final Notion URL in `research/<slug>/editorial-review.md`.
9. After layered SVG production and Figma verification, upload the three reviewed PNG exports to the matching `DRAFT -` page at the exact anchors defined in `banners/<slug>/banner-brief.md`. Figma and local SVGs remain the editable sources.

## Safety rules

- Never publish an unapproved outline. Draft articles may be published only with the `DRAFT -` prefix for Human Gate 2.
- Never overwrite an existing page without explicit approval.
- Stop if the parent page is missing or ambiguous.
- Preserve source links and heading order.
- Never place an article banner before the opening text or after the closing text.
- Share the parent page with colleagues in Notion.

## Codex setup

```powershell
codex mcp add notion --url https://mcp.notion.com/mcp
codex mcp login notion
```

Restart Codex if Notion tools do not appear immediately.
