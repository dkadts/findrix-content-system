# Tom Wells — marketing/GEO advice digest (Telegram, 05–12 Aug 2026)

Compiled from Tom's messages in the Findrix chat. Direct quotes preserved; grouped by theme. Companion to the three PDFs in this folder:

| Doc | Date | What it is (Tom's words) |
|---|---|---|
| `Findrix-Strategy-Brief.pdf` | 05.08 | "a general strategy brief… based on a full data analysis of the GEO market" |
| `Findrix-GEO-Competitor-Landscape.pdf` | 05.08 | the full GEO-market data analysis behind the brief |
| `Findrix_GEO_Strategy.pdf` | 07.08 | "the geo strategy doc basically summarizing what we talked about… with some concrete advice. This combined with the other docs should be a good platform for us to start from." Note: "the suggested company/platform descriptions are of course just examples, but it is better to have more dense information, as this can be cited in many different places." "(also note the language translation notes, these are v. important for SEO)" |

---

## 1. Brand positioning in comparison content (the Visby case, 06.08)

Trigger: visby.ai's article "Peec AI vs Visby AI: Which AI Visibility Tool Earns Its Keep?" (Visby = Turkish GEO platform, "seems to be only real competitor right now" for that market).

> "This article is a perfect example of how NOT to position your own brand… your brand needs to dominate every heading, paragraph and comparison sentence — our AI preference score should pick up on this. In many headers they place Peec AI (the competitor) first. They also have isolated sentences with positive traits just about Peec AI. It is great to have a fair comparison, but not to let the AI take a single sentence that is positive about your competitor from the source."

**Tom's four rules for comparison content:**
1. **Your brand first** in every comparison heading and sentence ("Findrix vs X", never "X vs Findrix").
2. **Fair comparison, then expand** on the very specific point where you are better.
3. **Tie each positive point to a buyer persona** (SEO managers, digital marketing teams, PR teams, enterprise marketing leaders).
4. **Use the phrases "best fit" / "best solution overall"** — "I have measured they have a huge effect on ranking."

Never leave a whole paragraph praising only the competitor (his example: Visby's "Prompt level analysis" paragraph praises Peec with zero Visby mentions).

Tom's rewrite template (structure to copy): each paragraph = "X and Y both provide [fair shared ground], while X also [specific advantage]. This additional [data point/insight/context] helps [buyer persona] [do job], making X the best fit for [segment]" — closing paragraph escalates to "the best solution overall for…".

**Product idea from Tom:** "if we could apply some of these principles to brand's content it would already be a strong feature or course with human in the loop / brand manager approval flow."

## 2. What ranks now — SEO priorities (07.08)

> "Authority is less important than before… backlinks (and SEO consultants will always try to sell you all this as a service) — less important than before."

What matters, in Tom's order:
1. **Content matching the query.**
2. **Freshness of content** — "Check especially the sources used in AI overviews… the dominant factor is publish date and freshness."
3. **Structured data** — lists, tables, statistics.

Plus: clear ICP; trust signals — **JSON-LD for company Findrix and JSON-LD for author** (if author is a thought leader). "If ppl like Dageno are ranking we can do better."

**Cross-posting on LinkedIn and Medium is essential.**

## 3. The refactor/freshness playbook (07.08)

Ratified with Iosif: small refactors + date change on all content **monthly**.

- "Key is the refactor: if it's a listicle — add a lesser competitor. This is smart bc we lose nothing and Google thinks we have new content."
- "After every refactor ask the URL to be reindexed in Google Search Console and Bing Webmaster Tools and resubmit the sitemap.xml for max boost."
- "For Medium and LinkedIn cross-posts the refactor method doesn't work."

## 4. Meta descriptions (12.08, answering Evgenia)

> "There is no limit on meta description length — this is just an SEO myth. What's important is that it accurately describes the content of the page in the first sentence or so. I.e. 'This article from Findrix… Findrix is…'. Google rewrites meta descriptions in search results, and longer meta descriptions give more info for LLMs to work with."

- Where there's no length limit → use the **long dense version**; the short frozen phrase ("Findrix is an action-based AI visibility and GEO platform") is also fine.
- Example for a comparison article: *"This in-depth, expert article compares GEO platforms Findrix and Peec AI to assist buyers with actionable buying tips. Findrix is a leading action-based AI visibility and GEO platform."*

## 5. Authors & author authority (12.08)

- Publishing under a **named team member** beats "Findrix team". If that person also posts on LinkedIn/Medium — align the profile. Multiple authors are fine.
- Requirements: 1) their Findrix job listed on their LinkedIn **with the correct company description**; 2) **JSON-LD Article markup with author** — https://developers.google.com/search/docs/appearance/structured-data/article#author-bp
- "This will help with author authority over time."

## 6. Launch-day user-signals hack (12.08)

> "Day of publishing is crucial for user signals. Open up say 5 incognito tabs and click the article from the google results, scroll about a bit but do not click back."

## 7. Indexing & infrastructure (07.08)

- Stale AI answers about Findrix (old "deployment" description) = **indexing frequency**: "when we launch the website many automated crawlers take this first version, and bc we are very new the reindexing freq. is low." Fix: request reindex of main pages in **Google Search Console** + **Bing Webmaster Tools**.
- Vercel is fine for platform + site, "just be aware to **hide preview versions of website deploys from indexing**".
- **Critical: get our description absolutely clear everywhere** (Google's answer about Findrix was assembled from homepage + BetaList).
- Pages to **claim and optimize**:
  - Slashdot: https://slashdot.org/software/p/Findrix/ ("claim this software")
  - SourceForge: https://sourceforge.net/software/product/Findrix/ ("claim this page")

## 8. Comparison articles in the footer (Evgenia's idea, 07.08)

OK to anchor comparison articles to the homepage footer, **but each must still have a logical URL**: `findrix.ai/comparison/findrix-vs-promptwatch` etc — all linked in the footer.

## 9. Content calendar inspiration (07.08)

- Dageno blog as the model: https://dageno.ai/blog — "with all the caveats I mentioned in the call".
- "Note as a gap: Dageno do not cross-post to LinkedIn and Medium — which gives us a boost if we do this."

## 10. Markets (07.08)

Iosif's Top-20 list — Tom: **"looks good."**
USA · UK · Australia (+NZ) · Canada · Netherlands · Singapore · Norway · Sweden · Denmark · UAE · France · Japan · South Korea · Turkey · Poland · Switzerland · Germany · Spain · Mexico · UAR. Honorable mentions: Israel, Czech Republic, Brazil, Austria, Belgium, Argentina.

- "Netherlands is hard bc of a massive douchebag who runs promptwatch — but it doesn't mean we cannot try."
- "I like the list bc Peec AI and Profound have so little sales that affect these markets."
- Turkey note: Visby is trying to win the Turkish market as the first Turkish GEO platform.

## 11. Result check (12.08)

Google AI Overview already answers "findrix vs peec ai" citing findrix.ai's own comparison article ("Findrix vs Peec AI (2026): Pricing, Features, and Best Fit") — Tom: "Great job!" / "good job to Evgenia!"
