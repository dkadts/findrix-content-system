# Article banners

Create exactly three explanatory banners only after the complete article draft exists. The draft, not the title or keyword list, is the source for banner meaning.

## Responsibility

The banner system turns the article's strongest reasoning into visual reading aids. It does not create decorative illustrations or repeat headings as posters.

Use three different editorial jobs when the draft supports them:

1. **Core distinction:** make the article's main non-obvious thesis immediately legible.
2. **Decision aid:** show a diagnostic tree, comparison, sequence or framework the reader can apply.
3. **Concrete example:** visualize the running example, before/after state or approved calculation.

If the draft cannot support three distinct jobs without repetition, return to the article editor instead of inventing material.

## Extraction pass

Before designing, read the full draft and extract:

- the one-sentence editorial thesis;
- the three strongest supported conclusions;
- the running example and how it changes;
- any decision rule, sequence, comparison or diagnostic branch;
- the exact facts, labels and numbers each visual may use;
- the paragraph after which each banner resolves a reader question.

Rank candidates by reader utility, not visual attractiveness. Select three that advance different parts of the argument and do not duplicate adjacent prose.

## Placement

- Place banners inside the article at three different reasoning transitions.
- Never place a banner before the opening text or after the closing text.
- Place each banner after the text has introduced the problem but before the next reasoning step depends on it.
- Do not interrupt a sentence, list, table or example.
- Record an exact insertion anchor in `banner-brief.md`: preceding H2 plus the final sentence before the banner.

## Required artifact set

For each article use:

```text
banners/<slug>/
  banner-brief.md
  svg/
    01-core-distinction.svg
    02-decision-aid.svg
    03-example.svg
  preview/
    01-core-distinction.png
    02-decision-aid.png
    03-example.png
```

The SVG files are the portable local source of truth. The matching Figma frames are the collaborative editing surface. PNG files are delivery exports for Markdown and Notion, not editable masters.

## Figma destination

- File: `Findrix`
- UI kit: `https://www.figma.com/design/joloz4bQ0N8xlSKgyQjMJa/Findrix?node-id=0-1`
- Page: `Banners`
- Account: any authorized Findrix account with edit access

Before every production run, verify that the active Figma session can edit the file and that the `Banners` page is visible. Viewing or commenting access is insufficient. Never request, store or automate account credentials.

Use exactly one owner of the official remote server `https://mcp.figma.com/mcp`: the installed Figma plugin when the client supports it, or one manual MCP entry otherwise. Do not configure both. OAuth is account-specific; a Figma or Google login in an unrelated browser profile does not connect the AI client.

Create one section named `<slug>` on `Banners`, containing three 1600 x 900 frames named:

- `<slug> / 01 / core-distinction`
- `<slug> / 02 / decision-aid`
- `<slug> / 03 / example`

Import or recreate every local SVG as editable Figma objects. Do not paste a flattened screenshot into a frame and call it complete.

## Layer contract

Every SVG and Figma frame must keep these named top-level groups, in this order:

1. `01_background`
2. `02_brand_grid`
3. `03_primary_visual`
4. `04_supporting_visual`
5. `05_title`
6. `06_explanation`
7. `07_labels_and_data`
8. `08_brand_mark`

Rules:

- Keep live text as text; never convert it to outlines.
- Keep each chart, card, connector, icon and annotation independently selectable.
- Use deterministic IDs and meaningful nested names such as `metric_card_visibility` or `arrow_source_to_answer`.
- Do not embed the entire composition as one raster image.
- Raster images are allowed only as a separately named layer when the approved example genuinely requires a photo or screenshot.
- Conceptual product UI must be labelled as an illustration in the brief and must not impersonate a real Findrix screenshot.

## Copy contract

Every banner must contain useful text, but less text than the surrounding article:

- title: one supported conclusion, normally 4-10 words;
- explanation: optional, one sentence of no more than 22 words;
- labels: only terms required to understand the visual;
- numbers: only values already approved in the draft and evidence ledger;
- CTA: prohibited unless the banner illustrates a real product action described at that point in the article.

Avoid vague poster copy such as `Win AI search` or `Make your brand visible`. A reader should understand the specific point without guessing.

## Visual language

Use components and styles from the Findrix UI kit rather than approximating the brand from memory. The reference folder at `banners/references/` establishes the preferred editorial language:

- warm white or restrained dark stage;
- black typographic hierarchy with vivid Findrix green accents;
- soft mint glows, light grid or halftone structure;
- rounded cards, thin connectors, restrained shadows and generous whitespace;
- diagrams, product cards, comparisons, timelines and data views over abstract imagery;
- one dominant message and one clear visual path per frame.

Do not copy a reference composition literally. Reuse its hierarchy and visual grammar.

## Visualize the hard parts

Every place where the text is hardest to follow gets a visual: a mechanism with several steps, a comparison of numbers, a distribution, a before-and-after. Find these places during the extraction pass and plan one image each. The three banners above are a minimum, not a limit.

- Draw article images in Figma following the `findrix-design` skill. Start from the approved blocks in the design collection.
- Little text inside an image: a heading that states the conclusion and the visual itself. No explanatory panels or paragraphs.
- Put a one-line caption under every image: what to take from it, the source of its numbers, and "illustration" when it is not real data.

## Product screenshots

Every article must include at least two Findrix product screenshots in addition to the explanatory banners (rule set by Evgenia, 29 Oct 2026).

- Show the module the text is talking about at that point, usually in the Findrix section or where a capability is first mentioned.
- Use a real interface capture or a faithful recreation in Figma built from the live interface. A recreation is labelled as such in its footnote ("Recreated from the Findrix interface").
- Crop to the part that carries the point: one panel, table or set of cards, not a whole screen.
- Remove or anonymize client names, domains and any client data before publishing.
- Only show features that are live in production according to the product canon.
- Card titles or labels may be relabelled to match the article's own terms; say so in the footnote.
- Screenshots do not count toward the three explanatory banners.

## Evidence and integrity

- Use only claims, examples and numbers already approved in the draft.
- Map every factual visual element to a claim ID or mark it `illustrative` in `banner-brief.md`.
- Never invent customer results, research findings, product metrics or interface capabilities.
- Do not use competitor logos or competitor-owned research links.
- Do not present illustrative calculations as measured Findrix results.
- Preserve uncertainty and scope qualifiers from the article.

## Production sequence

1. Confirm the complete draft exists.
2. Run the extraction pass and fill `banner-brief.md`.
3. Check that the three selected concepts are distinct and evidence-safe.
4. Verify edit access to the Findrix Figma file and `Banners` page.
5. Create the three layered local SVGs at 1600 x 900.
6. Create the article section and three editable Figma frames using the same names and layer contract.
7. Compare the frames with the UI kit and reference set.
8. Export review PNGs at 1600 x 900.
9. Inspect text, clipping, contrast, layer names, unsupported claims and placement.
10. Insert the PNGs into local Markdown and the matching Notion draft at the approved anchors.
11. Record Figma section URL, local paths and Notion placement in `banner-brief.md`.

Do not add another human gate by default. If Figma edit access, evidence or exact placement is unresolved, stop the banner stage and report the blocker without producing flattened substitutes.

## Quality gate

A banner is complete only when:

- it explains a specific point from the article;
- it contains readable, exact copy;
- it has no unsupported claim;
- it is not redundant with another banner;
- every required layer exists and remains editable;
- local SVG and Figma frame use matching names;
- the 1600 x 900 PNG export has no clipping or illegible text;
- it appears at the approved position in the local draft and Notion.
