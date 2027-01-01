---
name: design-system
version: 1.1.0
description: |
  Create or update a project design system. Produces a DESIGN.md file documenting
  colours, typography, spacing, component patterns, and design principles.
  Uses brand.json if present, or interviews the owner. Has a taste profile — opinionated
  about what good design looks like. Can generate visual mockups via Canva MCP.
  Triggers: "design system", "create design system", "document the design", "design tokens"
triggers:
  - design system
  - create design system
  - document the design
  - design tokens
  - setup design system
  - design foundations
  - brand to design system
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - Glob
  - Grep
  - AskUserQuestion
  - mcp__90bc175d-eb6b-4df5-af2f-5fee31b878c3__list-brand-kits
  - mcp__90bc175d-eb6b-4df5-af2f-5fee31b878c3__create-design-from-brand-template
  - mcp__90bc175d-eb6b-4df5-af2f-5fee31b878c3__generate-design
  - mcp__90bc175d-eb6b-4df5-af2f-5fee31b878c3__get-design
---

# /design-system — Project Design System

Codify the visual language. Every design decision documented. No more guessing.

## When to Run

- At project kickoff (before any UI code)
- When a project has inconsistent design (audit + codify)
- When onboarding a new designer or developer to the visual language

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
PROJECT=$(basename "$(pwd)")
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎨 DESIGN SYSTEM — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Project: $PROJECT"

# Check for existing design assets
ls brand.json 2>/dev/null && echo "brand.json: found" || echo "brand.json: not found"
ls DESIGN.md 2>/dev/null && echo "DESIGN.md: found (will update)" || echo "DESIGN.md: not found (will create)"
cat tailwind.config.ts 2>/dev/null | head -30
```

---

## Phase 1 — Source the Brand

**If brand.json exists:** Read it fully. Extract colours, fonts, logo, tone.

**If no brand.json:** Interview the owner:
1. **Colours:** Primary, secondary, background, text, error, success colours — provide hex codes
2. **Typography:** Heading font, body font, mono font — Google Fonts or system?
3. **Personality:** Options: `Minimal / Corporate` | `Bold / Energetic` | `Warm / Approachable` | `Technical / Precise`
4. **Spacing scale:** Options: `4px base (tight)` | `8px base (standard)` | `Custom`
5. **Border radius:** Options: `Sharp (0px)` | `Subtle (4px)` | `Rounded (8px)` | `Pill (full)`

---

## Phase 2 — Design Taste Profile

Apply these opinions when building the system. These are non-negotiable defaults:

**Good design is:**
- Consistent (same patterns everywhere)
- Breathable (generous whitespace)
- Purposeful (every element has a job)
- Accessible (readable contrast, reachable targets)
- Restrained (fewer colours = stronger hierarchy)

**Common mistakes to prevent:**
- Too many typefaces (max 2: heading + body)
- Too many colours (max 5 + shades)
- Inconsistent spacing (always use a scale, never magic numbers)
- Tiny tap targets (<44px on mobile)
- Text contrast below WCAG AA (4.5:1 for body text)

---

## Phase 3 — Build the Design System

### Colour System

Check every token against the global Visual Design Standards: no default palette, no purple-to-blue gradient, a restrained radius scale (not everything rounded or pill-shaped), and a shadow scale used sparingly.

Define semantic colour roles (not just hex values):

```
Palette:
  Brand Primary:    #[hex] — main CTAs, links, active states
  Brand Secondary:  #[hex] — supporting elements, hover states
  Background:       #[hex] — page/canvas background
  Surface:          #[hex] — cards, modals, panels
  Text Primary:     #[hex] — headings, important text
  Text Secondary:   #[hex] — body, descriptions
  Text Muted:       #[hex] — captions, placeholders
  Border:           #[hex] — dividers, input borders
  Success:          #[hex] — positive states, confirmations
  Warning:          #[hex] — caution states
  Error:            #[hex] — errors, destructive actions
  
Tailwind CSS (tailwind.config.ts):
  primary: '[hex]'
  secondary: '[hex]'
  [etc]
```

### Typography System

```
Heading font: [font name] — [weights used]
Body font:    [font name] — [weights used]
Mono font:    [font name or "JetBrains Mono"]

Scale (Tailwind):
  text-xs:   12px — captions, labels
  text-sm:   14px — secondary text
  text-base: 16px — body text (MINIMUM on mobile due to iOS zoom)
  text-lg:   18px — large body, featured text
  text-xl:   20px — section headings
  text-2xl:  24px — page subheadings
  text-3xl:  30px — page headings
  text-4xl+  — hero headings only
```

### Spacing System

```
Base unit: 4px (multiply for consistent spacing)
Scale: 4, 8, 12, 16, 20, 24, 32, 40, 48, 64, 80, 96, 128

Tailwind spacing reference:
  p-1  = 4px    p-2  = 8px    p-3  = 12px   p-4  = 16px
  p-5  = 20px   p-6  = 24px   p-8  = 32px   p-10 = 40px
