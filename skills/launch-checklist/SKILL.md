---
name: launch-checklist
version: 1.1.0
description: |
  Pre-launch gate for any public website. Legal pages (privacy policy, terms),
  cookie consent, secrets off the front end, HTTPS, meta titles/descriptions,
  OG/social preview image, favicon, sitemap + robots.txt, alt text, image
  compression, page speed, colour contrast, mobile friendliness, custom 404,
  broken links, form validation, spam/bot protection, analytics, and one clear
  call to action. Runs quick checks itself and delegates deep audits to
  /seo-audit, /security-audit, /performance-audit and /qa. Nothing ships until
  every item passes or is explicitly waived.
  Triggers: "launch checklist", "ready to launch", "pre-launch", "go live
  checklist", "can we ship this site"
triggers:
  - launch checklist
  - ready to launch
  - pre-launch
  - go live checklist
  - can we launch
  - before launch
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

# /launch-checklist — Pre-Launch Gate

Every public launch runs this list. Each item: **PASS / FAIL / WAIVED (reason)**.
FAIL blocks launch. Waivers need the owner's explicit sign-off, recorded in the report.

Deep audits are delegated — this skill is the gate, not a duplicate:
- SEO depth → `/seo-audit` · Security depth → `/security-audit`
- Speed depth → `/performance-audit` · Click-through testing → `/qa`

---

## Section 1 — Legal & Compliance

### L-1: Privacy policy page
- [ ] `/privacy` (or `/privacy-policy`) exists, linked in the footer
- [ ] Names what's actually collected: analytics, forms, cookies, auth, payment
- [ ] Contact email for data requests present
- [ ] If EU/UK visitors are expected: GDPR basics (lawful basis, retention, rights)

### L-2: Terms & conditions page
- [ ] `/terms` exists, linked in the footer
- [ ] Covers: service scope, payment terms (if selling), liability limits, governing law
- [ ] For client projects: terms are the CLIENT's — never copy another business's terms verbatim

### L-3: Cookie consent banner
- [ ] If any non-essential cookies/tracking run (GA, pixels, session replay): consent
      banner shown BEFORE those scripts fire, with a real decline option
