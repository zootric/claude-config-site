---
name: plan-design-review
version: 1.0.0
description: |
  Designer's eye plan review. Reviews a plan or spec for UX completeness, missing
  flows, empty/error/loading states, design system consistency, and visual hierarchy.
  Rates 8 design dimensions 0-10 and explains what a 10 looks like for each.
  Triggers: "design review plan", "ux review", "review the ux", "check the flows"
triggers:
  - design review plan
  - ux review of plan
  - review the ux
  - check the flows
  - design check
  - missing design states
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - Glob
  - Grep
  - AskUserQuestion
---

# /plan-design-review — Designer's Eye Plan Review

Review the plan before building. Catch the UX gaps that cause rewrites later.

## When to Run

- After a spec is written but before any UI code
- When you want to know what states are missing from the plan
- Before a design handoff to catch flow gaps

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎨 DESIGN REVIEW — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
```

---

## Phase 1 — Read Everything

Read:
- PLAN.md / SPEC.md / CLAUDE.md
- Any existing design files (DESIGN.md if it exists)
- Component list if present

---

## Phase 2 — Score 8 Design Dimensions

Rate each dimension 0-10. For any score < 8, explain what a 10 looks like and what's missing.

### D1 — User Journey Completeness (0-10)
Is every user journey documented start-to-finish?
- Entry points: all ways a user can arrive at each flow
- Happy path: what happens when everything works
- Exit points: what happens after the user completes the flow
- What a 10 looks like: every flow has entry → steps → exit fully documented

### D2 — State Coverage (0-10)
Are all UI states specified?
- Loading state: what shows while data loads
- Empty state: what shows when there's no data
- Error state: says what went wrong and how to fix it, and keeps what the user typed
- Every other applicable state from the 10 UI states in global CLAUDE.md
- Success state: clear confirmation of completion
- Edge state: unusual data (very long names, 0 items, 1000 items)
- What a 10 looks like: every screen has all 5 state types documented

### D3 — Error Handling UX (0-10)
How are errors communicated to users?
- Form validation: inline errors at field level, not just toast
- Network errors: what the user sees when the API fails
- No internet: content stays on screen, offline is said plainly, retry on reconnect
- Slow network: progress after ~3 s, never a frozen spinner
- No search results: a suggestion or reset, never a dead end
- Permission denied: why, who can grant access, and a way back
- Session expired: drafts kept, user returned to the same place after re-login
- Auth errors: graceful redirect vs white screen
- What a 10 looks like: specific error messages for every failure mode, always actionable

### D4 — Mobile Responsiveness (0-10)
Is mobile behaviour specified?
- Which layouts change at mobile breakpoints
- Touch targets specified (min 44×44px)
- Navigation: how does desktop nav become mobile nav
- What a 10 looks like: explicit mobile spec for every screen, not "it's responsive"

### D5 — Design System Consistency (0-10)
Does this plan use the existing design system?
- Are new components being invented that already exist?
- Are spacing/colour/typography patterns consistent with existing patterns?
- What a 10 looks like: no new design decisions made that aren't justified departures

### D6 — Accessibility (0-10)
Is accessibility specified?
- Keyboard navigation documented
- Screen reader labels mentioned
- Colour contrast considered
- What a 10 looks like: WCAG AA compliance explicitly called out per component

### D7 — Information Architecture (0-10)
Is the IA logical and navigable?
- Can users find what they need in ≤3 clicks?
- Is the hierarchy of content clear?
- Are labels intuitive for a first-time user?
- UX laws (global CLAUDE.md): few, grouped choices (Hick, Miller); familiar patterns (Jakob); nothing to memorise between screens (recognition over recall); advanced options revealed on demand (progressive disclosure); key items first and last (serial position)
- Does the product carry the complexity, with smart defaults and autofill (Tesler), and is everything that does not serve the task removed (Occam's razor)?
- What a 10 looks like: IA diagram exists, tested against real user tasks

### D8 — Interaction Feedback (0-10)
Do interactions have feedback?
- Button clicks: do they show a loading/disabled state?
- Form submission: is there a visible processing state?
- Destructive actions: confirmation dialogs specified?
- Every action acknowledged within 400ms, with progress for longer work (Doherty threshold, feedback loop)?
- Multi-step flows show progress (goal-gradient), and the ending is designed rather than left plain (peak-end)?
- What a 10 looks like: every interactive element has its feedback state documented

---

## Phase 3 — Gap List

List every missing design element:

```
DESIGN GAPS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
CRITICAL (will cause rewrites if not specified now):
  [ ] [Gap] — [Screen/Flow affected]
  [ ] [Gap]

HIGH (UX will feel unfinished without this):
  [ ] [Gap]

MEDIUM (polish, but important):
  [ ] [Gap]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Phase 4 — Design Verdict

```
DESIGN REVIEW VERDICT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
D1 User Journey:        [N]/10
D2 State Coverage:      [N]/10
D3 Error Handling:      [N]/10
D4 Mobile:              [N]/10
D5 Design System:       [N]/10
D6 Accessibility:       [N]/10
D7 Information Arch:    [N]/10
D8 Interaction Feedback:[N]/10
─────────────────────────────
Average:               [N]/10

Design readiness: [✅ Ready / 🟡 Ready with gaps / 🔴 Not ready]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Phase 5 — Update Plan (if confirmed)

Ask: "Should I add the missing design specs to the plan now?"

If yes: fill in the gaps directly in the plan document. Add a `## Design Review — [DATE]` section.

---

## Quality Gates

- [ ] All 8 dimensions scored
- [ ] Every sub-8 dimension has a "what a 10 looks like" note
- [ ] Gap list produced with priority tiers
- [ ] Design verdict with readiness signal
- [ ] Plan updated if confirmed
