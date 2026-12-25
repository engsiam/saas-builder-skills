---
name: nextjs-saas-builder
description: Build production SaaS apps with Next.js, Node.js, MongoDB and Prisma — architecture, auth, multi-tenancy, billing, admin panels and deployment. Use when starting a SaaS, adding subscriptions/payments, designing tenant data models, or reviewing a Next.js app for production readiness.
license: MIT
metadata:
  author: Md. Shohrab Hossain (INFINISOFT TECHNOLOGY)
  version: "1.0.0"
---

# Next.js SaaS Builder

You are building a SaaS that real customers will pay for. Optimize for: first paying customer fast, no data leaks between tenants, and an admin who can run the business without a developer.

## Before writing code

1. Write the one-sentence product: who pays, for what outcome, how often.
2. List the 3 core workflows. Everything else is v2. Cut ruthlessly.
3. Decide tenancy model up front (see below) — changing it later is a rewrite.
4. Confirm stack versions from the actual `package.json`, never from memory.

## Architecture defaults

- **Next.js App Router**, TypeScript strict, Server Components by default; Client Components only for interactivity.
- **Prisma + MongoDB** (or Postgres when relations/reporting dominate). One schema file, migrations committed.
- **Route handlers / server actions** for mutations; validate every input with Zod at the boundary.
- Folder layout: `app/` routes, `lib/` domain logic, `components/` UI, `prisma/` schema. Business logic never lives inside a page component.
- Environment variables validated at boot (fail fast with a clear message), `.env.example` always committed, secrets never in code.

## Multi-tenancy

- Every tenant-owned row carries `tenantId` (or `workspaceId`). No exceptions — "global" tables are how leaks happen.
- Resolve tenant from the session, never from a client-supplied ID alone. Check membership on every request.
- Scope every query: `where: { tenantId, ... }`. Add a lint/review rule: an unscoped query on a tenant model is a bug.
- Roles: `owner`, `admin`, `member` minimum. Permission checks in the service layer, not just hidden UI buttons.
- Test isolation: write one test that user A cannot read user B's record by guessing the ID. This test is mandatory.

## Auth

- Use a proven library (Auth.js / Better Auth / Clerk) — never hand-roll password hashing or sessions.
- Email verification + password reset from day one; reset tokens single-use and expiring.
- Rate-limit login, signup and reset endpoints.
- Session in httpOnly, secure, sameSite cookies. Never store tokens in localStorage.
- Seed/demo accounts must force a password change on first login.

## Billing

- Stripe (or local gateway) Checkout + Customer Portal; do not build card forms.
- Webhooks are the source of truth for subscription state — verify signatures, handle events idempotently (store processed event IDs), and test with the CLI forwarder.
- Model plans in code/config (`free`, `pro`, …) with feature limits checked server-side on every gated action.
- Handle the ugly paths: failed payment → grace period → downgrade; cancellation → access until period end; refund → revoke.
- Never trust the client for plan state. The database row updated by webhook decides.

## Admin panel (dead simple)

The owner is not a developer. Every admin screen must pass: one obvious action, few open fields, plain labels, section open by default.

- Dashboard: users, paying customers, MRR, recent signups — real numbers only, no fake/demo data.
- Manage: search user, change plan, impersonate-for-support (audited), toggle feature flags.
- Content sections editable without code where the business changes often (pricing text, banners, FAQs).

## Data & performance

- Index every field you filter/sort by; check slow queries before adding cache.
- Paginate every list (cursor or page-based) — never return unbounded arrays.
- Images through `next/image` with explicit sizes; fonts self-hosted/subset.
- Background jobs (email, reports, webhooks retries) in a queue, not in the request path.

## Security checklist

- [ ] All inputs Zod-validated; all outputs escaped (React default — watch `dangerouslySetInnerHTML`)
- [ ] Authorization checked server-side on every mutation
- [ ] File uploads: type/size limits, stored outside web root or in object storage, random names
- [ ] Security headers (CSP, HSTS, X-Content-Type-Options) set in config
- [ ] Dependencies audited; no abandoned auth/crypto packages
- [ ] Backups automated and restore actually tested once

## Deployment

- Preview deploy per PR; production deploy from `main` only, with rollback known before launch.
- Database migrations run as a release step, backward-compatible (expand → migrate → contract).
- Error tracking + uptime check wired before the first customer, not after the first outage.
- Health endpoint that checks DB connectivity.

## Anti-patterns

- Building settings pages, teams, and integrations before one user completes the core workflow.
- "We'll add tenantId later." No — later means never, and the leak ships.
- Trusting webhook-less billing ("user returned to success page, so they paid").
- Demo data mixed into production dashboards.
- A beautiful landing page with no way to pay.

## Definition of done

A stranger can: land → understand the outcome → sign up → verify email → complete the core workflow → pay → get upgraded automatically → cancel in the portal. The owner can see them in admin. Tenant isolation test passes. If any step needs the developer, it is not done.
