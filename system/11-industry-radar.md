# Industry radar and topic freshness

This stage grounds the content plan in current industry events instead of recycling evergreen themes. It runs before a five-post LinkedIn grid or a new article topic is proposed.

## Editorial principle

News is the trigger, not the finished idea.

A publishable topic must combine:

`current event or new evidence + Findrix-relevant tension + original interpretation + useful reader consequence`

Do not publish a news summary that the reader could get from the announcement itself.

## Scan window

Use two horizons:

- **14 days:** product launches, model/search changes, policies, experiments, public incidents and strong discussions.
- **90 days:** research, methodology shifts and patterns that need more than one event to become meaningful.

Record both publication date and event/effective date. Prefer the event date when deciding whether the signal is current.

## Source priority

1. Official model, platform and search documentation or changelogs.
2. Original research papers, datasets and methodology pages.
3. Primary company announcements and first-party product evidence.
4. Credible reporting that adds verified context unavailable in the announcement.
5. Practitioner posts only as a lead, opinion or field observation requiring verification.

Do not treat a viral post, search snippet or NotebookLM answer as evidence.

## NotebookLM workflow

Maintain one explicit industry-radar notebook per quarter. Use its full notebook ID in automation.

1. Scan current sources and shortlist only relevant URLs or documents.
2. Add the original sources to NotebookLM with source title, date and source role preserved in the local signal log.
3. Ask NotebookLM to compare sources, surface contradictions and identify what changed from prior guidance.
4. Resolve every useful NotebookLM statement back to the original source.
5. Save synthesis locally; do not cite NotebookLM publicly.
6. Keep article-specific research in a separate notebook when a signal becomes an approved article.

NotebookLM is the comparison workspace. Original sources remain the evidence.

## Signal card

Create one card per candidate development using `industry-signal-template.md` and store it under:

`SMM/articles/research/industry-radar/YYYY-MM/<signal-slug>.md`

Each card must answer:

- What actually changed?
- Why does it matter to a GEO specialist or marketing lead now?
- What common interpretation is too shallow?
- What can Findrix add through data, product experience or founder judgment?
- What new action, test or decision will the reader receive?
- Which existing Findrix content is closest to this topic?

## Novelty gate

Search these locations before approving a topic:

- `SMM/articles/topics/`
- `SMM/articles/final/`
- `SMM/articles/linkedin/yosif/topics/`
- `SMM/articles/linkedin/yosif/drafts/`
- `SMM/articles/linkedin/yosif/final/`
- the approved-post spreadsheet and Notion index when available.
- `SMM/articles/system/content-history-index.md`

Compare the candidate against existing content on four levels:

1. **Subject:** the broad domain is the same.
2. **Question:** the reader is asking the same thing.
3. **Conclusion:** the proposed answer is materially the same.
4. **Evidence:** the post relies on the same example or proof.

Shared subject alone is acceptable. Repeated question plus repeated conclusion is a duplicate unless a current event materially changes the answer.

Classify each candidate:

- `NEW`: new question or materially new conclusion.
- `UPDATE`: a current event changes or challenges an existing conclusion.
- `NEW ANGLE`: same subject, different reader decision and evidence.
- `DUPLICATE`: same question, conclusion and practical payoff.
- `WEAK SIGNAL`: current but not relevant enough to justify content.

Only `NEW`, `UPDATE` and `NEW ANGLE` can enter a content grid.

After Human Gate 2, add the approved question, conclusion and reuse boundary to `content-history-index.md`.

## Selection score

Score from 0 to 2 on each dimension:

- recency;
- audience consequence;
- evidence strength;
- Findrix-specific interpretation;
- novelty against the archive;
- practical or visual potential.

Do not select a topic scoring below `8/12`, or scoring `0` for evidence, novelty or audience consequence.

## From signals to a content grid

The five posts do not need to cover five unrelated news items. A stronger sequence can use:

- two timely signals;
- one founder response;
- one practical test;
- one proof or product artifact.

The sequence must state why each post belongs now and how it differs from previously published material.
