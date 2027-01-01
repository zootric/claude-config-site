---
name: qa
version: 1.0.0
description: |
  Systematically QA test a live or local web application and fix bugs found.
  Different from /code-review (which audits source code) — this tests the RUNNING app.
  Three tiers: Quick (critical only), Standard (+ medium), Exhaustive (+ cosmetic).
  Produces before/after health scores and a ship-readiness verdict.
  Triggers: "qa", "test the site", "test the app", "find bugs", "test and fix",
  "quality check", "does this work", "qa this", "test before launch"
triggers:
  - qa test this
  - test the site
  - test the app
  - find bugs
  - test and fix
  - quality check
  - does this work
  - qa this
  - run qa
  - test before launch
  - qa before deploy
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - Glob
  - Grep
  - AskUserQuestion
  - WebSearch
---

# /qa — Live Application QA Testing

Test the running application. Find bugs. Fix them. Ship confidently.

**Note:** This is NOT code review (`/code-review` audits source code).
This tests the live/local running app — what the user actually experiences.

## When to auto-invoke

Trigger this when:
- "Is this ready to ship?"
- "Does this work?"
- "Test this before I show the client"
- "Check for bugs"
- "Can you QA this page?"

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
PROJECT_DIR=$(pwd)

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🧪 QA SESSION — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📁 Project: $PROJECT_DIR"

# Check if there's a running dev server
echo ""
echo "Build check:"
npm run build 2>&1 | tail -5
```

---

## Phase 0 — QA Brief

Questions to ask:
1. **What's the URL / environment?** Options: `Local (localhost:3000)` | `Staging URL` | `Production URL`
2. **QA tier?** Options: `Quick — critical bugs only (10 min)` | `Standard — critical + medium (25 min)` | `Exhaustive — everything including cosmetic (45 min+)`
3. **What was just changed?** (helps focus testing on affected areas)
4. **Any known issues to verify are fixed?**
5. **Platform focus?** Options: `Desktop only` | `Mobile (375px iOS)` | `Both desktop + mobile`

---

## Phase 1 — Baseline Health Score

Before testing anything, establish a starting score:

```
BASELINE HEALTH SCORE
━━━━━━━━━━━━━━━━━━━━━
Build:         [✅ Pass / ❌ Fail]
TypeScript:    [✅ Clean / ❌ N errors]
Console errors:[✅ None / ❌ N errors]
Pages load:    [N/N checked]

