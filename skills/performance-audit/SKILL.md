---
name: performance-audit
version: 1.0.0
description: |
  Full-stack performance audit AND fix pass for a slow website or app.
  Frontend: image compression, lazy loading, code splitting, minification,
  deferred scripts, loading skeletons, re-render reduction, debounced inputs,
  list pagination/virtualisation, unused dependency removal. Delivery: CDN,
  payload compression, cache headers. Server: API response caching, server-side
  caching (ISR/revalidate), caching expensive computations, load balancing.
  Database: indexes, N+1 queries, connection pooling. Measures with Lighthouse
  before AND after — never claims a fix without numbers.
  Triggers: "site is slow", "performance audit", "speed up the site",
  "optimise performance", "fix performance", "page load slow"
triggers:
  - performance audit
  - site is slow
  - website is slow
  - speed up the site
  - optimise performance
  - optimize performance
  - fix performance
  - page load slow
  - improve performance
allowed-tools:
  - Bash
  - Read
  - Write
  - Edit
  - Grep
  - Glob
  - Agent
  - AskUserQuestion
---

> **Placeholders:** `YOUR_PROVIDER` stands for a product name that was
> removed. Fill it in before running any command below. A search or a check
> left unfilled will run, find nothing, and look like a pass.

# /performance-audit — Full-Stack Performance Audit & Fix

Slow site → measured baseline → fixes by layer → measured proof of improvement.

**Iron rule: measure first, fix second, measure again.** Never apply a fix
without a baseline — otherwise there is no proof anything improved. Never say
"should be faster" — show the before/after numbers.

---

## Phase 0 — Baseline (before touching anything)

```bash
TODAY=$(date +"%Y-%m-%d")
mkdir -p .claude/performance

# Lighthouse baseline — mobile, since that's the score that matters
npx lighthouse [URL] --preset=perf --output=json \
  --output-path=.claude/performance/baseline-$TODAY.json --chrome-flags="--headless"
```

Record: Performance score, LCP, CLS, INP/TBT, total JS bytes, total image bytes.
If no live URL yet: `npm run build` and note bundle sizes from the build output.

---

## Phase 1 — Frontend

### F-1: Compress images
```bash
find public/ app/ -type f \(-name "*.png" -o -name "*.jpg" -o -name "*.jpeg" \) \
  -size +150k -exec du -h {} \; | sort -rh | head -20
```
- [ ] Hero images < 200KB, card/thumb images < 100KB
- [ ] Convert to WebP/AVIF (`npx sharp-cli` or squoosh); keep originals out of the repo
- [ ] Next.js: use `next/image` everywhere — never raw `<img>` for content images
- [ ] Explicit `width`/`height` (or `fill`) so images never cause CLS

### F-2: Lazy loading
- [ ] Below-fold images lazy-load (`next/image` default; raw HTML: `loading="lazy"`)
- [ ] Above-fold hero image is NOT lazy (use `priority`) — lazy heroes tank LCP
- [ ] Iframes/embeds (maps, videos) lazy-load or load on interaction

### F-3: Code splitting
```bash
grep -rn "^import.*three\|^import.*chart\|^import.*editor\|^import.*player" \
  app/ components/ --include="*.tsx" | head -10
```
- [ ] Heavy components (3D, charts, editors, video players, modals) use
      `next/dynamic` with a loading fallback
- [ ] Route-level splitting confirmed (Next.js automatic — verify no barrel
      file re-exports pull everything into the shared chunk)
- [ ] Check `npm run build` output: no single chunk unexpectedly > 200KB gzipped

### F-4: Minify JS & CSS
- [ ] Production build minifies automatically (Next/Vite) — verify no `next.config`
      flag disables it and no unminified vendor file is hand-included via `<script>`
- [ ] Tailwind: unused styles purged (default in v3+; verify `content` globs are right)

### F-5: Defer non-critical scripts
```bash
grep -rn "<script\|next/script" app/ --include="*.tsx" | head -10
```
- [ ] Analytics, chat widgets, pixels: `next/script` with `strategy="afterInteractive"`
      or `lazyOnload` — never blocking in `<head>`