- [ ] Decline actually blocks the scripts (test it — most banners fake this)
- [ ] Analytics-free sites or cookieless analytics (your host's analytics, Plausible):
      banner not required — record as WAIVED with that reason, don't add banner theatre

---

## Section 2 — Security Quick Gate (deep: /security-audit)

### S-1: Secrets off the front end
```bash
grep -rn "sk_live\|sk_test\|SERVICE_ROLE\|api_key.*=.*['\"]" \
  --include="*.tsx" --include="*.ts" app/ components/ lib/ --exclude-dir=node_modules | grep -v "NEXT_PUBLIC" | head -10
# And check the shipped bundle:
grep -rn "sk_live\|service_role" .next/static/ 2>/dev/null | head -5
```
- [ ] No secret keys in client code, client bundles, or NEXT_PUBLIC_ vars
- [ ] Only publishable/anon keys are public — and RLS/policies actually protect data behind them

### S-2: Force HTTPS
- [ ] HTTP → HTTPS redirect live (`curl -sI http://domain.com` → 301/308 to https)
- [ ] No mixed content (no `http://` asset/API URLs in the page source)
- [ ] a managed host: automatic — verify the redirect, don't rebuild it

---

## Section 3 — SEO & Sharing Quick Gate (deep: /seo-audit)

### M-1: Meta titles + descriptions — unique per page, 50–60 / 140–160 chars
### M-2: Social preview image — OG image 1200×630 < 300KB, og/twitter tags,
        verified with opengraph.xyz
### M-3: Favicon
- [ ] `favicon.ico` + `apple-touch-icon` + SVG icon present; renders in tab
- [ ] Not the framework default
### M-4: Sitemap + robots.txt
- [ ] `/sitemap.xml` live and correct; `/robots.txt` allows crawling and references sitemap
- [ ] No leftover staging `noindex`

---

## Section 4 — Quality Quick Gate (deep: /performance-audit, /qa)

### Q-1: Alt text on all meaningful images (decorative: `alt=""`)
### Q-2: Images compressed — no source file > 400KB shipping to browsers
### Q-3: Page load speed — Lighthouse 90+ per Universal Standards; if below,
        run /performance-audit before launch
### Q-4: Colour contrast — WCAG AA: 4.5:1 body text, 3:1 UI. Check the brand's
        light-grey-on-white temptations
### Q-5: Mobile friendly — 375px: no horizontal scroll, 44px touch targets,
        16px form inputs (iOS zoom rule from global standards)
### Q-6: Custom 404 page — styled, on-brand, links back home. Also 500. Test a
        garbage URL on the LIVE domain
### Q-7: Broken links — crawl with linkinator; zero 404s internal, fix or remove
        dead external links

## Section 4B: Site Basics (deep: /qa)

### W-1: No horizontal scrolling or overflow on any page at 375px and 390px: every page, not just home
### W-2: Mobile menu works: opens, closes, every link reachable
### W-3: Logo links to the home page
### W-4: Phone numbers are `tel:` links and email addresses are `mailto:` links
### W-5: Footer links all work; no unused or placeholder navigation (`href="#"`, dead items, pages that don't exist)
### W-6: Every button does something: no dead buttons, no console errors on click
### W-7: Copyright line shows the current year (computed, not hardcoded) and the client's legal name
### W-8: Every form shows a success message and specific error messages (the 10 UI states, global CLAUDE.md)
### W-9: No placeholder text anywhere: lorem ipsum, "TBD", "[Client Name]", sample data

---

## Section 5 — Conversion & Forms

### C-1: Form validation
- [ ] Client-side: inline, specific messages ("Enter a valid email" not "Error")
- [ ] Server-side: same rules re-checked (client validation is UX, server is the gate)
- [ ] Success state exists — user knows the form worked; failure keeps their input

### C-2: Spam & bot protection
- [ ] Every public form has at least one of: Cloudflare Turnstile (preferred),
      honeypot field + time-gate, or provider-side filtering
- [ ] Rate limit on the submission endpoint
- [ ] Contact form tested: submission arrives (email/DB/Slack) — a form that
      silently drops leads is worse than no form

### C-3: Analytics
- [ ] Analytics live (your host's analytics / Plausible / GA4 per project) and
      receiving events — verify a real pageview, not just the snippet
- [ ] If GA4/pixels: gated behind cookie consent (see L-3)
- [ ] Conversion events tracked on the primary CTA (not just pageviews)

### C-4: One clear call to action
- [ ] Every page has ONE primary CTA — visually dominant, above the fold on landing pages
- [ ] Competing CTAs demoted to secondary styling
- [ ] CTA copy is action + outcome ("Get your audit" not "Submit")
- [ ] The CTA's destination works and is the shortest path to conversion

---

## Section 5B: Production Readiness Gate (deep: /production-readiness)

Skip for a static site with no backend. Otherwise:

### R-1: Tier A complete: every Tier A item passes or is waived
### R-2: Tier C settings confirmed: firewall, spend cap, rollback path known
### R-3: Recorded triggers satisfied: each B-section ticked in the project CLAUDE.md is met
### R-4: Restore rehearsed: date of the last proven restore is recorded

---

## Section 6 — Report

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🚀 LAUNCH CHECKLIST — [PROJECT]
Date: [TODAY] · Verdict: [🔴 BLOCKED / 🟡 launch with waivers / ✅ CLEAR]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Legal:      L-1 [P/F] · L-2 [P/F] · L-3 [P/F/W]
Security:   S-1 [P/F] · S-2 [P/F]
SEO/Share:  M-1..M-4 [..]
Quality:    Q-1..Q-7 [..]
Basics:     W-1..W-9 [..]
Conversion: C-1..C-4 [..]
Readiness:  R-1..R-4 [..]
Announce:   A-1..A-6 [..] (non-blocking)

FAILS ([N]):  [item — fix — owner]
WAIVED ([N]): [item — reason — approved by the owner on DATE]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Save to: `.claude/launch-checklist-[DATE].md`

---

## Section 7: Launch announcement (non-blocking, deep: /growth-loops)

The technical gate above decides whether the site can go live. This section
only checks that the announcement is ready; the full marketing plan (launch
tier, ORB channels, launch day table, T+30 review) lives in /growth-loops
Module 8. A FAIL here never blocks the launch, it delays the announcement.

### A-1: Launch tier set (major, medium, minor) and the one goal of the announcement named
### A-2: Announcement assets ready: real screens or footage, copy in brand, no invented stats, reviews or logos, no em or en dashes
### A-3: Channels mapped: owned (site, email list, portal or app) first, then rented and borrowed; UTMs on every link
### A-4: Partners, clients or creators named in the announcement have approved it in writing
### A-5: Launch day owner set: someone replies to every comment and message and watches errors and signups
### A-6: T+7 follow-up and T+30 review dates on the calendar

## Quality Gates
- [ ] Every item marked PASS, FAIL, or WAIVED — no blanks
- [ ] No FAIL remaining at launch
- [ ] Waivers have the owner's explicit approval recorded
- [ ] Deep audits run (or scheduled) where quick checks flagged problems

*(Adapted in part from coreyhaines31/marketingskills, MIT.)*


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
