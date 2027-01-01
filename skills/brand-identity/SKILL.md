---
name: brand-identity
version: 2.1.0
description: |
  Build or audit a complete brand identity system for any client or project.
  Covers: discovery, positioning, naming, visual identity (colors, typography,
  logo direction), voice & tone, and outputs a populated brand.json + brand
  guidelines document. Works with design-agent to produce the full system.
  Triggers: "brand identity", "create brand", "build brand", "brand system",
  "brand guidelines", "rebrand", "visual identity", "brand discovery"
triggers:
  - brand identity
  - create brand
  - build brand
  - brand system
  - brand guidelines
  - rebrand
  - visual identity
  - brand discovery
  - brand audit
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - AskUserQuestion
---

# /brand-identity — Complete Brand System

> **STORIFY is a must here (2026-12-23).** Read `~/.claude/skills/storify/SKILL.md` and fill the story line first: Someone, Tension, Obstacle, Risk, Intervention, Future You. In this skill: discovery ends with the master story; naming, voice and visuals come from it.

Build a brand identity system from discovery to guidelines.
Works in two modes: **Build** (new brand from scratch) or **Audit** (review existing).

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
PROJECT_DIR=$(pwd)
BRAND_JSON="$PROJECT_DIR/.claude/brand.json"
BRAND_MD="$PROJECT_DIR/.claude/brand-guidelines.md"

echo "📁 Project: $PROJECT_DIR"
echo "🎨 brand.json: $([ -f "$BRAND_JSON" ] && echo "EXISTS — will update" || echo "MISSING — will create")"
echo "📅 Today: $TODAY"
```

---

## Phase 0 — Mode Detection

Check if project has an existing brand:

```bash
if [ -f "$BRAND_JSON" ]; then
  cat "$BRAND_JSON"
