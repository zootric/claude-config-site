---
name: slides
version: 1.0.0
type: skill
description: |
  Plan and build persuasive HTML slide decks (pitch decks, sales decks, product demos, case studies, QBRs, talks,
  workshops): pick a proven deck structure with an emotion arc, write each slide with a copy formula, choose a layout
  per slide goal, build one self-contained HTML file on design tokens from the project's .claude/brand.json, with
  keyboard navigation and real charts. Triggers: "slides", "slide deck", "pitch deck", "presentation", "HTML deck",
  "sales deck", "investor deck", "keynote", "webinar slides".
triggers:
  - slides
  - slide deck
  - pitch deck
  - presentation
  - html deck
  - sales deck
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - Glob
  - Grep
  - AskUserQuestion
source: https://github.com/nextlevelbuilder/ui-ux-pro-max-skill
license: MIT
modified: identity and platform names removed; see the source link
---

# Slides

> **STORIFY is a must here (2026-12-23).** Read `~/.claude/skills/storify/SKILL.md` and fill the story line first: Someone, Tension, Obstacle, Risk, Intervention, Future You. In this skill: pitch and sales decks follow the six beats in order.

Strategic HTML decks: the story first, then the slide, then the look.

## Which tool for which deck

| Need | Use |
|------|-----|
| your team document or deck in our admin | Studio, per `/your-team-brand` and `docs/brand/document-styles/` (never a one-off file) |
| your team pitch page or deck as an artifact | this skill, styled per `/your-team-brand` |
| A client deck in HTML | this skill, styled from the client's `.claude/brand.json` |
| An editable PowerPoint file | the `pptx` skill, using the story and copy from this skill |
| A Figma Slides file | the Figma `figma-use-slides` skill |

## your team rules first

- **Brand:** colours, fonts, logo and tone come from `.claude/brand.json`. Every colour and font in the deck is a
  CSS variable from that file; no raw hex in slide markup.
- **Anti-slop:** the Visual Design Standards in global CLAUDE.md apply. No gradient text on titles or numbers, no
  purple-blue gradients, no glow, no glass cards, no pill buttons everywhere. Upstream slide kits use gradient
  numbers and glow treatments; we do not.
- **Rich, not decorated:** decks get real pictures, the brand's own gradients only behind a single statement or cover,
  and real charts. Images are real photos or made in ChatGPT; code never redraws a logo.
- **Copy:** real content only. No invented traction, logos, quotes or prices; mark gaps as questions for the owner,
  never as placeholder text in the final file. No em or en dashes.

## Workflow

### 1. Brief

Ask only what is missing: goal (raise, sell, update, teach, prove), audience, length or time slot, key facts and
numbers that are true, brand source, and output (HTML, PDF, pptx).

### 2. Pick a structure

| Goal | Structure | Slides | Emotion arc |
|------|-----------|--------|-------------|
| Raise a seed round | YC seed | 10 to 12 | curiosity, frustration, hope, confidence, trust, urgency |
| Pitch in 20 minutes | Kawasaki 10/20/30 | 10 | same as above, tighter |
| Raise Series A | Series A | 12 to 15 | adds metrics depth and use of funds |
| Close a deal | Sales pitch | 7 to 10 | connection, frustration, fear, hope, trust, confidence, urgency |
| Show the product | Product demo | 5 to 8 | curiosity, frustration, hope, confidence, urgency |
| Prove value | Case study | 8 to 12 | context, struggle, turn, result, invitation |
| Quick persuasion | Problem, solution, benefit | 3 to 5 | frustration, hope, confidence |
| Update leadership | QBR / board | 10 to 20 | facts first, then decisions needed |
| Align a team | All-hands | 8 to 12 | pride, clarity, focus |
| Teach | Workshop / talk | 15 to 40 | sparkline (below) |
| Decide internally | Competitive analysis | 6 to 10 | neutral, evidence led |
| Generate leads | Webinar | 20 to 30 | teach, then offer |

