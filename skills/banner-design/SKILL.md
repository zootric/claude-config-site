---
name: banner-design
version: 1.0.0
type: skill
description: |
  Design static banners and social images in HTML/CSS and export exact-size PNGs: social covers and headers,
  social post images, display ads, website hero and section banners, email headers, YouTube thumbnails and print
  banners. Brand from the project's .claude/brand.json, 2 to 3 art directions, safe zones, one CTA, headless Chrome
  export. Triggers: "banner", "cover image", "header image", "LinkedIn banner", "YouTube channel art", "display ad",
  "ad banner", "social image", "thumbnail", "hero banner", "email header", "roll-up banner".
triggers:
  - banner
  - cover image
  - header image
  - display ad
  - social image
  - thumbnail
  - hero banner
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

# Banner Design

Static banners and social images, built in HTML/CSS and exported to exact-size PNG. Not for video or reels
(`/motion-design-videos`, `/brand-film`), whole websites (`/landing-page-design`) or print production files beyond the
specs below.

## your team rules first

- **Brand:** read `.claude/brand.json` of the project first. Its colours, fonts, logo and tone win. Never invent brand
  rules. For your team itself, also read `/your-team-brand`.
- **Anti-slop:** the Visual Design Standards in global CLAUDE.md apply. Glassmorphism, neon glow, purple-blue
  gradients, gradient text and floating 3D shapes are never a default direction, even though they appear in the style
  list below. Use one only when the brand calls for it, and write down why.
- **Images:** real photos or images made in ChatGPT (our visuals rule). Code composites type, layout and supplied
  images; it never redraws or warps a logo. Image prompts carry no text, so copy stays live HTML.
- **Copy:** short, specific, in the brand voice. No em or en dashes. No invented stats, reviews or prices.
- **Approval:** show the options and wait for a pick before making size variants.

## Workflow

### 1. Brief (ask only what is missing)

1. Purpose: social cover, post image, ad, website hero, email header, print, other
2. Platform and size (see the table below or `references/banner-sizes-and-styles.md`)
3. Content: headline, supporting line, CTA, logo placement
4. Brand source: brand.json path, logo files, images to use
5. Direction preference, if any
6. How many options (default 3)

### 2. Art direction

Read `references/banner-sizes-and-styles.md` for the size, safe zone and style list. Pick 2 to 3 directions that
differ in a real way (type-led, photo-led, graphic-led) and say in one line how each serves the purpose. Pull
references from `/design-resources` when useful.

### 3. Build each option in HTML/CSS

- Exact pixel size as the page and the `body`, no scroll.
- Critical content inside the central 70 to 80 percent; nothing important within 50 to 100px of the edge.
- 3 zones: logo or value line at top, message and visual in the middle, CTA at the bottom (bottom right reads last).
- At most 2 typefaces (the brand's), headline 32px or more, body 16px or more on screen sizes. On 1080px social
  images: headline 48px, sub 32px, body 24px, caption 18px, CTA 28px minimum.
- One CTA with an action verb. Text contrast 4.5:1 or better.
- Ads: keep text under about 20 percent of the area. Social covers: about 60 image, 40 text.
- Load brand fonts locally (`@font-face` from the project assets), not from a CDN, so exports are stable.

### 4. Export to PNG

Headless Chrome, no extra installs. Give fonts and images time to load:

```bash
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
"$CHROME" --headless --disable-gpu --hide-scrollbars \
  --window-size="${W},${H}" --virtual-time-budget=5000 \
  --screenshot="assets/banners/<campaign>/<style>-${W}x${H}.png" "file://$PWD/banner.html"
```

Then verify: the PNG is exactly W x H (`sips -g pixelWidth -g pixelHeight file.png`), fonts rendered (no fallback),
safe zone holds when cropped, and the file is under the platform limit. If capture is not possible, ship the HTML and
say the PNG export is pending.

**Naming:** `assets/banners/<campaign>/<style>-<W>x<H>.png`, kebab-case, `YYMMDD-` prefix for dated campaigns.
Follows the asset naming in `/brand-identity` when the project uses it.

### 5. Present and iterate

Show all options side by side with: direction name, preview, one line of reasoning, file path and size. Iterate on
feedback, then produce the other sizes for the chosen direction only.

## Size quick reference

| Platform | Type | Size (px) |
|----------|------|-----------|
| LinkedIn | Personal banner | 1584 x 396 |
| LinkedIn | Company cover | 1128 x 191 |
| LinkedIn | Post | 1200 x 627 |
| X | Header | 1500 x 500 |
| X | Post | 1200 x 675 |
| Facebook | Cover (desktop) | 820 x 312 |
| Facebook | Post | 1200 x 630 |
| Instagram | Post | 1080 x 1080 |
| Instagram | Portrait / carousel | 1080 x 1350 |
| Instagram / TikTok | Story, reel cover | 1080 x 1920 |
| YouTube | Channel art (safe 1546 x 423) | 2560 x 1440 |
| YouTube | Thumbnail | 1280 x 720 |
| Pinterest | Pin | 1000 x 1500 |
| Google Display | Medium rectangle | 300 x 250 |
| Google Display | Leaderboard | 728 x 90 |
| Website | Hero | 1920 x 600 to 1080 |
| Email | Header | 600 x 200 |

Full list with display ad and print sizes: `references/banner-sizes-and-styles.md`.

Instagram note: the profile grid crops 4:5 posts to 3:4, so keep 72px clear on each side for anything that must show
in the grid.

## Done check

- [ ] Brand colours, fonts and logo from brand.json; logo untouched
- [ ] No anti-slop item used by default
- [ ] Exact pixel size verified on the PNG
- [ ] Safe zone, one CTA, 4.5:1 contrast, 2 typefaces max
- [ ] No dashes, no placeholder or invented copy
- [ ] Files named and filed per the convention

*(Adapted in part from nextlevelbuilder/ui-ux-pro-max-skill, MIT.)*

## Covers and the profile grid
Every cover, thumbnail or first slide follows ~/.claude/memory/profile-grid-safe-areas.md: design to the profile-grid tile first (Instagram reel cover: title inside x 60 to 1020, y 480 to 1440 of 1080x1920), extras outside it, and send a check image with the tile drawn on.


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