fi
```

Ask the owner:
> "Are we building from scratch or auditing / refreshing an existing brand?"
> Options: `Build from scratch` | `Audit existing` | `Refresh / update`

---

## Phase 1 — Brand Discovery

Ask all discovery questions in ONE call:

Questions to ask:
1. **What does the business do?** (one clear sentence)
2. **Who is the ideal customer?** (be specific: age, role, situation, goal)
3. **What problem does it solve?** (the pain before using this product)
4. **What are the top 3 competitors?** (direct or indirect)
5. **What makes this different?** (not "better quality" — what's structurally different)
6. **Choose 5 personality adjectives** (e.g. Bold, Warm, Precise, Playful, Trustworthy)
7. **What does the brand NOT want to be?** (just as important as what it IS)
8. **Any visual references?** (websites, brands, aesthetics they admire — even outside the industry)
9. **Primary market?** Options: `US/UK/AU/EU` | `India/South Asia` | `Global` | `Local / city-specific`

---

## Phase 2 — Strategic Foundation

Based on discovery answers, build the brand strategy layer:

### 2a — Brand Positioning Statement
```
For [specific audience],
[Brand name] is the [category]
that [key benefit / unique mechanism]
because [reason to believe].
```

Fill this template. It becomes the brand's north star.

### 2b — Competitive Differentiation Map

| Attribute | Competitor 1 | Competitor 2 | Competitor 3 | This Brand |
|---|---|---|---|---|
| Price point | ? | ? | ? | ? |
| Visual style | ? | ? | ? | ? |
| Tone of voice | ? | ? | ? | ? |
| Audience focus | ? | ? | ? | ? |
| Key differentiator | ? | ? | ? | **THIS** |

Identify the whitespace — what they're NOT and where this brand can own ground.

### 2c — Brand Personality Spectrum

Plot the brand on 5 spectrums:

```
Playful    ○ ○ ● ○ ○    Serious
Warm       ○ ○ ○ ● ○    Cool
Minimal    ○ ● ○ ○ ○    Expressive
Modern     ● ○ ○ ○ ○    Classic
Loud       ○ ○ ○ ● ○    Subtle
```

(Mark where THIS brand sits based on the adjectives from discovery Q5/Q7)

---

## The living brand file: base, volume, question, library (always)

Every brand built or audited here ends as one short file an AI and a person can both use (after Ramp and Paul Jun; full study: docs/growth/2026-12-30-ramp-breakdown.md in the your team repo):
1. **Base, never changes:** one typeface, one colour, one layout habit (plus the mark and the voice). Find it by laying the last ten pieces side by side; if nothing repeats, choose.
2. **Volume, 1 to 5:** list everything the brand makes, give each a loudness, and write what may change at that level (pictures, scale, crop, motion, humour). The base holds at every level. Sub-products may have their own character, signed by the parent.
3. **Question:** the one plain question the customer asks right before they need the brand, taken from real customer words, with the answer beside it. Without customer words, mark it as a working choice.
4. **Library:** three or more approved 10 out of 10 pieces, one line each on why it works. Better work replaces weaker examples.

Tests before delivery: cover the logo (it must still read as the brand); swap font and colour for plain ones (it should stop being the brand; if it does not, the base is too weak); lay ten pieces side by side (varied, clearly one family).
Finding the visual idea: start from the object the buyer looks at all day (Ramp made a finance conference out of spreadsheet cells).
Deliver it as a skill or prompt file with the brand kit, not only as a PDF. Never copy Ramp's look.

## Phase 3 — Visual Identity Direction

### 3a — Color Strategy

Never a generic palette (framework defaults, unbranded blue/purple) or a purple-to-blue gradient by default: see Visual Design Standards in global CLAUDE.md.

**Primary palette** (3-5 colors):

For each color, document:
```
Color:         [hex]
Name:          [brand-specific name, e.g. "Deep Plum"]
Role:          primary | secondary | accent | background | surface | text | muted
Psychology:    [what this color communicates]
Usage rule:    [when and where to use it]
```

**Color pairing guidance by personality:**

| Brand Personality | Strong Primary | Secondary | Accent | BG |
|---|---|---|---|---|
| Bold / Tech | Deep navy or black | White / off-white | Electric blue or violet | #080808–#111 |
| Warm / Human | Rich amber or terracotta | Cream | Warm coral | #FAF7F2 |
| Premium / Luxury | Black or deep forest | Gold or ivory | Champagne | #0A0A0A |
| Fresh / Health | Sage green or mint | White | Warm yellow | #F8FAF5 |
| Creative / Studio | Violet or deep teal | Off-white | Bright accent | #0F0F14 |
| Trust / Finance | Midnight blue | Light grey | Teal | #FAFAFA |

**Contrast check rule:**
- Text on background: minimum 4.5:1 (WCAG AA)
- Large text / headers: minimum 3:1
- Interactive states: always check both light and dark contexts

### 3b — Typography System

Don't default to Inter: choose a typeface for this brand's voice. If Inter is genuinely right, write down why.

**Heading font** (H1–H3):
- Personality match: [font name + why it fits]
- Weight: Bold or ExtraBold
- Pairing notes: [what body font works with it]

**Body font** (P, lists, UI text):
- Readability at 14–18px body size
- Should NOT compete with heading font
- Line-height: 1.5–1.75

**Mono / labels font** (code, tags, badges, captions):
- Default: JetBrains Mono (unless client has preference)

**Proven pairings by brand personality:**

| Personality | Heading | Body | Mono |
|---|---|---|---|
| Bold/Tech | Syne ExtraBold | Outfit | JetBrains Mono |
| Editorial/Premium | Playfair Display | Lora | Source Code Pro |
| Clean/Minimal | Inter | Inter | JetBrains Mono |
| Warm/Human | Nunito Bold | Nunito | JetBrains Mono |
| Creative | Space Grotesk | DM Sans | JetBrains Mono |
| Enterprise | Neue Haas Grotesk | Inter | Roboto Mono |

### 3c — Visual Style Direction

Before logo, name the design style(s) that fit this brand's personality and audience.
Use named styles — not vague adjectives. "Art Deco" communicates precisely. "Luxurious" does not.

**Map personality adjectives (from Phase 1 Q5) to visual direction:**

The table below shows well-known named styles as starting points — not a closed list.
Hybrid styles, unnamed aesthetics, and custom directions are all valid.
If the client provides a reference that doesn't fit a named category, reverse-engineer its visual principles
(color temperature, line quality, texture, type weight, spatial density) and define it in plain language.

| Brand personality | Example starting points |
|---|---|
| Premium / elite / high-end | Art Deco, Luxury Typography, Neoclassical, Filigree, Baroque — or any restrained high-craft direction |
| Calm / trustworthy / minimal | Japandi, Bauhaus, Wabi-Sabi, Utilitarian — or any clean structured direction |
| Warm / human / approachable | Art Nouveau, Bohemian, Farmhouse, Biomorphic — or any organic soft-edged direction |
| Bold / confident / powerful | Neo-Brutalism, Tenebrism, Gothic, Graffiti — or any high-contrast commanding direction |
| Playful / fun / friendly | Kawaii, Memphis, Pop Art, Anthropomorphic — or any expressive joyful direction |
| Modern / tech / forward | Glassmorphism, Bento Grid, Aurora, Cybercore — or any forward-facing digital direction |
| Nostalgic / heritage / authentic | Mid-Century Modern, Risograph, Victorian, Rubberhose — or any era-specific direction |
| Romantic / soft / feminine | Coquette, Ethereal, Art Nouveau, Shabby Chic — or any gentle intimate direction |
| Edgy / rebellious / alternative | Punk Grunge, Brutalism, Vaporwave, Cybercore — or any anti-establishment direction |
| Natural / organic / sustainable | Wabi-Sabi, Biomorphic, Art Nouveau, Bohemian — or any handmade, earth-grounded direction |

**Naive design** (character drawings, uneven ink outlines, flat instinctive colour, stickers) suits cafes, food, drink,
events and playful consumer brands, not health, finance or B2B. One drawing hand across every piece, a clear logo in the
fixed core, the drawings in the flexible layer.

Choose 1-2 primary style references or define your own. Document in brand.json under `"visual_style"`.
These become the brief for design-agent's execution work.

---

### 3d — Logo Direction

Propose 3 directions. For each:
- Style: Wordmark | Symbol + wordmark | Abstract mark | Monogram | Logotype
- Concept: [What the shape/form communicates]
- Execution note: [Specific creative direction for design-agent]

**Direction 1 — [Name]:**
> Style + concept + why it fits this brand

**Direction 2 — [Name]:**
> Alternative approach, different visual style

**Direction 3 — [Name]:**
> More experimental / distinctive option

Present all 3 to the owner. Ask which direction to develop.

### 3d — Visual Language Rules

Document:
- Photography style: [e.g. "Lifestyle, natural light, diverse subjects, never stock-photo-looking"]
- Illustration style: [e.g. "Geometric shapes only" or "None — photo-only brand"]
- Iconography: [e.g. "Lucide icons, 1.5px stroke weight, rounded caps"]
- Grid & spacing: [e.g. "8px base grid, generous whitespace"]
- Border radius: [e.g. "Fully rounded CTAs, 8px cards, sharp tables"]
- Shadow style: [e.g. "Subtle, single-direction, no heavy drop shadows"]

### 3e: Logo Usage Spec

Once a direction is chosen, write its usage rules into the guidelines:
- **Lockups:** horizontal (headers, documents), stacked (square spaces, avatars), symbol only (favicons, app icons), wordmark only (when the symbol is already on the page).
- **Colour versions:** full colour on light, reversed on dark and on the primary colour, one colour dark and one colour light for when colour is not possible. No gradients on the mark, no recolouring outside the palette.
- **Clear space:** at least the height of the symbol on every side.
- **Minimum size:** full logo 120px wide on screen, 35mm in print; symbol 24px (favicon), 32px in UI, 10mm in print.
- **Don'ts:** no stretching, rotating, outlines, effects, shadows, or busy photos behind it without a contrast panel.
- **Files:** SVG master plus PNG exports, named `logo-<lockup>-<colour>.<ext>`.
- **Co-branding:** partner logos sized by visual weight, not width, with a divider and equal clear space.

---

## Phase 4 — Voice & Tone System

### 4a — Voice DNA (3 words)

Three words that capture how the brand writes. Each word should be:
- A quality, not a platform (not "social media friendly")
- Specific enough to make decisions from

Examples:
- Direct. Human. Sharp.
- Warm. Precise. Unpretentious.
- Bold. Clear. Earnest.

### 4b — Tone Spectrum

Different contexts, different tone dialing:

| Context | Tone | Example |
|---|---|---|
| Hero headline | Bold, punchy | "Built to grow." |
| Feature description | Clear, benefit-focused | "Connect in seconds, not days." |
| Error message | Human, helpful | "Something went wrong. Refresh and try again." |
| Success state | Warm, celebratory | "You're all set. Here's what happens next." |
| Email subject line | Direct, specific | "Your invoice is ready — pay by Friday" |
| Social caption | Casual, sharp | "Most tools add noise. We cut it." |

### 4c — Writing Rules

**We say:**
- Short sentences. Maximum 20 words.
- Active voice. Always.
- Specific > vague. "3 seconds" not "fast"
- Benefits, not features. "More time for work" not "automated scheduling"

**We never say:**
- "Leverage" / "Synergy" / "Utilize" / "Solution"
- "We're excited to announce..."
- "Best-in-class" / "Industry-leading"
- Em-dash overuse (one per paragraph max)
- Exclamation marks in body copy

---

## Phase 5 — Messaging Architecture

### 5a — Core Messages

```
TAGLINE (3-7 words):
[ONE phrase that captures the brand essence]

