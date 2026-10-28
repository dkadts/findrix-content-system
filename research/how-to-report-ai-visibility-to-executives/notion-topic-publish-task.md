# Notion topic publishing task

Use only the official Notion MCP.

Read `topics/how-to-report-ai-visibility-to-executives.md` explicitly as UTF-8.

Required parent:

- title: `Findrix Articles`
- page ID: `3fe6adb77884806b926ac23225bcc019`

The child title must be `TOPIC - ` followed by the exact H1 article title after the `Topic package: ` prefix.

Before creating anything:

1. Confirm the exact parent title and page ID.
2. Search under that parent by exact title and slug.
3. If an exact topic page exists, do not overwrite it; return its URL.

If no exact topic exists:

1. Create one child page under the required parent.
2. Transfer the complete approved Markdown topic without rewriting or shortening it.
3. Preserve Unicode punctuation correctly.
4. Read the created page back.
5. Verify the exact title, all seven section-card H2 headings, the executive decision table and final `APPROVED` status.
6. Verify that no mojibake sequences remain.
7. Return only the page URL and verification summary.

Do not create a draft article.
