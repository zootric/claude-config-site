---
name: qa-report
version: 1.0.0
description: |
  Report-only QA testing. Systematically tests a web application and produces a
  structured report with health score, bug list, and repro steps — but never
  fixes anything. Use when you want a bug report without code changes.
  For the full test-fix-verify loop, use /qa instead.
  Triggers: "qa report only", "just report bugs", "test but don't fix", "bug report"
triggers:
  - qa report only
  - just report bugs
  - test but dont fix
  - bug report
  - find bugs report only
  - qa without fixing
allowed-tools:
  - Bash
  - Read
  - Write
  - AskUserQuestion
  - mcp__Claude_in_Chrome__navigate
  - mcp__Claude_in_Chrome__read_page
  - mcp__Claude_in_Chrome__get_page_text
  - mcp__Claude_in_Chrome__find
  - mcp__Claude_in_Chrome__form_input
  - mcp__Claude_in_Chrome__read_console_messages
  - mcp__Claude_in_Chrome__read_network_requests
  - mcp__Claude_in_Chrome__resize_window
  - mcp__Claude_in_Chrome__list_connected_browsers
  - mcp__Claude_in_Chrome__select_browser
---

# /qa-report — QA Report Only (No Fixes)

Find all bugs. Document them precisely. Don't change a single line of code.

## When to Run

- When the owner wants a bug inventory before deciding what to fix
- Before a client review — know what's broken first
- When you need a record of issues before a handoff
- "Just tell me what's wrong — don't fix anything yet"

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
PROJECT=$(basename "$(pwd)")

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "QA REPORT — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Project: $PROJECT"
echo "Mode: REPORT ONLY — no code changes will be made"
```

---

## Phase 0 — QA Brief

Ask:
1. **URL / environment?** — `Local (localhost:3000)` | `Staging` | `Production`
2. **Test scope?** — `Quick (critical only)` | `Standard (+ medium severity)` | `Full (+ cosmetic)`
3. **Any known issues to include?** — add them to the report automatically
4. **Platform?** — `Desktop` | `Mobile (375px)` | `Both`

---

## Phase 1 — Baseline Check

```bash
# Build status
npm run build 2>&1 | tail -5

# TypeScript
npx tsc --noEmit 2>&1 | tail -5
```

Baseline score starts at 100:
- Critical bug: -20
- High bug: -10
- Medium bug: -5
- Low/cosmetic: -2

---

## Phase 2 — Test All Pages

```
list_connected_browsers → connect
navigate → [base URL]
read_page → check for errors, layout issues
read_console_messages → log errors
```

For each page/route in the app:
- [ ] Page loads (no 500, no white screen)
- [ ] No console errors
- [ ] Layout intact
- [ ] Content visible

---

## Phase 3 — Test Critical Flows

Test the primary user flows without fixing anything found:

**Navigation:** All nav links work, no 404s
**Forms:** Submit with valid data → check success state | Submit empty → check validation
**Auth:** Login / logout / protected routes
**Core features:** Test the main functionality the app was built for

For each issue found, document immediately:
```
BUG-[N]: [Title]
Page: [URL/route]
Severity: Critical / High / Medium / Low
Description: [What happens]
Expected: [What should happen]
Steps to reproduce:
  1. [Step]
  2. [Step]
  3. [Observe: ...]
Console errors: [any related console errors]
Screenshot: [described from read_page]
```

---

## Phase 4 — Mobile Test (Standard + Full)

```
resize_window → 375px wide
[repeat core flow tests]
```

Document mobile-specific issues separately.

---

## Phase 5 — Generate Report

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
QA REPORT — [PROJECT]
Date:    [TODAY]
URL:     [URL tested]
Scope:   [Quick / Standard / Full]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

HEALTH SCORE: [N]/100

BUGS FOUND: [TOTAL]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
CRITICAL ([N]):
  BUG-1: [title] — [page] — [one-line description]

HIGH ([N]):
  BUG-2: [title] — [page] — [one-line description]

MEDIUM ([N]):
  BUG-3: [title] — [page]

LOW ([N]):
  BUG-4: [title] — [page]

DETAILED BUG REPORTS:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Full BUG-N cards as documented in Phase 3]

UNTESTED AREAS:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Any areas not tested and why]

RECOMMENDATION:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Ready to ship / Fix criticals first / Major work needed]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Save report to: `.claude/qa/qa-report-[DATE].md`

---

## Quality Gates

- [ ] All pages tested
- [ ] Console errors checked
- [ ] Critical flows tested
- [ ] Each bug has repro steps
- [ ] Health score calculated
- [ ] Report saved to .claude/qa/
- [ ] NO code changes made (report-only mode)
