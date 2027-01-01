---
name: design-explore
version: 1.0.0
description: |
  Visual design exploration. Generate multiple distinct design directions for
  a component, page, or brand identity. Spawns parallel sub-agents to produce
  3-5 different design directions simultaneously, then presents them for comparison.
  Use when you need to explore the design space before committing to a direction.
  Triggers: "explore design", "design options", "show me options", "design shotgun"
triggers:
  - explore design
  - design options
  - show me options
  - design shotgun
  - design directions
  - multiple design concepts
  - give me variations
allowed-tools:
  - Read
  - Write
  - AskUserQuestion
  - Agent
  - mcp__90bc175d-eb6b-4df5-af2f-5fee31b878c3__generate-design
  - mcp__90bc175d-eb6b-4df5-af2f-5fee31b878c3__get-design-thumbnail
  - mcp__90bc175d-eb6b-4df5-af2f-5fee31b878c3__list-brand-kits
---

# /design-explore — Parallel Design Direction Exploration

Generate 3-5 distinct design directions at once. Compare. Choose.

## When to Run

- Exploring visual identity for a new project
- Unstuck on a component design decision
- When the client wants to see options before committing
- Early in a project before the design system is locked

---

## Preamble

```bash
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎨 DESIGN EXPLORE — $(date +%Y-%m-%d)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
cat brand.json 2>/dev/null | head -20
cat DESIGN.md 2>/dev/null | head -10
```

---

## Phase 1 — Brief

Ask the owner:
1. **What to design?** (e.g., "hero section", "pricing page", "logo mark", "dashboard layout")
2. **How many directions?** Options: `3 (fast)` | `5 (thorough)` | `2 (quick comparison)`
3. **Constraints?** (e.g., "must use our brand colours", "no gradients", "feels like Apple")
4. **Reference?** (any brands or designs to draw inspiration from — or explicitly avoid)

---

## Phase 2 — Define Direction Archetypes

For each direction, assign a distinct visual personality with a precise name.
Avoid vague labels like "clean" or "modern" — name the aesthetic so the output is intentional and deliberate.

You are not limited to named styles. Clients bring references, hybrid aesthetics, and directions
that don't fit a single label — that's fine. Reverse-engineer the visual principles at work
(line quality, texture, color temperature, type weight, spatial density) and name it yourself.
"Brutalist editorial with warm ink textures" is a valid direction.

**Default 3-direction framework — emotionally distinct, never similar:**
- **Direction A — Restrained/Premium:** e.g. Bauhaus, Japandi, Neoclassical, Luxury Typography, or any minimal/elevated aesthetic
- **Direction B — Bold/Distinctive:** e.g. Neo-Brutalism, Art Deco, Tenebrism, Memphis, or any high-contrast/commanding aesthetic
- **Direction C — Warm/Human:** e.g. Art Nouveau, Bohemian, Farmhouse, Biomorphic, or any approachable/organic aesthetic

**For 5 directions, add two more that are emotionally distinct from the first three:**
- **Direction D:** Something technical, digital, or future-forward — named and reasoned
- **Direction E:** Something unexpected or experimental — the option that challenges assumptions

**Core selection principle — applies to any style, named or unnamed:**
Ask: what emotion does this visual language trigger, and does that match what this audience needs to feel?

| Desired emotion | Examples (not exhaustive — use judgment) |
|---|---|
| Premium / elite | Art Deco, Luxury Typography, Neoclassical, Filigree, or custom elevated aesthetic |
| Calm / trustworthy | Japandi, Bauhaus, Wabi-Sabi, Light Academia, or any restrained minimal direction |
| Warm / approachable | Farmhouse, Bohemian, Art Nouveau, Shabby Chic, or any organic human-feeling aesthetic |
| Bold / powerful | Brutalism, Neo-Brutalism, Tenebrism, Gothic, or any high-contrast commanding direction |
| Futuristic / tech | Glassmorphism, Bento Grid, Aurora, Cybercore, or any forward-looking digital aesthetic. ⚠ Glass, bento and aurora are also the default AI-built look (global Visual Design Standards): offer them only with a brand-specific reason, never as the safe pick |
| Nostalgic / retro | Synthwave, Vaporwave, Mid-Century Modern, Y2K, or any era-specific reference |
| Playful / fun | Kawaii, Memphis, Pop Art, Rubberhose, or any expressive joyful direction |
| Romantic / soft | Coquette, Ethereal, Romantasy, Aurora, or any gentle intimate aesthetic |

---

## Phase 3 — Generate Directions in Parallel

Spawn a sub-agent for each direction:

```
Agent(
  description: "Design Direction A — Minimal",
  prompt: "
    Generate a [WHAT TO DESIGN] in a minimal/refined style.
    Brand context: [BRAND INFO]
    Constraints: [CONSTRAINTS]
    
    Produce:
    1. A complete HTML/CSS mockup for this design direction
    2. A palette (5 colours max)
    3. Typography choices
    4. 3 words that describe this direction
    
    Name this direction 'Minimal'.
    Save to: [project-path]/.claude/design-explore/direction-a-minimal.html
  "
)
```

Run all sub-agents in parallel (include all in the same Agent tool call).

---

## Phase 4 — Present Comparison

After all agents complete:

```
DESIGN EXPLORATION COMPLETE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[N] directions generated

DIRECTION A — MINIMAL
  Palette: [colours]
  Type: [fonts]
  Feel: [3 words]
  File: .claude/design-explore/direction-a-minimal.html

DIRECTION B — BOLD
  Palette: [colours]
  Type: [fonts]
  Feel: [3 words]
  File: .claude/design-explore/direction-b-bold.html

[etc]

To preview: open each .html file in Chrome
To proceed: tell me which direction to develop further
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Taste: the market can overrule our pick (always)

Our favourite direction is a guess. When the work is public facing (posts, ads, launch pieces), recommend testing two or three of the directions in the real channel before locking one, and pick the keeper by the response (saves, shares, follows, replies, conversions), not by preference. Directions stay inside the fixed brand core; everything else may move. Source: @notmad42 reel and Naval on taste, 2026-12-20.

## Phase 5 — Develop Chosen Direction

When the owner picks a direction:
- Develop it further into a full design spec
- Write its hero as a three layer stack (base: subject and ground; layer 2: colour or air; layer 3: one memorable motion, weather or mood turn), each a name plus keywords, and show it after layer 2 and after layer 3 (see /design-resources, Picking by aesthetic)
- Name its entrance (ONE of: expanding frame, shrinking hero, minimal wipe, bold type reveal, shape masked video, logo dock, circular reveal) and describe its beats as a short storyboard of three to four stills, so the owner approves how the first second plays before any motion is built (see /design-resources, "Any hero, how it arrives")
- Run /design-system to codify it into DESIGN.md
- Apply it to the project's tailwind.config.ts

---

## Edge Cases

**"I like parts of A and B":** Note which elements from each. Produce a Direction F hybrid that combines them.

**Client wants to see it:** Export the HTML files. They open in any browser — no dev environment needed.
