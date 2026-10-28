# Release and maintenance

The approved local release artifact belongs in `final/<slug>.md`. If Notion MCP is connected, mirror that unchanged file according to `07-notion-publishing.md` and record the created page URL in the editorial review.

This document owns the second human gate, factual release checks, publishing and refreshes.

## Publication package

Before Human Gate 2, create `research/<slug>/publication-package.md` from `templates/publication-package-template.md`. Keep packaging separate from the public article body.

The package must contain:

- final working title;
- proposed slug and URL;
- target market, locale and spelling convention;
- meta description;
- concise answer block for placement below the H1;
- three to five key takeaways;
- author and last-updated date;
- proposed schema types;
- FAQ questions only when they answer distinct search intent rather than repeat the article;
- internal `Read next` links;
- canonical source and update ownership.

Do not force every optional element into the published page. The package records the editorial decision: `include`, `exclude` or `pending`, with a reason.

## Editorial decision log

Record material changes between the approved outline, draft and release in `editorial-review.md`:

| Change | Reason | Evidence or reviewer | Effect on article | Human Gate 1 return required? |
|---|---|---|---|---|
| | | | | yes / no |

Log changes that affect the opening, argument order, diagnostic branches, examples, product placement, title or scope. Minor copyedits do not need individual entries. If a change alters the thesis or adds an H2, return to Human Gate 1 instead of documenting it after the fact.

Keep a separate pre-publication verification list for unresolved names, URLs, dates, permissions, product wording and schema choices. A decision log explains why the article changed; a verification list records what still needs checking.

## Second human gate

The complete article and `editorial-review.md` go to a human reviewer.

The reviewer checks:

1. Does the article deliver the approved thesis?
2. Is the sequence natural and necessary?
3. Are the non-obvious findings still visible?
4. Does the text contain real material rather than synthetic examples?
5. Does the prose sound authored rather than assembled?
6. Are Findrix mentions specific and proportionate?
7. Are keywords integrated without distorting the language?
8. Are factual and product claims supported?
9. Does the opening deliver the strongest conclusion before methodology?
10. Does the diagnostic framework remain consistent through the example and Findrix section?
11. Is the publication package complete and separate from the public body?
12. Are material editorial changes and unresolved checks recorded?

Release is allowed only when the review file contains:

`Editorial status: APPROVED`

plus reviewer name and approval date.

The matching publication package must also contain:

`Package status: APPROVED`

## Release checks

- Re-open volatile sources and refresh expired claims.
- Verify every number and product behavior statement.
- Confirm that dossier sources, facts appendix and in-context links agree.
- Confirm competitor descriptions against dated primary sources.
- Confirm that competitor-source URLs remain in the dossier and do not appear in the public article.
- Confirm Findrix behavior against a live public page and portable canon.
- Remove internal headers, claim IDs and checklists from published copy.
- Confirm the publication package fields marked `include` match the released page.
- Confirm internal editorial notes and verification items do not enter public copy.
- Confirm every material deviation from the approved outline appears in the editorial decision log.
- Keep Sources and the dossier in the repository.
- Run the pipeline validator at `release` stage.

## Maintenance

Refresh an article without changing its buyer decision or URL unless the search intent has materially changed.

Re-run Ahrefs research when:

- the primary keyword intent changes;
- the SERP composition changes materially;
- a major product category term emerges;
- the article is being substantially repositioned.

Re-run evidence research when claims expire, platform behavior changes or new real-world evidence changes the thesis.