Common sequences:
- **YC seed:** title and hook, problem, solution, traction, market, product, business model, team, financials, the ask.
- **Sales pitch:** personal hook, their problem, cost of doing nothing, solution, proof, differentiators, pricing or
  return, objections answered, next step.
- **Product demo:** hook and problem, solution overview, product in use, key features, benefits and pricing, next step.

**Sparkline (Nancy Duarte):** alternate "what is" (today's pain) and "what could be" (the better future), ending on
the new normal. Put a pattern break (a full-bleed image, a single big number, a silent statement slide) near the
1/3 and 2/3 marks to lift attention.

### 3. Write each slide with a formula

| Slide | Formula | Shape |
|-------|---------|-------|
| Hook / title | AIDA or bold claim | "[Bold, specific statement]." |
| Problem | PAS | "[Pain]? Every [period], [consequence]." |
| Cost or risk | Cost of inaction | "Without [fix], you lose [amount] every [period]." |
| Solution | Before, after, bridge | "[Before]. [After]. [Product] is the bridge." |
| Features | FAB | "[Feature] lets you [advantage], so you [benefit]." |
| Traction / proof | Proof stack | real numbers, real names, sources |
| Pricing | Value stack | what they get, then the price |
| Close | AIDA + next step | one clear action with a date |

Headline patterns: "Stop [bad thing]", "Get [result] in [time]", "From [pain] to [benefit]", "[Old way] is over.
Meet [new way]." One idea per slide; the headline says the conclusion, not the topic ("Churn fell 40% after
onboarding changed", not "Churn").

### 4. Choose a layout per slide

| Goal | Layout |
|------|--------|
| Open | Title slide, centred or left-aligned statement |
| Pain | Problem statement, short lines or one image |
| Solution | Product hero, screenshot with context |
| Capabilities | Feature grid, 3 to 6 items |
| KPIs | Metrics row, 3 to 4 numbers with labels and period |
| One huge fact | Big number hero |
| Options | Comparison table or two-column split |
| Sequence | Timeline |
| People | Team grid with roles |
| Proof | Quote with name, role, company (real only) |
| Price | Pricing cards, recommended tier marked |
| Close | Call to action with the one next step |

Layout rules: 16:9 stage, content inside a safe area (about 60px padding at 1920 wide), one focal point per slide,
type from the brand scale (title 56 to 80px, body 24px minimum at 1920 wide), 4.5:1 contrast, client logos in one
colour, screenshots framed simply. Charts follow the `dataviz` skill (one question per chart, labelled directly,
brand chart tokens).

### 5. Build

Use `references/html-template.md`: one self-contained HTML file, tokens at the top, keyboard and click navigation,
progress bar, slide counter, reduced motion respected, print stylesheet so "Save as PDF" gives one slide per page.
Chart.js is fine for charts; load it only when the deck has a chart. Run it in Chrome and click through every slide.

### 6. Check and deliver

- [ ] Structure matches the goal; every slide has one idea and a conclusion headline
- [ ] All facts, numbers, names and quotes are real and sourced
- [ ] Brand tokens only, no raw hex in slides, brand fonts loaded
- [ ] No anti-slop treatment (gradient text, glow, glass, purple-blue)
- [ ] Keyboard (arrows, space, Home, End) and click navigation work; focus visible
- [ ] Readable at 1280x720 and on a phone; prints one slide per page
- [ ] No dashes, no placeholder text

*(Adapted in part from nextlevelbuilder/ui-ux-pro-max-skill, MIT.)*


---

## Source, licence and changes

Original: https://github.com/nextlevelbuilder/ui-ux-pro-max-skill
Licence: MIT

**This copy has been modified from the original.** Identity, client and project
names, email addresses, machine paths and platform names were removed or replaced
with the role they play, and house rules may have been added to the method over time.
For the canonical version, use the link above.

The full licence text ships as `LICENSES/MIT.txt` in the repository this file was
published in.