```

### Component Patterns

Document each core component:
- Buttons (primary / secondary / destructive / ghost)
- Inputs (default / focus / error / disabled states)
- Cards (default / interactive / highlighted)
- Modals / Sheets
- Navigation (desktop / mobile)
- Forms (layout, labels, validation)
- Data and AI screens, when the project has them (2026-12-13): chart tokens `chart-1` to `chart-5` (validated with the dataviz skill), stat tile, delta chip, table, and the AI at work set (composer working state, thinking, step progress, tool log, limits meter); see `/dashboard-ui`

Colour and type rules for dashboards and AI products: semantic tokens only (text, surface, border, chart, accent) so
dark mode is a token swap, and composite type styles (size, weight, line height, tracking in one class). Write an agent
rules block into the project's AGENTS.md or CLAUDE.md (components first, install before writing a lookalike, tokens
only, type scale only, focus ring recipe) so AI written screens stay on the system; BoardUI's AGENTS.md is the model.

### Token layers (primitive, semantic, component)

Write tokens in three layers so a theme or dark mode is a swap, not a rewrite:

```css
/* Primitive: raw values, change rarely */
--red-500: #FF3300;
/* Semantic: meaning, swapped per theme */
--color-primary: var(--red-500);
--color-on-primary: #FFFFFF;
/* Component: only where a component needs its own knob */
--button-bg: var(--color-primary);
```

- Components read semantic or component tokens, never primitives and never raw hex.
- Categories to cover: color, space, font-size, radius, shadow, duration.
- Dark mode changes the semantic layer only.
- Fast start: `/ui-ux-pro-max` can print a token file with `--design-system --tokens css` or `--tokens dtcg` (W3C JSON). Replace its colours and fonts with brand.json values before use.
- On Tailwind v4 projects, put the semantic tokens in the CSS `@theme` block; on v3, map them in `tailwind.config.ts` (Phase 5). shadcn/ui reads the same names (`--background`, `--foreground`, `--primary`, `--ring`, `--radius`), so keep them aligned.
- Check for leaks before handoff: search components for raw hex (`grep -rnE "#[0-9a-fA-F]{6}" src/components`) and move hits onto tokens.

### Component state spec

For each core component, fill one table so every state is designed, not guessed:

| Property | Default | Hover | Active | Focus | Disabled | Loading | Error |
|----------|---------|-------|--------|-------|----------|---------|-------|
| Background | | | | | | | |
| Text | | | | | | | |
| Border | | | | | | | |
| Shadow | | | | | | | |

House defaults (override per brand):
- Transitions: colour and background 150ms, transform and shadow 200ms ease-out.
- Focus ring: 2px ring, 2px offset, ring colour from `--color-ring`, offset colour from the background. Never removed without a replacement.
- Disabled: lower emphasis, `cursor: not-allowed`, no action, and the native `disabled` attribute so screen readers know.
- Loading: spinner replaces the icon or sits centred in buttons, trailing in inputs; keep the width so nothing shifts.
- Error: border and helper text in the error token, message next to the field, linked with `aria-describedby`.
- Sizes: define sm, md, lg once; touch targets stay 44px minimum at every size.

---

## Phase 4 — Write DESIGN.md

Save to the project root: `DESIGN.md`

```markdown
# Design System — [PROJECT_NAME]
Created: [TODAY]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

## Personality
[Brief description of the visual personality and tone]

## Colour System
[Full colour table with roles]

## Typography
[Font stack + scale]

## Spacing
[Scale documentation]

## Components
[Each component documented]

## Rules
[Design rules that must not be broken — e.g., "All forms must have visible labels"]

## Don'ts
[Anti-patterns explicitly forbidden]
```

---

## Phase 5 — Update Tailwind Config

Update `tailwind.config.ts` with the colour system:

```typescript
// tailwind.config.ts
import type { Config } from "tailwindcss";

const config: Config = {
  theme: {
    extend: {
      colors: {
        primary: "[hex]",
        secondary: "[hex]",
        // ... full palette
      },
      fontFamily: {
        heading: ["[Font]", "sans-serif"],
        body: ["[Font]", "sans-serif"],
        mono: ["JetBrains Mono", "monospace"],
      },
    },
  },
};

export default config;
```

---

## Quality Gates

- [ ] All semantic colour roles defined (not just aesthetics)
- [ ] Typography scale documented
- [ ] Spacing scale documented
- [ ] Core components documented
- [ ] DESIGN.md saved to project root
- [ ] tailwind.config.ts updated
- [ ] Mobile standards from CLAUDE.md applied (16px minimum font for iOS)
- [ ] Tokens split into primitive, semantic and component layers; no raw hex in components
- [ ] Every core component has its state spec filled (hover, active, focus, disabled, loading, error)

*(Adapted in part from nextlevelbuilder/ui-ux-pro-max-skill, MIT.)*
