---
name: seo-that-ranks
description: SEO that actually ranks — technical SEO, search intent, content structure, schema markup, Core Web Vitals and internal linking for SaaS, e-commerce and local business sites. Use when auditing a site, planning content, fixing indexing/ranking problems, or preparing a site for launch.
license: MIT
metadata:
  author: Md. Shohrab Hossain (INFINISOFT TECHNOLOGY)
  version: "1.0.0"
---

# SEO That Ranks

Rankings come from: the right page for the intent, technically flawless, genuinely the best answer. In that order. No tricks, no guarantees — honest timelines (weeks to months).

## First: intent mapping

- Every target keyword gets ONE page whose job matches the intent: informational (guide), commercial (comparison/pricing), transactional (product/service), navigational (brand).
- Two pages chasing the same keyword cannibalize each other. Merge or differentiate.
- Check the current top 10: if they are all listicles, a product page will not rank. Match the format, then beat the quality.
- Prioritize by business value × winnability, not search volume alone. A 200/mo keyword that buys beats 20,000/mo that browses.

## Technical foundation (fix before content)

- [ ] One canonical version: www→apex (or reverse) 301, HTTPS everywhere, no duplicate hosts serving 200
- [ ] Canonical tag on every indexable page, self-referencing unless deliberately consolidated
- [ ] XML sitemap with only canonical, indexable, 200-status URLs; submitted in Search Console
- [ ] robots.txt allows crawling of CSS/JS/images; blocks only true junk (admin, cart, internal search)
- [ ] No orphan pages: every important page reachable by internal links within ~3 clicks
- [ ] Redirect chains flattened; deleted pages 410 or 301 to the closest relevant page
- [ ] Mobile rendering = desktop content (mobile-first indexing is real)

## On-page structure

- Title tag: primary keyword early + benefit/differentiator, ~50–60 chars, unique per page. Written for clicks, not just keywords.
- One H1 matching intent; H2/H3 as a scannable outline a human would skim.
- Answer the query in the first 100 words, then go deep. Burying the answer loses to featured snippets.
- Meta description = ad copy: benefit + proof + soft CTA, ~150 chars.
- URL short, readable, keyword-bearing, no dates/IDs unless needed.
- Images: descriptive filenames, alt text for humans, compressed, sized, lazy below fold.

## Content that earns rankings

- Cover the sub-questions searchers actually ask (People Also Ask, related searches, forum threads).
- Add what competitors lack: original data, screenshots, step-by-step with real numbers, templates, calculators.
- E-E-A-T signals: named author with credentials, updated dates (only when truly updated), sources cited, about/contact pages real.
- Update winners: refreshing a page ranking 4–15 usually beats writing a new one.
- Internal links with descriptive anchors from relevant pages to money pages; link new content from old authority pages.

## Schema (structured data)

- Organization + WebSite on home; Article on posts; Product + Offer + AggregateRating on products; FAQ where Q&A is visible on page; BreadcrumbList everywhere; LocalBusiness for local.
- Schema must match visible content exactly — fake review schema risks manual action.
- Validate with Rich Results Test before shipping.

## Core Web Vitals

- LCP < 2.5s: optimize hero image/font, preload, server response (TTFB < 600ms).
- INP < 200ms: break long JS tasks, defer non-critical scripts, audit tag manager.
- CLS < 0.1: reserve space for images/ads/embeds, no late-injected banners pushing content.
- Measure field data (Search Console / CrUX), not only lab scores.

## Local SEO (when relevant)

- Google Business Profile complete: categories, services, photos, hours; posts weekly.
- NAP (name/address/phone) identical everywhere; reviews asked systematically, replied to always.
- Location pages with genuinely unique content per area — not find-replace city names.

## Measurement

- Search Console: queries, impressions, CTR, position — review weekly, act on CTR losers (rewrite titles) and position 4–15 pages (improve content/links).
- GA4: organic sessions → conversions, not just traffic.
- Report honestly: what moved, what did not, what is next. Never promise "#1 in 30 days".

## Anti-patterns

- Keyword stuffing, hidden text, doorway pages, bought links — short-term gain, long-term penalty.
- Publishing 100 AI articles with no expertise, data or editing.
- Chasing algorithm news instead of fixing intent + technicals + content quality.
- Forgetting canonical/redirect basics while debating meta keywords (dead since 2009).
