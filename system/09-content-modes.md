# Content modes and routing

The Findrix content system shares one evidence and research foundation, then routes into a format-specific editorial and writing process.

## Supported modes

### Long-form article

Use `findrix-article-pipeline` when the deliverable is an article, buyer guide, case analysis or substantial methodology page. It retains both human gates, keyword research, long-form reader journey and exactly three article banners.

### Yosif LinkedIn post

Use `findrix-content-pipeline` in `yosif-linkedin-post` mode for a founder post or a planned sequence of posts. It keeps evidence discipline and human review, but does not force article-sized research, keyword work or article structure onto a short post.

## Shared foundation

Every mode must establish:

1. The reader and the decision or tension.
2. A real observation, artifact or question.
3. The evidence boundary: fact, internal observation, founder opinion or illustration.
4. One editorial thesis.
5. The role of Findrix, including the option to omit it.
6. A human approval point before finished prose.
7. A final fact, voice and format review.

## Proportional research

Research depth follows claim risk, not word count.

- A sourced data claim needs the original source.
- A product claim needs current canonical product evidence.
- A founder opinion needs a clear reasoning chain, not a citation costume.
- A real company story needs an approved artifact and permission boundary.
- A low-risk explanation can use fewer sources, but cannot invent examples.

## Output locations

- Article topics: `SMM/articles/topics/`
- Article drafts/finals: existing article directories
- LinkedIn post cards: `SMM/articles/linkedin/yosif/topics/`
- LinkedIn drafts: `SMM/articles/linkedin/yosif/drafts/`
- Approved LinkedIn copy: `SMM/articles/linkedin/yosif/final/`
- LinkedIn creative briefs and exports: `SMM/articles/linkedin/yosif/banners/<slug>/`

