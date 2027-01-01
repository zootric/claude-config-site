---
name: design-html
version: 1.0.0
description: |
  Generate production-quality static HTML/CSS designs. Beautiful, standalone HTML
  files that run in any browser without build tools. Use for landing page mockups,
  email templates, client presentations, and static sites.
  Inspired by the Pretext aesthetic: beautiful defaults, no framework dependency.
  Triggers: "design html", "static html", "html mockup", "html design", "html page"
triggers:
  - design html
  - static html
  - html mockup
  - html design
  - html page
  - create html file
  - landing page html
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - AskUserQuestion
  - mcp__Claude_Preview__preview_start
  - mcp__Claude_Preview__preview_screenshot
  - mcp__Claude_Preview__preview_stop
---

# /design-html — Production HTML Design

Beautiful, standalone HTML that works everywhere without a build step.

## When to Run

- Rapid landing page mockups for client review
- Email templates
- Static client presentations
- Simple marketing pages that don't need Next.js

---

## Preamble

```bash
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🖥️  DESIGN HTML — $(date +%Y-%m-%d)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Read project brand if available
cat brand.json 2>/dev/null | head -30
cat DESIGN.md 2>/dev/null | head -20
```

---

## Phase 1 — Brief

Ask the owner:
1. **What type of page?** Options: `Landing page` | `Email template` | `Presentation slide` | `Dashboard mockup` | `Custom`
2. **Brand to use?** Options: `your team brand` | `Client brand (from CLAUDE.md)` | `Describe it`
3. **Sections needed?** (e.g., hero, features, testimonials, CTA, footer)
4. **Tone?** Options: `Minimal / Clean` | `Bold / High-contrast` | `Warm / Approachable`

---

## Phase 2 — Design Principles for HTML

Apply these defaults to every HTML design:

**Typography:**
- System font stack or Google Font via CDN
- Max 2 typefaces
- Fluid type: `clamp(1rem, 2.5vw, 1.5rem)` for responsive headings

**Layout:**
- CSS Grid for page layout
- Max-width container: 1200px, centered
- Section padding: 80px top/bottom on desktop, 48px on mobile

**Colour:**
- Start with white background, dark text
- One strong brand colour for CTAs
- Neutral greys for supporting elements

**Spacing:**
- 8px base unit
- Never use magic numbers — always multiples of 8

**Mobile:**
- All layouts responsive (single column on <768px)
- Font minimum 16px on mobile
- Touch targets minimum 44px

---

## Phase 3 — Generate HTML

Write a complete, self-contained HTML file:

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>[Page Title]</title>
  <style>
    /* CSS reset */
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
    
    /* Design tokens */
    :root {
      --color-primary: [hex];
      --color-text: [hex];
      --color-bg: [hex];
      --font-heading: [font];
      --font-body: [font];
      --spacing-base: 8px;
      --radius: [px];
      --max-width: 1200px;
    }
    
    /* Base styles */
    body {
      font-family: var(--font-body);
      color: var(--color-text);
      background: var(--color-bg);
      line-height: 1.6;
    }
    
    /* Container */
    .container {
      max-width: var(--max-width);
      margin: 0 auto;
      padding: 0 24px;
    }
    
    /* [All section styles] */
    
    /* Responsive */
    @media (max-width: 768px) {
      /* Mobile overrides */
      /* Minimum 16px font size on all inputs */
      input, textarea, select { font-size: 16px !important; }
    }
  </style>
</head>
<body>
  <!-- [Full page content] -->
</body>
</html>
```

---

## Phase 4 — Preview

If Claude Preview MCP is available:
```
preview_start → open the HTML file
preview_screenshot → capture how it looks
preview_stop
```

If not available: Save the file and tell the owner: "Open [filename] in your browser to preview."

---

## Phase 5 — Iterate

Ask the owner for feedback. Apply changes immediately. Re-preview.

Common iterations:
- "Make the hero bigger" → increase padding + font size
- "Change the colour" → update CSS variables
- "Add a section" → add new HTML section + styles
- "Mobile looks broken" → fix responsive CSS

---

## Quality Gates

- [ ] Single-file HTML (no external dependencies except fonts/CDN)
- [ ] Works in Chrome, Safari, Firefox
- [ ] Responsive on mobile (375px)
- [ ] All images have alt text
- [ ] Minimum 16px font on mobile inputs
- [ ] Contrast passes WCAG AA
