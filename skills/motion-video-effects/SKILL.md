---
name: motion-video-effects
version: 1.0.0
type: reference
description: |
  Open-source effect libraries and a working method for making short animated
  videos with Claude — launch clips, promo motion, generative visual effects,
  animated text reveals and transitions. NOT for UI micro-interactions (use
  motion-design for those). Pairs with brag-slim (which makes launch videos):
  reach here for the effect toolbox and the build workflow. Use when someone
  wants an animated video, motion graphics, a text-reveal, a visual effect
  (glitch, hand-drawn, physics, watercolor, color cycling / palette animation), or asks "what library gives me X".
  Triggers: "animated video", "motion graphics", "launch video effect",
  "text reveal animation", "glitch effect", "hand-drawn animation", "physics
  animation", "generative video"
source: https://withian.notion.site/Claude-Motion-Tips-3ef057be92ba807db689d2571b6b7adf
source_note: Distilled from the public "Claude Motion Tips" page (withian). Library facts are upstream; the write-up is house-authored.
vendored: 2026-10-06
---

> **Mandatory first read for any motion work: `~/.claude/skills/brand-film/PROMPT-MOTION.md`**
> (the Prompt Motion method, 2026-12-18): brief in seven blocks (inputs, direction with one concept and a banned list,
> structure on a beat grid, build, sound, gotchas, start), then plan, check, fix: three ideas with stills, a beat
> table with a reason per beat, a contact sheet and transition strips before the full render, one fix at a time with
> frames as proof. Every frame a pure function of time. Applies in every project, ours and clients'.

> Sound for this work (SFX, music, mix) is done with `/sound-design` and sound-agent. This skill only notes where sound goes.


# Motion video effects — toolbox + workflow

For building short animated videos (launch clips, promos, motion graphics) with
Claude. The move the source teaches: **hand the project to Claude, ask it to
study the chosen library, pull its demos, and propose ideas** before animating.
For UI motion (micro-interactions, transitions, loading states) use
`motion-design` instead; to go from a project straight to a finished launch
video, use `brag-slim` and pull effects from here.

## Animation styles: pick the look first

Choose one style before choosing a library, because the style decides the palette, the shapes and,
above all, how things move. Name it in the `<style>` tag of the brief (upgrade 1 below), keep to its
motion signature for the whole piece, and test its hardest moment as one second first (upgrade 2).

| # | Style | The look | How it moves | Build it with |
|---|---|---|---|---|
| 1 | **Swiss style** | Strict grid, big sans-serif type, flat colour blocks, lots of white space | Elements slide and snap to grid lines; crisp ease-out timing, nothing wobbles | Anime.js, CSS |
| 2 | **Kinetic type** | The typography is the whole picture | Words scale, stretch, split and swap in sync with the voiceover or the beat | Anime.js per-letter timing, GSAP SplitText |
| 3 | **Pop art** | Bold outlines, flat primaries, halftone dots, comic bursts | Punchy pops and comic-panel cuts, held frames, a printed flicker | SVG with halftone patterns, Anime.js |
| 4 | **Flat 2D** | Simple flat shapes, no gradients or shadows | Smooth eased moves, squash and stretch on characters, clean shape morphs | Anime.js, SVG |
| 5 | **Clay 3D** | Soft, rounded, matte objects that look hand-modelled | Bouncy squash and stretch, a stop-motion feel at a lower frame rate | three.js (soft light, matte materials), Matter.js for the bounce |
| 6 | **Glassmorphism** | Frosted translucent panels over blurred colour | Slow parallax drift, panels gliding over a moving background | CSS backdrop-filter, PixiJS blur |
| 7 | **Y2K chrome** | Liquid-metal chrome, iridescent sheen, bubble type | Reflections sweeping across surfaces, spinning chrome objects, sparkles | three.js environment maps, PixiJS filters |
| 8 | **Synthwave** | Neon on dark, sunset gradient, perspective grid, chrome type | The grid scrolls endlessly toward the horizon, neon flickers, scanlines roll | three.js or an SVG grid, PixiJS glow |
| 9 | **Risograph** | Grainy two-colour print, layers slightly out of register | Layers jitter out of register, grain shifts every frame, poses are held | p5.brush textures, PixiJS noise |
| 10 | **Paper collage** | Cut and torn paper, photo cut-outs, real drop shadows | Stop-motion at about 12fps; pieces slide in and land with a small rotation | Anime.js with stepped timing, scanned paper textures |
| 11 | **Glitch** | Digital corruption: RGB split, sliced displacement, noise | Short violent bursts between clean frames, never constant | PixiJS filters (glitch, RGB split) |
| 12 | **Particles** | Thousands of points forming and dissolving shapes | Points swarm along a flow field, assemble into a logo or word, then scatter | PixiJS, three.js points, Canvas |
| 13 | **Neobrutalism** | Thick black borders, hard offset shadows, loud flat colour | Hard, fast snaps with no easing tail; elements stamp into place | CSS, Anime.js |
| 14 | **Bauhaus** | Primary colours, circles, squares and triangles, geometric type | Shapes rotate, roll and stack into compositions with a mechanical rhythm | SVG with Anime.js, Matter.js for stacking |
| 15 | **Memphis** | Squiggles, confetti shapes, clashing pastels with black | Playful bounces, wiggles and spins; shapes pop in all over the frame | Anime.js, Matter.js |
| 16 | **Vaporwave** | Pastel pink and teal, classical busts, old-computer UI, sunsets | Slow dreamy drift, VHS tracking glitches, slowed-down loops | PixiJS VHS and noise filters, CSS |
| 17 | **Pixel art** | Low-resolution sprites on a visible pixel grid | Frame-by-frame sprites at a low frame rate; stepped motion, no smoothing | Canvas with image smoothing off, stepped timing |
| 18 | **Isometric** | 3D scenes drawn at a fixed angle with no perspective | Blocks build up, tiles slide along the iso axes, a small world assembles | SVG on an iso grid, three.js orthographic camera |
| 19 | **Low poly** | Faceted 3D shapes with flat-shaded triangles | Slow rotations, facets catching the light, shapes morphing between forms | three.js flat shading |
| 20 | **Line art** | One continuous line drawing on a plain background | The line draws itself (stroke-dashoffset), then flows into the next drawing | SVG path drawing, Anime.js, Rough.js for a hand-drawn line |

