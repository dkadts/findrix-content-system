---
name: findrix-article-03-keywords
description: Collect Ahrefs data for a human-approved Findrix article outline, remove duplicate meanings and produce a small section-mapped writing set. Use only after Human Gate 1.
---

# Stage 3 — Ahrefs and semantic pruning

Read `../../system/03-keyword-research-ahrefs.md`, the approved topic package and `../../SETUP.md` when connection work is needed.

## Input

- `topics/<slug>.md`;
- approved section structure;
- working title and reader language.

## Work

1. Create `keywords/<slug>/`.
2. Use Ahrefs MCP or the documented API fallback.
3. Preserve raw exports without drafting from them.
4. Cluster by reader intent, required answer and approved section.
5. Remove semantic duplicates, adjacent but irrelevant demand and phrases that would distort the thesis.
6. Save the small active set to `keywords-writing-set.csv`.
7. Complete `keyword-brief.md` with `READY FOR DRAFT`.

## Stop

If keyword evidence requires a structural change, return to Human Gate 1. Otherwise continue to `findrix-article-04-draft`.
