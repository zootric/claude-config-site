---
name: design-review
version: 2.0.0
description: |
  Senior creative director review of any design, UI, website, or visual asset.
  Evaluates first impression, brand alignment, visual hierarchy, typography,
  colour, layout, accessibility, mobile experience, and motion. Outputs a
  structured review with prioritised findings and specific fix instructions.
  Triggers: "design review", "review design", "review this design", "creative
  review", "check the UI", "design feedback", "review mockup", "review UI"
triggers:
  - design review
  - review design
  - review this design
  - creative review
  - check the ui
  - design feedback
  - review mockup
  - review ui
  - visual review
  - review the design
allowed-tools:
  - Read
  - Write
  - Bash
  - AskUserQuestion
---

# /design-review — Senior Creative Director Review

Review any design with the eye of a senior creative director.
Systematic. Opinionated. Constructive. Every finding has a fix.

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
PROJECT_DIR=$(pwd)
BRAND_JSON="$PROJECT_DIR/.claude/brand.json"

echo "📅 Review date: $TODAY"
echo "🎨 Brand file: $([ -f "$BRAND_JSON" ] && cat "$BRAND_JSON" | head -30 || echo "Not found — review without brand context")"
```

---

## Phase 0 — Context

Ask if not clear from conversation:

Questions to ask:
1. **What is being reviewed?** (URL, screenshot, file path, or description)
2. **What is the purpose of this design?** (homepage, landing page, dashboard, email, etc.)
3. **Who is the target audience?** (affects visual language assessment)
4. **Is there a brand guide or brand.json?** (need it to check brand alignment)
5. **What stage is this at?** Options: `Early wireframe / concept` | `Mid-fidelity mockup` | `Near-final design` | `Live production`

Adjust feedback depth based on stage:
- Early concept → directional feedback only (don't nitpick details)
- Near-final / production → full detailed audit

---

## Phase 1 — First Impression (5-Second Test)

Before applying any framework, record the raw gut reaction:

**Ask yourself:**
1. What is the immediate emotional response when I see this?
2. What is the main message communicated in 5 seconds?
3. What is confusing or unclear at first glance?
4. Would someone immediately know what this page/design is FOR?
5. Is there one thing that feels obviously "off"?

Document this BEFORE reviewing details. First impressions are data.

**Good first impression signals:**
- Clear visual hierarchy — eye goes to most important thing first
- Obvious purpose — you know what to do or read next
- Emotional alignment — feels right for the brand/audience
- Breathing room — doesn't feel cramped or overwhelming

**Bad first impression signals:**
- Everything competing for attention equally
- Can't tell what the page is about
- Feels generic / could be any company
- Too dense / needs to zoom to read
- Hero stops at "good enough": a base and one colour layer, nothing memorable. Name its layers (base, colour or air, one memorable motion or mood turn); if layer 3 is missing or is decoration stacked on decoration, flag it (three layer hero rule, /design-resources)

---

### The take-away test (2026-12-28)

Imagine removing each of these eight in turn: tags on the photo, motion, scale, cut-out, side panel, type, palette,
space. Where nothing would be lost, that decision has not been made yet: report it as a finding with the fix. Table with
each one's job: your team repo `docs/sops/creative/avoid-generic-ai-design.md`, "The take-away test".

## Phase 2 — Brand Alignment

Read `brand.json` if available. Compare:

| Brand Element | Specified | Implemented | Aligned? |
|---|---|---|---|
| Primary colour | `[from brand.json]` | `[from design]` | ✅/❌ |
| Secondary colour | `[from brand.json]` | `[from design]` | ✅/❌ |
| Heading font | `[from brand.json]` | `[from design]` | ✅/❌ |
| Body font | `[from brand.json]` | `[from design]` | ✅/❌ |
| Tone/voice | `[from brand.json]` | `[from design copy]` | ✅/❌ |

**Key questions:**
- Could you identify the brand just from this design (without seeing the logo)?
- Does the visual language match the brand personality adjectives?
- Is the logo used correctly (clear space, correct colours, not distorted)?
- Are there any visual decisions that contradict the brand identity?

**Common misalignments:**
- Wrong shade of the brand colour (copied from a compressed image, not source file)
- Font substitutions that change the character of the brand
- Photography style that doesn't match brand personality
- Tone of copy that doesn't match brand voice

---

### Living brand tests (after Ramp, 2026-12-30)

- **Volume:** which loudness from 1 to 5 should this piece have, and does it? A settings screen that shouts and a launch that whispers are both faults.
- **Logo off:** cover the logo. Does it still read as the brand?
- **Base off:** imagine a plain font and colour. If nothing is lost, the base is not doing any work here.
- **Beside its neighbours:** varied but one family, not the same template again.

## Phase 3 — Visual Hierarchy

Map the reading flow:

**Step 1:** Look at the design and note where your eye goes in order:
- First: `[element]`
- Second: `[element]`
- Third: `[element]`

**Step 2:** Should that be the order? What SHOULD be most prominent?

**Step 3:** Check these hierarchy levers:

| Lever | Creates Hierarchy By |
|---|---|
| Size | Larger = more important |
| Weight | Bold = more important |
| Color | High contrast / brand accent = primary |
| Position | Top, left, centre = primary (in LTR layouts) |
| White space | Isolated element = important |
| Motion | Moving = draws attention first |

**Hierarchy anti-patterns:**
- Everything bold (nothing stands out)
- Same font size for everything (nothing breathes)
- CTA button same visual weight as body text
- Headers smaller than their importance warrants
- Equal spacing between all elements (kills hierarchy)

**UX laws check (global CLAUDE.md):**
- [ ] Von Restorff: the primary action is the one thing that stands out, and only one thing does
- [ ] Serial position: the most important items sit first and last in navigation and lists
- [ ] Aesthetic-usability: the polish is not hiding a usability problem

---

## Phase 4 — Typography

Review:

### T-1: Font appropriateness
- Does the heading font match the brand personality?
- Does the body font pair well with the heading?
- Would swapping to a more appropriate font improve the design significantly?

### T-2: Type scale
Check for a clear, consistent scale:
```
Ideal scale (example):
  H1: 56–72px
  H2: 36–48px
  H3: 24–32px
  Body: 16–18px (NEVER below 16px on mobile)
  Caption: 13–14px (NEVER as body text)
  Label/tag: 11–12px (ONLY for UI labels, not readable content)
