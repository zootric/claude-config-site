---
name: plan-devex-review
version: 1.0.0
description: |
  Developer experience plan review for developer-facing products. Three modes:
  DX EXPANSION (treat DX as competitive advantage), DX POLISH (bulletproof every
  touchpoint), DX TRIAGE (critical gaps only). Reviews onboarding, debugging,
  local setup, error messages, and documentation plan.
  Triggers: "devex review plan", "dx review", "developer experience review"
triggers:
  - devex review plan
  - dx review
  - developer experience review
  - check devex
  - review developer experience
  - onboarding review
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - Glob
  - Grep
  - AskUserQuestion
---

# /plan-devex-review — Developer Experience Plan Review

For products that developers use. Good DX is a competitive moat. Bad DX kills adoption.

## When to Run

- Before building any developer-facing product (API, SDK, CLI, library)
- When reviewing a plan for a tool that internal developers will use
- When onboarding friction needs to be audited before it's built in

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "⚙️  DX REVIEW — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
```

---

## Phase 1 — Choose Mode

Ask the owner which DX review mode:

**Mode A — DX EXPANSION:**
> Treat DX as a competitive advantage. Find every opportunity to make this tool delightful for developers. What would make this the best-in-class DX in its category?

**Mode B — DX POLISH:**
> Bulletproof every developer touchpoint. Every error message, every log line, every setup step. Nothing should feel rough or confusing.

**Mode C — DX TRIAGE:**
> Find only the critical DX gaps that will cause developers to fail or give up. 30-minute review. Fix blockers only.

---

## Phase 2 — Read the Plan

Read PLAN.md, SPEC.md, README.md, and any API/SDK documentation in the plan.

---

## Phase 3 — DX Audit (8 dimensions)

### DX1 — Zero-to-Hello Time
How long does it take a developer to get from "I just discovered this" to "it's working"?
- Is there a single-command install?
- Is there a working Hello World example in ≤5 minutes?
- Can it be run without creating an account first?

### DX2 — Local Setup Complexity
- Number of steps to run locally
- Environment variables needed (are they documented with example values?)
- Dependencies required (are versions pinned?)
- Does it work on Windows, Mac, Linux?

### DX3 — Error Message Quality
- Are error messages specific and actionable? ("Port 3000 is already in use. Kill the process with: lsof -ti:3000 | xargs kill")
- Or vague? ("An error occurred.")
- Do errors point to documentation?

### DX4 — API Design
- Are endpoint/function names intuitive?
- Are request/response shapes consistent?
- Are breaking changes documented with migration guides?
- Does the API follow conventions the developer already knows?

### DX5 — Documentation Coverage
- Is there a getting started guide?
- Is every endpoint/function documented with an example?
- Are there common recipes / cookbook examples?
- Is there a troubleshooting section?

### DX6 — Debugging Experience
- Can developers see what the tool is doing?
- Is there a verbose/debug mode?
- Are logs structured and searchable?
- When something breaks, can the developer find WHY quickly?

### DX7 — SDK/Type Safety
- Are types/interfaces provided?
- Does the IDE autocomplete work?
- Are there TypeScript definitions?
- Is the API self-documenting via types?

### DX8 — Upgrade Path
- How do developers upgrade to new versions?
- Are breaking changes announced?
- Is there a migration guide for major versions?
- Can developers pin to a version?

---

## Phase 4 — DX Score and Gaps

For TRIAGE mode: only flag Critical and High gaps.
For POLISH mode: flag everything down to Low.
For EXPANSION mode: also list opportunities (what would make this 10/10?).

```
DX REVIEW RESULTS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
DX1 Zero-to-Hello:    [N]/10 — [brief note]
DX2 Local Setup:      [N]/10 — [brief note]
DX3 Error Messages:   [N]/10 — [brief note]
DX4 API Design:       [N]/10 — [brief note]
DX5 Documentation:    [N]/10 — [brief note]
DX6 Debugging:        [N]/10 — [brief note]
DX7 Type Safety:      [N]/10 — [brief note]
DX8 Upgrade Path:     [N]/10 — [brief note]
─────────────────────────────
DX Score: [N]/10

CRITICAL GAPS (blockers):
  [ ] [Gap]
HIGH GAPS:
  [ ] [Gap]
EXPANSION OPPORTUNITIES (mode A only):
  [ ] [Opportunity]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Phase 5 — Update Plan

Ask: "Should I add DX requirements to the plan now?"

If yes: fill in missing DX specs. Add `## DX Requirements — [DATE]` section.

---

## Quality Gates

- [ ] Mode selected
- [ ] All 8 DX dimensions reviewed
- [ ] Gaps listed with priority
- [ ] DX score produced
- [ ] Plan updated if confirmed
