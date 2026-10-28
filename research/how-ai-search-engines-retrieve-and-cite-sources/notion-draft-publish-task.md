# Notion draft publishing task

Use only the official Notion MCP.

Read these files explicitly as UTF-8:

- `drafts/how-ai-search-engines-retrieve-and-cite-sources.md`
- `system/07-notion-publishing.md`

Required parent:

- title: `Findrix Articles`
- page ID: `3fe6adb77884806b926ac23225bcc019`

The child page title must be `DRAFT - ` followed by the exact H1 article title.

Before creating anything:

1. Confirm the exact parent title and page ID.
2. Search under that parent by exact title and slug.
3. If an exact draft page exists, do not overwrite it; return its URL.

If no exact draft exists:

1. Create one child page under the required parent.
2. Transfer the complete Markdown draft without rewriting or shortening it.
3. Preserve Unicode punctuation correctly.
4. Read the created page back.
5. Verify the exact title, all seven article H2 headings, all three tables, the Sources section and the absence of mojibake sequences such as `вЂ` or `в†`.
6. Return only the page URL and verification summary.

Do not edit the TOPIC page. Do not create banners yet.
