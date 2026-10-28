# NotebookLM research log: How to Fix Incorrect Information About Your Brand in AI Answers

## Session

| Field | Value |
|---|---|
| Notebook | `7c638df3-b43e-4da2-af49-8eaf19e9a50d` |
| Account | authorized research account used for this historical run |
| Refreshed | 2026-10-19 |
| Role | Retrieval and contradiction discovery only; original sources remain the evidence |

## Source audit

- Existing public sources rechecked: Google Organization structured data, Google structured-data guidelines, Google recrawling guidance, OpenAI crawlers, Perplexity crawlers and IndexNow FAQ.
- Added `Retrieval-Augmented Generation with Conflicting Evidence` (`arXiv:2504.13079`) to test the assumption that one corrected page resolves conflicting evidence.
- Added `POSIX: A Prompt Sensitivity Index For Large Language Models` (Findings of EMNLP 2024) to test the assumption that one phrasing and one answer are sufficient.
- The live Findrix methodology URL still fails NotebookLM ingestion. It is verified directly outside NotebookLM.
- Internal buyer interviews and the approved outline remain local and were not uploaded to NotebookLM.

## Research question submitted

Using only the selected public sources, audit the approved article logic for "How to Fix Incorrect Information About Your Brand in AI Answers".

Return:

1. Five conclusions that directly change a marketer's next action.
2. Contradictions or limits that weaken common advice.
3. Which claims about source tracing, structured data, recrawling, crawler access and repeated testing are supported versus unsupported.
4. At least three non-obvious findings suitable for an evidence-led outline.
5. Claims the article must not make.

Distinguish source evidence from inference. Do not cite the existing article draft or invent success thresholds.

## NotebookLM response

### Useful conclusions retained

1. Search crawlers, training crawlers and user-initiated fetchers are different controls. Checking the wrong user agent can produce a technically correct but operationally useless fix.
2. Recrawl requests and IndexNow are discovery signals, not correction mechanisms or answer-update guarantees.
3. Visible page content must be corrected before structured data is used to reinforce the same fact.
4. Conflicting evidence is itself a retrieval problem. Correcting one page is insufficient when other first-party or third-party surfaces still carry the old fact.
5. Minor prompt changes can produce divergent outputs. Before/after verification therefore freezes the exact buyer question and separates repeated runs by engine.

### NotebookLM inferences rejected or narrowed

- Rejected the suggestion to add few-shot examples to the verification prompt. The cited POSIX study shows reduced prompt sensitivity in its evaluated tasks, but changing a natural buyer question into a few-shot evaluation changes the object being measured.
- Rejected any universal success threshold such as `10/10` or `90%`. None of the selected sources establishes a threshold for commercial AI-answer monitoring.
- Narrowed the RAG conflict paper to one claim: conflicting retrieved evidence can make answer selection harder in evaluated RAG settings. It does not prove which page a commercial engine used or that correcting every directory will change an answer.
- Rejected causal language connecting recrawling, crawler access or schema deployment to a later answer change.

### Research consequence

The article keeps its approved five-step workflow, but Step 3 becomes more important: the reader must classify the evidence surface before acting. Step 5 must compare the same questions and engines across repeated runs; it cannot use one screenshot or a newly optimized prompt.