Starting score: [N]/100
```

Scoring model:
- Start at 100
- Critical bug: -20 per bug
- High bug: -10 per bug
- Medium bug: -5 per bug
- Low/cosmetic: -2 per bug

---

## Phase 2 — Critical Path Testing (ALL tiers)

These are tested in every QA tier. They're the things that make the site unusable:

### 2a — Pages load

```bash
# If using Next.js, check build output for page list
cat .next/server/pages-manifest.json 2>/dev/null | head -20
# Or check app directory routes
find . -name "page.tsx" -not -path "*/node_modules/*" | sort
```

For each page:
- [ ] Page loads (no 500 error, no white screen)
- [ ] Page title correct
- [ ] No layout breaks on first load

### 2b — Navigation works

- [ ] Main navigation links all work
- [ ] Back button works as expected
- [ ] No broken links (404s) in navigation
- [ ] Active/current page highlighted in nav
- [ ] Mobile menu opens, closes and reaches every link (375px)
- [ ] Logo links to the home page
- [ ] Hover a menu item that opens a submenu, then move diagonally into the submenu: it stays open across the items you pass (safe triangle), and switches instantly once you leave that path
- [ ] Footer links all work; no placeholder or unused nav items (`href="#"`)
- [ ] Phone numbers open the dialler (`tel:`), email addresses open mail (`mailto:`)

### 2c — Core user flows

Test the primary flow(s) the site was built for:

**For marketing/landing page:**
- [ ] CTA button works (link or form)
- [ ] Form submission works (test with real data)
- [ ] Thank-you/confirmation state appears

**For web app (auth-gated):**
- [ ] Sign up flow works end-to-end
- [ ] Sign in works
- [ ] Sign out works
- [ ] Authenticated and unauthenticated states correct

**For e-commerce:**
- [ ] Product page loads
- [ ] Add to cart works
- [ ] Checkout flow (up to payment if test mode available)
- [ ] Order confirmation state

**For dashboard/admin:**
- [ ] Data loads correctly
- [ ] CRUD operations work (create, read, update, delete)
- [ ] Filters and search function

### 2d — Forms

For every form on the site:
- [ ] Submit with valid data → success state
- [ ] Submit with empty required fields → validation errors shown
- [ ] Submit with invalid format (bad email, too-short password) → specific error
- [ ] Error messages appear NEAR the field (not just at top)
- [ ] Success state is clear and unambiguous
- [ ] No double-submission possible (button disabled after click)

### 2e — Loading states

- [ ] Initial page load: no flash of unstyled content (FOUC)
- [ ] Data fetching: skeleton or spinner shown (not blank space)
- [ ] Form submitting: button shows loading state
- [ ] Empty states: meaningful empty state shown (not blank)

### 2f — Error states

- [ ] Network error / API down: error message (not white screen)
- [ ] 404 page: exists and is styled
- [ ] 500 page: exists and is styled
- [ ] Auth error: redirects to login (not white screen)
- [ ] Error messages say what went wrong and how to fix it, not just "Error"
- [ ] No internet (DevTools → Network → Offline): content stays, offline is shown, recovers on reconnect
- [ ] Slow network (DevTools → Slow 3G): progress or a "still working" message, never a frozen spinner
- [ ] No search results: suggestion or reset shown, not a dead end
- [ ] Permission denied (wrong role / logged out): explains why and offers a way back, not a raw 403
- [ ] Session expired mid-form (clear the session cookie, then submit): work is kept and the user lands back on the same page
- [ ] Form errors appear next to the field that's wrong, not only in a toast

---

## Phase 3 — Medium Severity Tests (Standard + Exhaustive tiers)

### 3a — Mobile testing (375px viewport)

Test all critical paths from Phase 2 at 375px width (iPhone SE):

- [ ] No horizontal scrollbar
- [ ] All text readable (no overflow)
- [ ] All buttons tappable (≥44×44px)
- [ ] Navigation usable on mobile
- [ ] Images not cropped/broken
- [ ] Forms usable (no field too small to tap)
- [ ] Modals/drawers close correctly

### 3b — Performance check

```bash
# Bundle size check
ls -lh .next/static/chunks/ 2>/dev/null | sort -k5 -rh | head -10
```

Visual performance checks:
- [ ] Page feels fast on slow connection (no very long blank period)
- [ ] Images don't cause layout shift on load
- [ ] No obvious waterfall of blocking requests

### 3c — Cross-browser basics

- [ ] Chrome desktop: works
- [ ] Safari iOS (mobile): test on device or BrowserStack if available
- [ ] Firefox: works

### 3d — Accessibility basics

- [ ] Can navigate core flows with keyboard (Tab + Enter)
- [ ] Focus rings visible (not invisible)
- [ ] Images have alt text (right-click → Inspect → check alt attr)
- [ ] Form labels visible (not placeholder-only)
- [ ] No white text on white background or similar contrast fails

### 3e — Auth + permissions

- [ ] Unauthenticated user can't access auth-gated pages
- [ ] Auth redirect works (goes back to original URL after login)
- [ ] Session persists on page refresh
- [ ] Session expires correctly (if applicable)

---

## Phase 4 — Cosmetic / Polish (Exhaustive tier only)

### 4a — Visual consistency

- [ ] Consistent spacing across pages (no random gaps)
- [ ] Consistent typography (not mixing type scales)
- [ ] Consistent button styles across pages
- [ ] Consistent card/component styles

### 4b — Copy quality

- [ ] No lorem ipsum text
- [ ] No placeholder text (e.g., "[Client Name]")
- [ ] No hardcoded "Test" data visible to users
- [ ] No grammatical errors in visible text
- [ ] Copyright shows the current year and the client's legal name

### 4c — Edge data

Test with unusual data:
- Very long names/titles (does layout break?)
- Empty optional fields (does layout break?)
- Special characters (apostrophes, & symbols)
- Large numbers (does table overflow?)

---

## Phase 5 — Fix Loop

For every bug found:

1. **Document the bug:**
```
BUG: [ID]
Page: [URL/route]
Severity: Critical / High / Medium / Low
Description: [What happens]
Expected: [What should happen]
Reproduce: [Steps to trigger]
```

2. **Fix it:**
- Use `/investigate` if root cause is unclear
- Make the minimal fix
- Verify the fix doesn't break anything else

3. **Verify the fix:**
- Reproduce the original bug steps → confirm fixed
- Check adjacent functionality → confirm nothing new broke

4. **Re-run the critical path tests for the affected area**

---

## Phase 6 — After Health Score

After all fixes are applied:

```
AFTER HEALTH SCORE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Bugs fixed:      [N]
Bugs remaining:  [N] (explain why deferred)
Final score:     [N]/100

