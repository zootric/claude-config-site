---
name: ios-design-review
version: 1.0.0
description: |
  Visual design audit for iOS apps. Reviews 10 design dimensions including
  typography hierarchy, spacing rhythm, touch targets, loading/error states,
  accessibility, animation discipline, and iOS Human Interface Guidelines
  compliance. Scores 0-10 per dimension. Saves report to .claude/.
  REQUIRES: macOS + Xcode (for building and running the app).
  Triggers: "ios design review", "review ios design", "ios ui audit"
triggers:
  - ios design review
  - review ios design
  - ios ui audit
  - ios design audit
  - review the ios app design
allowed-tools:
  - Bash
  - Read
  - Write
  - Grep
  - Glob
  - AskUserQuestion
---

# /ios-design-review — iOS Visual Design Audit

Review the iOS app's design against 10 dimensions. Score it. Fix the gaps.

## ⚠️  Requirements

**This skill requires macOS + Xcode.**
Running on Windows: Cannot run. Switch to macOS.

---

## Preamble

```bash
if [[ "$(uname)" != "Darwin" ]]; then
  echo "ERROR: iOS design review requires macOS + Xcode."
  exit 1
fi

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎨 iOS DESIGN REVIEW — $(date +%Y-%m-%d)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Count view files
find . -name "*View.swift" -not -path "*/Pods/*" 2>/dev/null | wc -l
```

---

## Phase 1 — Read All View Files

```bash
find . -name "*.swift" -not -path "*/Pods/*" 2>/dev/null | \
  xargs grep -l "body\s*{" | head -20
```

Read every SwiftUI View file. Build a mental model of the UI.

---

## Phase 2 — Score 10 Design Dimensions

Rate each 0-10. Explain what a 10 looks like for anything below 8.

### D1 — Typography Hierarchy (0-10)
- Is there a clear size hierarchy (headline > subhead > body > caption)?
- Consistent font usage (not mixing system fonts arbitrarily)?
- Line height and letter spacing appropriate for each role?
- Dynamic Type supported?
- A 10: Clear 4-level hierarchy, all using `.body`, `.headline` etc consistently, Dynamic Type tested

### D2 — Spacing Rhythm (0-10)
- Consistent spacing units used (multiples of 4 or 8)?
- Padding consistent across similar components?
- Adequate whitespace — not too cramped, not too sparse?
- A 10: All spacing from an 8pt grid, no magic numbers, comfortable breathing room

### D3 — Colour Hierarchy (0-10)
- Clear primary / secondary / tertiary colour roles?
- Interactive elements visually distinct from static content?
- Sufficient colour contrast (WCAG AA: 4.5:1 for body text)?
- A 10: Semantic colour system used (`Color("primary")` etc), contrast tested, not overusing colour

### D4 — Touch Targets (0-10)
- All tappable elements ≥44×44pt (Apple HIG minimum)?
- Adequate spacing between adjacent tap targets?
- A 10: Every button/link/icon is ≥44×44pt, spacing prevents mis-taps

### D5 — Loading States (0-10)
- All async operations show a loading indicator?
- Skeleton screens or spinners — not blank white?
- Progress communicated for long operations?
- A 10: Every async view has `.redacted(reason: .placeholder)` or equivalent

### D6 — Empty States (0-10)
- Every list/collection has a meaningful empty state?
- Empty states communicate what to do next?
- Not just "No items" — actionable guidance?
- A 10: Illustrated or icon-supported empty states with a CTA

### D7 — Error States (0-10)
- Network errors shown to user (not swallowed)?
- Error messages specific and actionable?
- Retry actions available?
- Offline handled: content stays, offline state shown, recovers on reconnect?
- Slow network: progress after ~3 s instead of a frozen spinner?
- Permission denied and session expired: explained, with a way back, and unsaved work survives re-login?
- No search results suggest something; form errors sit next to the field; success is confirmed with what's next? (the 10 UI states, global CLAUDE.md)
- A 10: Every failure mode has a user-visible error with specific message + retry

### D8 — Accessibility (0-10)
- `.accessibilityLabel` on all image/icon buttons?
- `.accessibilityHint` where action is not obvious?
- VoiceOver navigation logical?
- A 10: Passes VoiceOver navigation end-to-end, all images labeled, logical tab order

### D9 — Animation Discipline (0-10)
- Animations purposeful (not decorative noise)?
- Transitions use system conventions (not janky custom)?
- `.animation(.easeInOut)` vs `.animation(.spring())` used appropriately?
- `reducedMotion` respected?
- A 10: Only system-idiomatic animations, all respect `accessibilityReduceMotion`

### D10 — iOS Idiom Alignment (0-10)
- Navigation follows iOS conventions (not Android-style back buttons)?
- Sheet/modal presentations correct?
- Context menus, swipe actions used where iOS users expect them?
- System fonts, SF Symbols used appropriately?
- A 10: Indistinguishable from an Apple-designed app in navigation and interaction patterns

---

## Phase 3 — AI-Slop Check

This is a specific check for generated/auto-coded UI patterns that feel wrong:
- Generic card layouts with no hierarchy
- Buttons styled like web buttons (not native iOS)
- Color choices that look like CSS defaults
- Placeholder-style empty states ("No data available")
- Alert dialogs used instead of proper iOS UI patterns

Flag any AI-slop patterns found.

---

## Phase 4 — Design Verdict

```
iOS DESIGN REVIEW
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
D1  Typography Hierarchy:    [N]/10
D2  Spacing Rhythm:          [N]/10
D3  Colour Hierarchy:        [N]/10
D4  Touch Targets:           [N]/10
D5  Loading States:          [N]/10
D6  Empty States:            [N]/10
D7  Error States:            [N]/10
D8  Accessibility:           [N]/10
D9  Animation Discipline:    [N]/10
D10 iOS Idiom Alignment:     [N]/10
─────────────────────────────────────────────────
Average: [N]/10

TOP ISSUES (fix these first):
  1. [Issue — screen — specific fix]
  2. [Issue — screen — specific fix]
  3. [Issue — screen — specific fix]

VERDICT: [✅ Ship-ready / 🟡 Polish needed / 🔴 Significant design work required]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Save to: `.claude/ios-design-review-[DATE].md`
