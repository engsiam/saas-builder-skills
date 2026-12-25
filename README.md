# SaaS Builder Skills

![SaaS Builder Skills](assets/banner.png)

**Production playbooks for AI coding agents** — the exact checklists, anti-patterns and decision rules used at [INFINISOFT TECHNOLOGY](https://infinisoftech.com) to ship SaaS products, grow Shopify stores, and win clients. Works with **Claude Code**, **Codex**, and any agent that reads the open [Agent Skills](https://agentskills.io) `SKILL.md` format.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Skills](https://img.shields.io/badge/skills-6-blue.svg)](#the-skills)
[![Agent Skills](https://img.shields.io/badge/format-Agent%20Skills-purple.svg)](https://agentskills.io)

## Why

AI agents write code fast, but they don't know your business rules: tenant isolation, honest pricing, no AI-looking UI, sell the outcome not the feature. These skills teach your agent those rules — once installed, they trigger automatically when the task matches.

## The skills

| Skill | What your agent learns |
| --- | --- |
| [`nextjs-saas-builder`](skills/nextjs-saas-builder/SKILL.md) | Next.js/Node/Mongo/Prisma SaaS: multi-tenancy without leaks, auth, Stripe billing via webhooks, dead-simple admin, deployment |
| [`shopify-store-growth`](skills/shopify-store-growth/SKILL.md) | CRO audit order, product pages that sell, offers/bundles, speed, store SEO, email flows |
| [`premium-ui-design`](skills/premium-ui-design/SKILL.md) | Super-premium UI/UX, the AI-look blacklist, typography, spacing, motion, screenshot review ritual |
| [`seo-that-ranks`](skills/seo-that-ranks/SKILL.md) | Intent mapping, technical SEO, schema, Core Web Vitals, content that earns rankings |
| [`client-proposal-writer`](skills/client-proposal-writer/SKILL.md) | Value-selling proposals, outcome-first pricing, cold outreach, objection handling |
| [`launch-checklist`](skills/launch-checklist/SKILL.md) | Landing page, waitlist, Product Hunt / Show HN / Reddit launches, first 100 users |

## Install

### Claude Code (personal, all projects)

```bash
git clone https://github.com/engsiam/saas-builder-skills.git
cd saas-builder-skills && ./install.sh claude
```

### Codex

```bash
./install.sh codex
```

### Windows (PowerShell)

```powershell
git clone https://github.com/engsiam/saas-builder-skills.git
cd saas-builder-skills; .\install.ps1 claude
```

### Manual

Copy any folder from `skills/` into your agent's skills directory:

- Claude Code: `~/.claude/skills/` (personal) or `.claude/skills/` (per project)
- Codex: `~/.agents/skills/` or `.agents/skills/` (per project)

The install scripts never overwrite an existing skill without asking — they back up to `<name>.bak-<timestamp>` first.

## Try it

After installing, just ask your agent naturally — skills trigger on matching tasks:

- "Build a multi-tenant SaaS with Next.js, Prisma and Stripe subscriptions"
- "Audit my Shopify product page, traffic is fine but sales are low"
- "Redesign this dashboard, it looks AI-generated"
- "Write a proposal for a restaurant that loses bookings after hours"
- "Plan our Product Hunt launch for next week"

Or invoke explicitly in Claude Code: `/nextjs-saas-builder`, `/premium-ui-design`, …

## Philosophy

- **Outcome over features** — in products, proposals and UI copy.
- **Honest numbers** — no fake testimonials, no guaranteed rankings, no invented results.
- **Production or it doesn't count** — tenant isolation tests, webhook-verified billing, screenshot-reviewed UI.

## Contributing

Improvements from real production experience are welcome — see [CONTRIBUTING.md](CONTRIBUTING.md). If a skill saved you time, a ⭐ helps other builders find it.

## Author

**Md. Shohrab Hossain** — full-stack engineer, [INFINISOFT TECHNOLOGY](https://infinisoftech.com) · [GitHub](https://github.com/engsiam) · [LinkedIn](https://www.linkedin.com/in/md-shohrab-hossain-dev)

Also from INFINISOFT Open Tools: [BoltArc](https://github.com/engsiam/boltarc) — free, open-source WinRAR alternative in Rust.

## License

[MIT](LICENSE) — use them, fork them, ship with them.