Glassmorphism, Y2K chrome, Synthwave and Vaporwave also appear on the generic-look list in the global
Visual Design Standards. In a motion piece they are fine as a deliberately named style for the brief;
they just never leak into a product UI by default.

## Effect libraries — pick by the texture you want

| Library | Stars | What it adds | Reach for it when |
|---|---|---|---|
| **Matter.js** | 18k | 2D physics — gravity, collisions, bouncing, spring constraints | Word cards that fall and stack, objects with weight and bounce |
| **Rough.js** | 21k | Sketchy outlines, hatched fills | Hand-drawn diagrams, shapes, logos — a deliberately rough look |
| **PixiJS + filters** | 48k / 1.1k | GPU effects: glitch, glow, ASCII, bulge distortion, crosshatch | Stylizing text or imagery with a shader-grade effect |
| **Anime.js** | 73k | Coordinated text / shape / SVG animation | Controlling choreography — many elements moving in sequence |
| **p5.brush** | 972 | Pencil, charcoal, marker strokes; watercolor fills; hatching | Tactile, hand-drawn texture on shapes and illustrations |
| **thinking-orbs** | 44 | Animated dotted orbs for AI states (working, searching, solving, listening, composing, shaping) | Visualizing an AI thinking / loading moment |

Workflow for any of them: give Claude the project, point it at the library,
have it fetch the official demos/playground and propose concrete moves — don't
animate blind.

## Steal moves from the 400+ video collection
Before inventing a move, browse an existing one to adapt — a text reveal, a
transition, an interesting timing pattern. The source points at the **Skillry
gallery** and its **GitHub collection** (video examples + source posts + shared
prompts). Adapt the timing/structure, don't copy the content.

## Three workflow upgrades (these save the most rework)

**1 — Structure long prompts with XML.** When a motion brief mixes style,
references, timing, and output requirements, separate them into XML tags so
Claude follows the whole brief. Anthropic recommends XML tags whenever a prompt
mixes instructions, context, and examples; use consistent, descriptive tag
names (e.g. `<style>`, `<references>`, `<timing>`, `<output>`).

**2 — Test one second first.** Build and judge the *hardest* visual effect as a
one-second test before committing to the full video. Texture and movement are
far easier to evaluate — and cheaper to revise — at one second than after a full
render.

**3 — Check keyframes before rendering.** Ask for a **contact sheet** — several
key frames laid out in one image — and review composition, text, and transitions
before the final export. Then play a short preview to judge pacing and movement.
Catches layout and timing problems before you pay for the full render.

**4 — Draft every section before polish.** Before any polish, build every section of the piece (hook, reveal, product, proof,
end card, or each beat of the plan) as a plain DRAFT: black and white, one system font, flat grey shapes or greybox
geometry, the real timing, one simple move per element. Show the drafts in order against the timeline (a contact sheet
plus a low resolution MP4, or the section drafts side by side) and get approval of the idea, the order and the timing.
Only then polish: brand colour and type, real elements, light, texture, 3D. The polished piece keeps the approved
timing, and a story or timing change goes back to the draft, never into the polished build.

## Color cycling (palette animation)
One indexed image plus a palette whose planned ranges rotate: waterfalls, waves, snow, rain, fog and day to night,
almost free to run and a pure function of time. Craft, build and the explainer reel format: `color-cycling.md` in this
folder (from reel DhFEonBgqIl, Mark Ferrari's technique; Canvas Cycle by Joseph Huckaby is the reference engine).

## Fit with your team standards
A delivered video still obeys the house rules: no placeholder text on screen,
legible contrast, and nothing in frame or soundtrack that doesn't earn its place.
For client work, confirm rights to any music or footage before shipping.