```

Flag: inconsistent sizing that doesn't follow a system.

### T-3: Line height and letter spacing

```
Body text: line-height 1.5–1.75 (NOT 1.2 — too tight to read)
Headings: line-height 1.1–1.3
Letter spacing on headings: slightly negative (-0.01em to -0.03em) for large text
Letter spacing on uppercase labels: slightly positive (+0.05em to +0.1em)
```

### T-4: Legibility
- [ ] Body text minimum 16px on mobile, 16–18px desktop
- [ ] Sufficient contrast (≥4.5:1 for normal text, ≥3:1 for large text)
- [ ] Text doesn't sit on a background that makes it hard to read
- [ ] Line length not too wide (55–75 characters ideal for body text)
- [ ] Centred text only for short headings — NOT for body paragraphs

---

## Phase 5 — Colour Usage

### C-1: Palette discipline
- [ ] Only colours from the approved palette used
- [ ] Accent colour used sparingly (not on everything — it stops being an accent)
- [ ] Background colours differentiate sections without being jarring

### C-2: Contrast (Accessibility)
Minimum requirements:
- Normal text: 4.5:1
- Large text (≥18px bold or ≥24px regular): 3:1
- UI components and icons: 3:1

Flag any text on a background that fails these ratios.

### C-3: Color meaning consistency
If a colour conveys meaning (red = error, green = success), that meaning
must be consistent throughout the design. Never use red for a success state.

### C-4: Dark/light balance
- [ ] Dark sections have sufficient contrast in both directions
- [ ] No all-white pages (usually feels empty and unintentional)
- [ ] Section dividers used purposefully (colour, space, or line — not all three)
- [ ] Generic-look scan: none of the 15 tells in global Visual Design Standards appear by default (purple-blue gradients, glass, bento, glow, gradient text, pill buttons, Inter, stock images…); any that do are justified in DESIGN.md

---

## Phase 6 — Layout and Spacing

### L-1: Spacing system
- [ ] Spacing follows a consistent scale (4px base or 8px base)
- [ ] Elements don't have random pixel values (no 13px, 22px, 37px margins)
- [ ] Vertical rhythm feels natural (consistent gap between content sections)

### L-2: Grid consistency
- [ ] Elements align to a grid
- [ ] Max-width container consistent across pages
- [ ] Asymmetric layouts are intentional (not accidental misalignment)

### L-3: White space
- Is there enough breathing room? (Most designs are too cramped)
- Key content given space to stand out
- Footer not crowded against content

### L-4: Section organisation
- [ ] Related content grouped visually
- [ ] Unrelated sections clearly separated
- [ ] No section feels like it belongs to the wrong part of the page
- [ ] Proximity, similarity, common region: labels sit next to their fields, same-looking things behave the same, related content shares a container
- [ ] Hick and Miller: choices are few and grouped, and long content is chunked

---

## Phase 7 — Mobile Experience

If the design includes mobile:

### M-1: Touch targets
- [ ] Every clickable element ≥44x44px (Apple HIG minimum)
- [ ] Enough gap between adjacent tap targets (≥8px)
- [ ] No overlapping hit areas

### M-2: Readability
- [ ] Body text ≥16px on mobile
- [ ] Heading font sizes not too large (H1 max ~36–40px on mobile)
- [ ] No text that requires pinching to read

### M-3: Navigation
- [ ] Mobile navigation accessible and obvious
- [ ] Hamburger menu (if used) has accessible label
- [ ] Bottom navigation max 5 items with labels

### M-4: Layout adaptation
- [ ] Columns collapse appropriately (2-col → 1-col, 3-col → 1-col)
- [ ] Images don't overflow or get cut off
- [ ] CTAs remain prominent on mobile (not buried below fold)

### M-5: iOS-specific
- [ ] Form inputs have `font-size: 16px` to prevent Safari auto-zoom
- [ ] Safe area insets applied to fixed bottom elements
- [ ] `-webkit-tap-highlight-color: transparent` on interactive elements

---

## Phase 8 — Interaction & Motion

If the design includes animation or interaction states:

### I-1: Interaction states
Every interactive element must have:
- Default state
- Hover state (desktop)
- Active / pressed state
- Disabled state (if applicable)
- Focus state (keyboard navigation)

### I-2: Animation rules
```
Micro-interactions:  150–200ms (button click, checkbox toggle)
Page transitions:    250–350ms
Complex animations:  300–500ms (never slower)
Exit animations:     60–70% of the enter animation duration
```

- [ ] Animations use `transform` and `opacity` only
- [ ] No animating `width`, `height`, `top`, `left` (causes layout thrash)
- [ ] Respects `prefers-reduced-motion`
- [ ] Doherty threshold and feedback loop: every action is acknowledged within 400ms, and longer work shows progress
- [ ] Fitts: primary actions are large and within easy reach, 44px minimum
- [ ] Goal-gradient and peak-end: multi-step flows show progress, and the ending (success state) is designed, not left plain

---

## Phase 9 — Accessibility Quick Check

- [ ] Color is not the only way information is conveyed
- [ ] Form fields have visible labels (not placeholder-only)
- [ ] Focus states visible on interactive elements
- [ ] Interactive elements look interactive (affordance)
- [ ] No autoplay video/audio without user control
- [ ] Text over images has sufficient contrast background or overlay

---

## Phase 10 — Copy Quality

Even in design review, copy quality matters:

- [ ] Headlines are benefit-focused (not "Welcome to [Brand]")
- [ ] No lorem ipsum in any delivered mockup
- [ ] CTAs are specific ("Book a Free Call" not "Click Here")
- [ ] Microcopy written for every applicable UI state (the 10 in global CLAUDE.md): errors say what went wrong and how to fix it
- [ ] No all-caps body text (readability issue)
- [ ] Tone of copy matches brand voice

---

## Phase 11 — Review Report

Output in this format:

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
DESIGN REVIEW — [DESIGN_NAME]
Reviewed: [TODAY]
Stage: [Early concept / Near-final / Live]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🖼️ FIRST IMPRESSION
[Raw gut reaction — what works, what doesn't, in 3–5 sentences]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🔴 PRIORITY 1 — Fix before delivery
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Finding] — What's wrong: [specific] — Fix: [specific action]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🟡 PRIORITY 2 — Should fix if time allows
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Finding] — Fix: [action]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🔵 PRIORITY 3 — Nice to have
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Finding] — Fix: [action]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ WHAT'S WORKING WELL
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Specific things to keep / double down on]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SUMMARY
  Priority 1 (must fix): [N]
  Priority 2 (should fix): [N]
  Priority 3 (nice to have): [N]
  Overall: [Needs significant work / Good with fixes / Ready with tweaks / Ship it]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Quality Gates

- [ ] All phases 1–10 checked (or explicitly skipped with reason)
- [ ] Every Priority 1 finding has a specific fix instruction
- [ ] First impression documented BEFORE detailed analysis
- [ ] "What's working" section included (not only negatives)
- [ ] Review proportional to stage (early concept → less detail than near-final)

---

## Edge Cases

**No brand guide available:**
Review against universal design principles. Flag brand consistency as a
separate priority: "Establish brand guide before finalising this design."

**Screenshot only (no source file):**
Note limitations. Review what's visible. Flag: "Source file access recommended
for colour/font accuracy check."

**Client-provided design (reviewing someone else's work):**
Be constructive and specific. Never say "this is bad" — say "this doesn't work
because [reason] and here's what would work better: [alternative]."

**Framer site:**
Use Framer MCP to access the design directly if the site is in Framer.
Run mcp__framer__ tools to inspect component structure if needed.