SHIP READINESS
  ✅ Ready to ship   (90-100: no critical/high bugs)
  🟡 Ship with notes (75-89: high bugs deferred — documented)
  🔴 Not ready       (<75: critical bugs unresolved)
```

---

## Phase 7 — QA Report

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🧪 QA REPORT — [PROJECT_NAME]
Date:  [TODAY]
Tier:  [Quick / Standard / Exhaustive]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

SCORES
  Before: [N]/100
  After:  [N]/100
  Δ:      +[N]

BUGS FOUND & FIXED: [N]
━━━━━━━━━━━━━━━━━━━━━━━
  [ID] [Severity] [Page] — [Brief description] ✅ Fixed
  [ID] [Severity] [Page] — [Brief description] ✅ Fixed

BUGS DEFERRED: [N] (requires separate decision)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  [ID] [Severity] [Page] — [Reason deferred]

WHAT WAS NOT TESTED
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  [Any areas skipped and why]

VERDICT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  [✅ Ready to ship / 🟡 Ship with notes / 🔴 Not ready]
  [One sentence summary]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Severity Definitions

| Severity | Definition | Score penalty | Example |
|---|---|---|---|
| **Critical** | Site unusable / core flow broken / data loss | -20 | White screen, auth broken, form crashes |
| **High** | Significant feature broken for all users | -10 | Form submits but shows no confirmation, broken navigation |
| **Medium** | Feature broken for some users or in some conditions | -5 | Mobile layout broken, edge case crashes |
| **Low** | Cosmetic or minor UX issue | -2 | Spacing off, minor copy error, hover state wrong |

---

## Quality Gates

- [ ] All Critical and High bugs fixed before shipping
- [ ] Build passes after all fixes
- [ ] TypeScript clean after all fixes
- [ ] Every fixed bug re-verified (regression check)
- [ ] QA report saved to `.claude/qa/qa-[DATE].md`

---

## Edge Cases

**App requires login to test:**
Create a test account. Document credentials in `.env.local` under
`QA_TEST_EMAIL` and `QA_TEST_PASSWORD` (never commit these).

**Can't access staging/production:**
Test local build: `npm run build && npm start`
This is closest to production behaviour.

**Large app (20+ pages):**
Use Quick tier for full coverage, Standard for the 5 most important flows.
Don't try to exhaustively test everything in one session.

**Client is watching / demo imminent:**
Run Quick tier first (covers criticals).
Fix criticals. Then expand if time allows.
Never show a client a site with Critical bugs.
