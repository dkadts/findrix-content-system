# Figma MCP test task

Use only the connected Figma MCP, not browser automation.

Target file:
`https://www.figma.com/design/joloz4bQ0N8xlSKgyQjMJa/Findrix?node-id=0-1`

Target page: `Banners`

Read these local sources first:

- `banners/how-to-report-ai-visibility-to-executives/banner-brief.md`
- `banners/how-to-report-ai-visibility-to-executives/svg/01-metric-to-budget-decision.svg`
- `system/08-article-visuals.md`

Create exactly one test frame named:

`how-to-report-ai-visibility-to-executives / 01 / metric-to-budget-decision`

Requirements:

- 1600 x 900.
- Recreate or import the SVG as editable Figma objects.
- Preserve the eight named top-level layer groups from the SVG.
- Keep text editable; do not outline it.
- Do not flatten the composition into a bitmap.
- Reuse Findrix UI kit styles or components when the MCP supports them.
- Do not alter or delete existing frames.
- Return the created node URL and confirm whether every required layer is editable.
- If the MCP session lacks write access, stop and report the exact access state without using a browser fallback.
