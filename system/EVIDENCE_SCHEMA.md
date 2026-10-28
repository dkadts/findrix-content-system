# Evidence schema

## Source manifest

Each source receives a stable ID such as `S-001`.

| Field | Required | Rule |
|---|---|---|
| ID | Yes | Stable within the dossier |
| Title | Yes | Exact published title or local filename |
| Publisher | Yes | Organization responsible for the content |
| Type | Yes | `findrix-public`, `internal`, `vendor`, `platform`, `study`, `reporting` |
| URL or path | Yes | Original source, never a search-results URL |
| Published | When known | Original publication or update date |
| Accessed | Yes | Date the source was opened |
| Tier | Yes | `1` to `5` using the hierarchy in `README.md` |
| Notebook source ID | Optional | Retrieval pointer, not evidence |
| Notes | Optional | Scope, method or known limitation |

## Evidence ledger

Each row contains one atomic, independently falsifiable claim.

| Field | Required | Rule |
|---|---|---|
| Claim ID | Yes | `C-001`, stable after drafting begins |
| Claim | Yes | One fact only |
| Kind | Yes | `fact`, `measurement`, `quote`, `product`, `interpretation` |
| Source | Yes | One or more source IDs |
| Exact support | Yes | Short quote, table cell or precise section locator |
| Checked | Yes | Verification date |
| Expires | Yes | Review date or `stable` |
| Status | Yes | One allowed workflow status |
| Intended use | Yes | Planned article section |
| Limitation | When relevant | Method, scope or causal limit |

## Real-material inventory

Real material is an observed artifact, not another person's generalized advice.

| Field | Required | Rule |
|---|---|---|
| Artifact ID | Yes | `A-001`, stable within the project |
| Artifact | Yes | Output, page, prompt set, interview, log, screenshot or product data |
| Source | Yes | Source ID, local path or approved internal owner |
| What it shows | Yes | Narrow observation the artifact supports |
| Publication permission | Yes | `approved`, `internal only`, `anonymize` or `pending` |
| Intended use | Yes | Planned section or decision |

## Non-obvious findings

A finding is a researched conclusion that changes priority, diagnosis or action. It is not a topic label or source summary.

| Field | Required | Rule |
|---|---|---|
| Finding ID | Yes | `F-001`, stable after outline review |
| Finding | Yes | One defensible conclusion |
| Support | Yes | Claim IDs and/or artifact IDs |
| Action consequence | Yes | What the reader should now do differently |

Before outline review, document at least three supported findings. Findings may be edited or rejected by the human reviewer.

## Tool provenance

- NotebookLM output is a retrieval log, never an evidence source.
- Ahrefs metrics belong in `keywords/<slug>/keywords-ahrefs.json`, `keywords/<slug>/keywords-ahrefs.csv` and `keywords/<slug>/keyword-brief.md`, not in the claim ledger unless cited in article prose.
- Search snippets and AI answers are discovery inputs. Verify claims against the original source.

## Default freshness windows

| Claim type | Re-check after |
|---|---|
| Price, plan, feature availability | 7 days |
| Product UI or model behavior | 14 days |
| Market size, usage or funding | 30 days |
| Findrix Radar measurement | Before publication |
| Published methodology | On version change |
| Historical event | Stable unless corrected |

Shorten the window when the source itself signals active rollout or experimentation.

## Interpretation rule

An interpretation may combine approved facts, but it must:

- be labelled `interpretation`;
- name the supporting claim IDs;
- avoid introducing a new number;
- use calibrated language such as `suggests`, `is consistent with` or `for this sample`;
- never replace a missing primary source.

## Conflict rule

Record conflicts before choosing a value. Prefer the newest source only when scope and definitions match. Otherwise keep both, explain the difference and narrow the article claim.