- [ ] Fonts: `next/font` (self-hosted, `display: swap`) — no render-blocking font CSS

### F-6: Loading skeletons
- [ ] Every data-dependent section has a skeleton or spinner (`loading.tsx` /
      Suspense fallbacks) — no layout jump, no blank space while fetching
- [ ] Skeleton dimensions match the loaded content (prevents CLS)

### F-7: Reduce unnecessary re-renders
```bash
grep -rn "useEffect\|useState" components/ --include="*.tsx" | wc -l
```
- [ ] Expensive child components wrapped in `React.memo` where props are stable
- [ ] Objects/arrays/functions passed as props are memoised (`useMemo`/`useCallback`)
      — a new `{}` every render defeats memo
- [ ] State lives as low in the tree as possible — typing in one input must not
      re-render the whole page
- [ ] Verify with React DevTools Profiler on the slowest interaction, not by guessing

### F-8: Debounce input handlers
```bash
grep -rn "onChange.*fetch\|onChange.*search\|onInput" components/ app/ --include="*.tsx" | head -10
```
- [ ] Search/filter inputs debounced 250–400ms before firing requests
- [ ] Scroll/resize handlers throttled; prefer IntersectionObserver over scroll math
- [ ] In-flight requests cancelled (AbortController) when a newer one supersedes

### F-9: Paginate large lists
- [ ] No endpoint returns unbounded rows to the client — server-side `limit`/cursor
- [ ] Lists > 50 items: paginate or infinite-scroll; > 500 rendered rows: virtualise
      (`@tanstack/react-virtual`)
- [ ] Tables render a page, not the dataset

### F-10: Remove unused dependencies
```bash
npx knip 2>/dev/null || npx depcheck
```
- [ ] Unused deps uninstalled (each one costs install time; client-imported ones cost bytes)
- [ ] Duplicate-purpose libs consolidated (one date lib, one fetch lib, one icon set)
- [ ] Icon/util libraries imported per-module, not whole-package

---

## Phase 2 — Delivery layer

### D-1: CDN
- [ ] On a managed host: static assets + `next/image` already edge-cached — confirm,
      don't rebuild. Self-hosted: put CloudFront/Cloudflare in front of static + media
- [ ] Large media (video, big galleries) on object storage + CDN, not in the app bundle

### D-2: Compress API payloads
```bash
curl -s -H "Accept-Encoding: gzip, br" -o /dev/null -w "%{size_download} bytes\n" [API_URL]
```
- [ ] Responses gzip/brotli-compressed (the hosting platform: automatic; self-hosted Node/.NET:
      enable compression middleware)
- [ ] Responses return only fields the client uses — no `SELECT *` dumps over the wire
- [ ] Anything > 100KB JSON: paginate it, trim it, or cache it

### D-3: Cache headers
- [ ] Immutable hashed assets: `Cache-Control: public, max-age=31536000, immutable`
- [ ] API GET responses that can be stale: `s-maxage` + `stale-while-revalidate`

---

## Phase 3 — Server & API

### S-1: Cache API responses
- [ ] Read-heavy GET endpoints cached: Next.js `revalidate` / `unstable_cache`,
      or Redis (Upstash) for dynamic APIs
- [ ] Cache keys include everything that varies the result (user, locale, params)
- [ ] Mutations invalidate the caches they affect (`revalidatePath`/`revalidateTag`)

### S-2: Server-side caching (rendering)
- [ ] Static pages are static — no `force-dynamic` on pages that don't need it
- [ ] Semi-static pages use ISR (`export const revalidate = N`)
- [ ] Personalised shells: static page + client fetch for the personal bits

### S-3: Cache expensive computed results
- [ ] Aggregations, reports, dashboards: computed once, cached with a TTL —
      not recomputed per request
- [ ] Pure hot-path functions memoised; repeated identical work eliminated

### S-4: Load balancer
- [ ] a managed host: scaling and balancing are platform-managed — nothing to add;
      say so in the report rather than inventing work
