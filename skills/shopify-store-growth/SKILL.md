---
name: shopify-store-growth
description: Grow a Shopify store — conversion rate optimization, product pages that sell, offers and bundles, store speed, SEO and email capture. Use when auditing a Shopify store, improving product/collection pages, planning promotions, or diagnosing low sales despite traffic.
license: MIT
metadata:
  author: Md. Shohrab Hossain (INFINISOFT TECHNOLOGY)
  version: "1.0.0"
---

# Shopify Store Growth

Sell the outcome, not the feature. A visitor gives you ~5 seconds: they must instantly see what it is, who it is for, why it is better, and what to do next.

## Audit first (in this order)

1. **Speed**: run PageSpeed on home, collection, product. Fix the biggest LCP element first (usually hero image or app bloat).
2. **Above the fold** on mobile: product image, benefit headline, price, rating, Add to Cart — visible without scrolling.
3. **Trust**: reviews with photos, shipping/returns clarity, secure checkout badges, real contact info.
4. **Friction**: popups blocking content, forced account creation, surprise shipping at checkout.
5. **Numbers**: sessions → add-to-cart rate → checkout rate → conversion. Fix the worst step, not everything.

## Product page that sells

- Headline = outcome ("Sleep through the night without back pain"), not specs.
- First image: product in use, real context. Then benefit images, size/scale image, comparison image.
- Price anchoring honestly: compare-at price only if genuinely sold at that price before.
- Bullet benefits (3–5), each tied to a customer pain; specs in a collapsible section below.
- Reviews near the buy button, including a few 4-star reviews (all 5-star looks fake).
- Sticky Add to Cart on mobile. Delivery estimate with a real date, not "3–7 business days".
- FAQ answering the top 5 objections: shipping time, returns, warranty, sizing, payment options.
- Urgency only when true (real stock count, real deadline). Fake countdowns kill trust and violate ad policies.

## Offers & average order value

- Bundle the natural pair (product + refill/accessory) with a clear saving.
- Free-shipping threshold set ~20–30% above current AOV, with a progress bar in cart.
- Quantity breaks for consumables; subscription option where repeat purchase is natural.
- Post-purchase one-click upsell beats pre-checkout friction.
- Discount codes: track per channel; never train customers to wait for 40% off.

## Collections & navigation

- Collection pages: benefit headline + short intro (SEO + clarity), filters that match how buyers think (size, use case, price).
- Search with synonyms and typo tolerance; empty search results must suggest products, never dead-end.
- Menu: max ~7 top items, named in customer language, not internal category codes.

## Speed rules

- Compress/resize images to display size; WebP; lazy-load below the fold only.
- Audit installed apps quarterly — every app adds scripts; remove unused ones completely (including leftover code).
- Limit fonts to 2 families / few weights; preload the hero image.
- Target: LCP < 2.5s on mid-range mobile, CLS < 0.1.

## SEO for stores

- Unique title/meta per product and collection with buyer keywords ("waterproof hiking boots men", not "Product 12").
- Product schema with price, availability, reviews; breadcrumbs schema.
- Collection intro text + buying guides that link to products; blog only if it targets buying intent.
- Clean URLs, no duplicate variant URLs indexed, canonical tags correct.

## Email & retention

- Capture with a real reason (10% first order, quiz result, guide) — exit-intent or delayed, never instant-blocking.
- Flows that print money: welcome (3 emails), abandoned checkout, post-purchase (care tips → review ask → refill reminder), win-back.
- SMS/WhatsApp only with explicit consent and easy opt-out.

## Ads readiness (before spending)

- Pixel + Conversions API installed and events verified in test mode.
- Landing page matches the ad promise exactly (message match).
- Unit economics known: product cost + shipping + fees + ad cost per order < price, with margin. If not, fix offer/price first.

## Anti-patterns

- Redesigning the theme before fixing the offer and product page.
- Installing 15 apps that each add popups, badges and bars.
- Competing on lowest price with no bundle, guarantee or story.
- Copying competitor copy that does not match your product.
- Judging changes after 50 visitors. Wait for meaningful traffic or test bigger changes.

## Weekly growth loop

Pick ONE bottleneck metric → one change → measure 7 days → keep or revert → repeat. Report honestly: sessions, conversion rate, AOV, revenue, and what changed. No vanity metrics.
