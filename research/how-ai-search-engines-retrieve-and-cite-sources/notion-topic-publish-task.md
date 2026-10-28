# Notion topic publishing task

Use only the official Notion MCP.

Read:

- `topics/how-ai-search-engines-retrieve-and-cite-sources.md`
- `system/07-notion-publishing.md`
- `.env` only to confirm `NOTION_ARTICLES_PARENT_PAGE_URL`; never output secret values.

Publish the complete approved Markdown topic as a child page titled:

`TOPIC - How AI Search Engines Retrieve and Cite Sources — and What Brands Can Actually Influence`

Required parent:

`Findrix Articles`

The parent URL must end in `3fe6adb77884806b926ac23225bcc019`.

Before creating anything:

1. Confirm the exact parent title and page ID.
2. Search under that parent by exact title and slug to avoid duplicates.
3. If an exact page already exists, do not overwrite it; return its URL.

If no exact page exists:

1. Create one child page under that exact parent.
2. Transfer the complete topic package without rewriting or shortening it.
3. Read the created page back and verify title, all H2 headings, tables and final APPROVED status.
4. Record the resulting Notion URL and verification status in `research/how-ai-search-engines-retrieve-and-cite-sources/editorial-review.md`.

Do not create a draft article. Do not publish anywhere else. Do not edit the approved topic file.
