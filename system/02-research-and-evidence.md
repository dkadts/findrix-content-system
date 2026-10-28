# Research and evidence

This document owns research design, source collection, NotebookLM usage, evidence quality and factual traceability. It does not determine the article structure.

## Research design comes before collection

For each editorial question, define what evidence would change the answer.

The research design must include:

1. Claims that require official documentation.
2. Field evidence needed to understand actual behavior.
3. Product facts that require Findrix canon or live-page confirmation.
4. Counterarguments and alternative explanations.
5. Reader language or customer evidence.
6. Keyword and SERP questions to investigate after the editorial thesis is formed.

## Required source roles

Do not treat source count as research depth. Cover the roles relevant to the topic:

| Role | Typical source |
|---|---|
| Platform truth | Official documentation, changelog or policy |
| Real behavior | Prompt runs, logs, screenshots, observed pages or product data |
| Buyer reality | Approved interview, audience canon or public buyer language |
| Independent check | Reporting, peer-reviewed research or a third-party analysis with method |
| Findrix behavior | Live Findrix page and portable product canon |
| Counterevidence | A source or example that could weaken the working thesis |

For practical playbooks, official documentation alone is insufficient.

## NotebookLM boundary

NotebookLM is a retrieval and synthesis assistant, not evidence.

- Keep strategy discovery separate from article-specific research.
- Use explicit notebook IDs.
- Save the research questions and useful NotebookLM outputs in the article research directory.
- Resolve every NotebookLM reference to the original source.
- Treat unsupported conclusions as hypotheses.
- Do not move prose from NotebookLM directly into the article.

## Research memo

Before building an outline, create a research memo inside the article dossier containing:

- what the sources agree on;
- what they disagree on;
- what surprised us;
- which common assumption failed;
- what readers usually do wrong;
- what should be prioritized first and why;
- what remains unknown;
- which real artifacts can appear in the article.

This memo is the bridge between evidence and editorial reasoning.

## Evidence ledger

Each factual claim receives one stable claim ID. Record its source, exact support, checked date, expiry, intended use and limitations according to `EVIDENCE_SCHEMA.md`.

`approved` means only that the claim is supported. It does not mean the claim deserves space in the article. Include it only when it changes an action, conclusion or reader understanding.

## Source diversity gate

The outline cannot enter human review when:

- the central practical advice is supported only by official documentation;
- the article has no real-material artifact;
- the working thesis has no counterargument;
- product claims rely on an editorial guide instead of product canon or a live page;
- the evidence ledger and article source list disagree.

## Competitor-source boundary

Competitor documentation, studies, benchmarks and blog research may be used as internal evidence when they are the primary source for a competitor's own method. Preserve the exact URL in the dossier and claim ledger.

Do not publish outbound links to competitor-owned research, methodology, help-center or blog pages in the article body or public Sources section. Name the vendor and paraphrase the supported fact when necessary; keep the traceable URL in the internal dossier and facts appendix. Independent research, platform documentation and Findrix-owned pages may remain linked.