- [ ] Self-hosted (VPS/.NET API): run ≥2 instances behind nginx/Caddy or the cloud LB,
      with health-check endpoint; sessions must be stateless (JWT/Redis) first

---

## Phase 4 — Database

### DB-1: Index the database
```sql
-- Postgres/YOUR_PROVIDER: find slow queries first, index what they filter/join on
SELECT query, mean_exec_time, calls FROM pg_stat_statements
ORDER BY mean_exec_time DESC LIMIT 10;
```
- [ ] Every column used in WHERE / JOIN / ORDER BY on a hot query has an index
- [ ] Foreign key columns indexed (Postgres does NOT auto-index FKs)
- [ ] Verify with `EXPLAIN ANALYZE` — seq scan on a big table = missing index
- [ ] Don't blanket-index everything: each index slows writes; index what queries use

### DB-2: Fix N+1 queries
```bash
grep -rn "await.*\.(from\|findUnique\|findFirst\|query)" --include="*.ts" app/ lib/ | grep -B2 -A2 "for\s*(\|\.map(" | head -20
```
- [ ] No query inside a loop/`.map` — batch with `IN`, a join, or a nested select
      (the database platform: `select("*, author(*)")` — one query, not one per row)
- [ ] Confirm by counting queries per page-load in dev logs: one list = O(1) queries, not O(n)

### DB-3: Connection pooling
- [ ] Serverless + Postgres: connect through the pooler port (the database platform Supavisor /
      pgbouncer, port 6543) — NOT the direct connection per invocation
- [ ] Prisma on serverless: pooled `DATABASE_URL` + `directUrl` for migrations
- [ ] .NET API: connection pooling on in the connection string (default — verify not disabled)
- [ ] Symptom check: "too many connections" / "connection refused" errors under load = this

---

## Phase 5 — Verify (the "make no mistakes" gate)

After fixes, prove nothing broke and something improved:

```bash
npm run build          # zero errors
npx tsc --noEmit       # zero type errors
npx lighthouse [URL] --preset=perf --output=json \
  --output-path=.claude/performance/after-$TODAY.json --chrome-flags="--headless"
```

- [ ] Build + typecheck pass after every fix batch
- [ ] Core user flows click-tested (or /qa run) — a fast broken site is worse than a slow working one
- [ ] Lighthouse re-run — every metric compared against baseline

---

## Phase 6 — Report

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
⚡ PERFORMANCE AUDIT — [PROJECT]
Date: [TODAY]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
              BEFORE      AFTER
Score:        [N]         [N]
LCP:          [Xs]        [Xs]
CLS:          [X]         [X]
INP/TBT:      [Xms]       [Xms]
JS shipped:   [XKB]       [XKB]
Images:       [XMB]       [XMB]

FIXED ([N]):
  P-1: [Fix] — [files] — [measured effect]

DELIBERATELY SKIPPED ([N]):
  [Item] — [reason, e.g. "load balancer: YOUR_PROVIDER-managed, nothing to add"]

REMAINING ([N] — need access/decisions):
  [Item] — [what's needed]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Save to: `.claude/performance/report-[DATE].md`

---

## Quality Gates

- [ ] Baseline captured BEFORE any fix
- [ ] Every layer audited (frontend, delivery, server, database) or skipped with reason
- [ ] Every fix has a measured effect or an honest "no measurable change"
- [ ] Build, typecheck, and core flows verified after fixes
- [ ] After-Lighthouse run and compared — target 90+ per Universal Development Standards
- [ ] Report saved with before/after numbers


---

## Stack note

Where this copy says "the payment provider", "the database platform", "the auth
provider" and so on, a product name was removed, and it means whichever one the
project in front of you already uses. Where it names a tool outright, that name
is part of the method and was left alone.

Work that out before you act on this skill: read the dependency manifest, the
environment example file and the existing configuration. If it is still ambiguous,
ask. Then apply the method to that provider, on its own terms.

Commands and code in this file may contain `YOUR_PROVIDER` where a real name was
removed. Fill those in before running anything. A search or check left unfilled will
run, find nothing, and look like a pass.
