---
name: premium-ui-design
description: Design super-premium, unique UI/UX that never looks AI-generated — layout, typography, color, spacing, motion and design psychology for web apps, landing pages and dashboards. Use when designing or redesigning any interface, reviewing UI quality, or when a design looks plain, generic or templated.
license: MIT
metadata:
  author: Md. Shohrab Hossain (INFINISOFT TECHNOLOGY)
  version: "1.0.0"
---

# Premium UI Design

The bar: a human designer at a top studio made this for this exact product. If it could belong to any product, it is not done.

## The AI-look blacklist (never ship these)

- Purple/blue gradient hero + glassmorphism cards + glow shadows
- Generic KPI stat cards with icons in colored circles
- Emoji as UI icons; stock illustration people with giant limbs
- Identical rounded-2xl cards in a 3-column grid for everything
- "Supercharge your workflow" copy, lorem ipsum, fake logos/testimonials
- Centered everything, same spacing everywhere, no visual hierarchy
- Default Tailwind gray/blue palette with no brand decision

## Start from the product, not the template

1. One sentence: what does the user feel when this works? (calm, powerful, fast, safe)
2. Pick a visual territory: editorial, industrial, warm-paper, dark-precision, playful-bold… Commit to one.
3. Reference 3 real human-designed sites/apps in that territory; steal principles (type scale, spacing rhythm), not pixels.
4. Define tokens before components: color (bg, surface, ink, muted, accent, line), type scale, radius scale, spacing scale, shadow style. Every later decision uses tokens.

## Typography does 70% of the work

- One display font with character + one clean text font. Pair deliberately; load few weights.
- Big, confident headlines with tight leading and slight negative tracking; body 16–18px, line-height 1.6.
- Hierarchy by size AND weight AND color — not size alone. Muted text is a tool, not an afterthought.
- Numbers in tables/dashboards: tabular figures, right-aligned.

## Layout & spacing

- A grid with intentional breaks: one element allowed to be oversized or offset per screen.
- Whitespace is the luxury signal. Double the padding you first chose, then check.
- Align to a baseline; ragged edges read as cheap instantly.
- Content max-width for reading (~65ch); dashboards use full width with clear zones.
- Mobile is not a shrunk desktop: re-order by importance, thumb-reach primary actions.

## Color with discipline

- 90% neutral, 10% accent. Accent means "act here" — if everything is accent, nothing is.
- Dark themes: layered surfaces (bg < surface < raised), borders slightly lighter than bg, text never pure white on pure black.
- Check contrast: body text ≥ 4.5:1, large text ≥ 3:1. Beautiful and unreadable is a fail.
- Semantic colors (success/warn/error) muted to match the palette, not default bootstrap red/green.

## Components that feel crafted

- Buttons: clear primary/secondary/ghost hierarchy, hover + active + focus-visible states, loading state that keeps width.
- Inputs: label always visible, helper/error text space reserved (no layout jump), focus ring in accent.
- Cards: border OR shadow, rarely both heavy; hover lift subtle (2px), not floating away.
- Tables: sticky header, row hover, density toggle for power users, empty state with a next action.
- Empty/loading/error states designed, not default spinners and blank boxes. Skeletons match final layout.

## Motion

- Motion explains: where did this come from, where did it go. 150–300ms, ease-out for entrances.
- One signature motion per product (page transition, number count-up, drag physics) — not animation on everything.
- Respect `prefers-reduced-motion`. Never animate layout properties that cause jank; transform/opacity only.

## Imagery & branding

- Real product screenshots in real frames beat illustrations. Show the actual UI.
- Logo/icon: simple, recognizable at 16px, consistent across favicon, app icon, social.
- Every product ships branded: logo in UI, About/credit, version — professional by default.

## Review ritual (before calling it done)

1. Screenshot at 1440px, 768px, 390px. Squint test: is the hierarchy obvious blurred?
2. Zoom into text-in-shapes (pills, badges, buttons): is text optically centered?
3. Check the 5-second test: can a stranger say what this is and what to click?
4. Remove one element per screen. If nothing breaks, it was decoration.
5. Compare against the reference territory — does it look like it belongs in that league?

## Anti-patterns

- Designing in the browser with default components and calling it a design system.
- Adding gradients/glows to hide weak hierarchy.
- Copying a famous product's UI pixel-for-pixel (inspiration yes, clone no).
- Approving your own design without screenshots at real sizes.