ELEVATOR PITCH (one breath, ~25 words):
[Who we help] + [what we do] + [how it's different]

BRAND STORY (100 words):
[The problem that existed before → what we built → why it matters]
```

### 5b — Audience Messaging Map

| Audience Segment | Their Main Pain | Our Key Message | CTA |
|---|---|---|---|
| [Segment 1] | [Pain] | [Message] | [Action] |
| [Segment 2] | [Pain] | [Message] | [Action] |

---

## Phase 6 — Outputs

### 6a — Update brand.json

Write the fully populated `$FULL_PATH/.claude/brand.json`:

```json
{
  "project": "[PROJECT_SLUG]",
  "client": "[CLIENT_NAME]",
  "positioning": "[POSITIONING STATEMENT]",
  "tagline": "[TAGLINE]",
  "voice_dna": ["[WORD1]", "[WORD2]", "[WORD3]"],
  "colors": {
    "primary":    { "hex": "#000000", "name": "Name", "role": "primary" },
    "secondary":  { "hex": "#000000", "name": "Name", "role": "secondary" },
    "accent":     { "hex": "#000000", "name": "Name", "role": "accent" },
    "background": { "hex": "#000000", "name": "Name", "role": "background" },
    "surface":    { "hex": "#000000", "name": "Name", "role": "surface" },
    "text":       { "hex": "#000000", "name": "Name", "role": "text" },
    "muted":      { "hex": "#888888", "name": "Name", "role": "muted" }
  },
  "fonts": {
    "heading": { "name": "Syne", "weight": "800", "google": true },
    "body":    { "name": "Outfit", "weight": "400", "google": true },
    "mono":    { "name": "JetBrains Mono", "weight": "400", "google": true }
  },
  "logo": {
    "direction": "[CHOSEN_DIRECTION]",
    "svg": null,
    "png": null,
    "favicon": null
  },
  "photography": "[PHOTOGRAPHY STYLE]",
  "iconography": "[ICON LIBRARY + SPEC]",
  "spacing_base": 8,
  "border_radius": { "button": "9999px", "card": "8px", "input": "6px" },
  "updated": "[TODAY]"
}
```

### 6b — Brand Guidelines Doc

Write `$FULL_PATH/.claude/brand-guidelines.md`:

Use the structure:
1. Brand overview (positioning + personality)
2. Color system (swatches + usage rules)
3. Typography (scale + pairing + usage rules)
4. Logo usage (directions + clear space + don'ts)
5. Voice & tone (DNA + examples + rules)
6. Visual language (photography + illustration + icons)
7. Identity deliverables list (when the client needs more than digital), picked from: business card (85x55mm or 3.5x2in), letterhead (A4 or Letter), envelope (DL, C4, C5), email signature (HTML, 600px max), social avatars (symbol) and covers, signage and wayfinding, apparel (embroidered left chest), vehicle livery, event booth, merchandise. Mockups come from real photos or ChatGPT per our visuals rule; code only composites, never redraws the logo.

---

## Phase 7 — Handoff Summary

```
🎨 BRAND SYSTEM COMPLETE: [PROJECT_NAME]

POSITIONING
  "[POSITIONING STATEMENT]"

TAGLINE
  "[TAGLINE]"

VOICE DNA
  [WORD1] · [WORD2] · [WORD3]

COLORS
  Primary:    [COLOR NAME] [HEX]
  Secondary:  [COLOR NAME] [HEX]
  Accent:     [COLOR NAME] [HEX]
  Background: [COLOR NAME] [HEX]

TYPOGRAPHY
  Heading:    [FONT NAME]
  Body:       [FONT NAME]
  Mono:       JetBrains Mono

LOGO
  Chosen direction: [NAME]
  Status: Brief sent to design-agent

DELIVERABLES
  ✅ brand.json updated
  ✅ brand-guidelines.md created

⏭️  Next: design-agent builds logo files + full style guide
```

---

## Assets and Audits

**Asset naming:** `{type}_{campaign}_{description}_{YYYYMMDD}_{variant}.{ext}`, all kebab-case, `evergreen` when there is no campaign. Example: `banner_spring-launch_hero_20261220_16x9.png`. Keep one folder per type (logo, banner, social, docs) and an `archive/` for old versions; never delete approved history.

**Approval check before any asset ships:** right logo lockup and clear space, palette colours only, brand fonts and weights, imagery matches the visual language, text contrast 4.5:1, alt text written, copy in the brand voice with no dashes, correct size and format for the platform, rights cleared for every image and font.

**Consistency audit (Audit mode):** cover the logo and check the piece still reads as the brand, then go channel by channel: website, social profiles and covers, email templates and signatures, decks and one pagers, print. Log each miss as issue, place, fix. Suggested rhythm: website monthly, social, email and sales material quarterly, full audit yearly.

---

## Quality Gates

- [ ] Positioning statement has all 4 components (audience, category, benefit, RTB)
- [ ] Color palette passes 4.5:1 contrast check for primary text
- [ ] At least 3 palette colors defined (primary + secondary + background minimum)
- [ ] Typography: heading + body both defined, not the same font family
- [ ] Voice DNA: 3 words chosen, DO NOT say list written
- [ ] brand.json written and valid JSON
- [ ] brand-guidelines.md created
- [ ] Logo direction chosen (not "TBD")
- [ ] Logo usage spec written (lockups, colour versions, clear space, minimum sizes, don'ts)

---

## Edge Cases

**Client has partial brand (logo, no system):**
Start from Phase 3 only. Extract colors from logo. Build around what exists.
Document in brand.json: `"logo_provided": true`.

**Rebrand request:**
Document the old brand first. Show side-by-side comparison in guidelines.
Articulate what changed and why in the brand story.

**the owner is building own internal product:**
Use your team brand values as baseline. Adapt for the new product's personality.

**No references given:**
Use the personality adjectives (Q5) and competitor analysis (Q3/Q4) to derive direction.
Propose 2 options and ask the owner to pick before proceeding with full system.

*(Adapted in part from nextlevelbuilder/ui-ux-pro-max-skill, MIT.)*
