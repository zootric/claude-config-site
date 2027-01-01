---
name: brand-film
version: 1.0.0
type: workflow
description: |
  Make a short motion-graphics brand film or launch film from a reference video (an Instagram reel, a launch film
  by Apple, Anthropic, OpenAI, the docs workspace...), rebuilt in our own brand: read the reference frame by frame, write a
  Motion.md style shot plan, get elements from ChatGPT, build the film as one HTML composition and render it to MP4
  frame by frame with headless Chrome and ffmpeg. Free stack, no sign in. Method adapted from OpenMotion
  (nexu-io/openmotion, Apache 2.0). Use when the owner asks for a brand film, a launch film, "make one like this",
  "recreate this video for us", a motion graphic in the style of a reference.
  Triggers: "brand film", "launch film", "launch video", "make one like this", "recreate this reel",
  "OpenMotion", "motion graphics like this", "Prompt Motion", "motion graphics prompt", "beat table"
source: https://github.com/nexu-io/openmotion
license: Apache-2.0
modified: identity and platform names removed; see the source link
reference: Built 2026-11-29 for your team brand film ("Built to grow") from reels @xzecreative DgSKNz-o33Z (visual) and
  @nick_saraev DgSm2zDPdWz (OpenMotion). Method adapted from OpenMotion skills (openmotion-recreate,
  openmotion-director, openmotion-production/reference-video.md), Copyright nexu-io, Apache License 2.0, see
  LICENSE-openmotion.txt. Write-up and engine are house-authored.
---

> **Placeholders:** `YOUR_PROVIDER` stands for a product name that was
> removed. Fill it in before running any command below. A search or a check
> left unfilled will run, find nothing, and look like a pass.

> **Video styles are read live, never from a copy (2026-12-28).** They live in the Creative brain (admin: Knowledge, Creative, Video styles).
> Message first, style second. From `~/Projects/your-project`: `node scripts/video-styles.mjs suggest "<what the video says>" --type launch --brand "<brand>"`
> gives two or three styles with reasons (the person decides), then `node scripts/video-styles.mjs brief "<what it says>" --style "<name>" --task storyboard --brand "<brand>"`
> gives the style, the brand's own look and the rules for this job. Also `list`, `study <key>`, `rules`. If anything in this file disagrees with `rules`, `rules` wins.
> "REFERENCE ONLY" videos belong to other people: study them, never show, link or reuse them. One brand's colours, type or voice never go to another.
> After every approval or rejection run `node scripts/video-style-save.mjs --key <key> --verdict approved|rejected --note "<what we learned>"` (`--help` lists the rest). Safe to run twice.


> **Name the style before building (the owner, 2026-12-28):** read `~/Projects/your-project`, then tell him the term, what it is in plain words,
> why it fits this message, where it is weak, and recommend ONE with one other choice. New terms from anything he shares go there
> and into the Creative brain in the same turn. Rule: `~/.claude/memory/learn-the-terms-and-guide.md`.

> **Mandatory first read for any motion work: `~/.claude/skills/brand-film/PROMPT-MOTION.md`**
> (the Prompt Motion method, 2026-12-18): brief in seven blocks (inputs, direction with one concept and a banned list,
> structure on a beat grid, build, sound, gotchas, start), then plan, check, fix: three ideas with stills, a beat
> table with a reason per beat, a contact sheet and transition strips before the full render, one fix at a time with
> frames as proof. Every frame a pure function of time. Applies in every project, ours and clients'.

> Sound for this work (SFX, music, mix) is done with `/sound-design` and sound-agent. This skill only notes where sound goes.


# Brand film from a reference

> **Rule before everything (the owner, 2026-12-28):** when a reference is given, copy its style exactly: learn it fully, then choose content that fits it, script in its structure, build scene for scene, compare side by side. Read `~/.claude/memory/copy-the-reference-style-exactly.md`.

> **STORIFY is a must here (2026-12-23).** Read `~/.claude/skills/storify/SKILL.md` and fill the story line first: Someone, Tension, Obstacle, Risk, Intervention, Future You. In this skill: the story line comes before the seven block brief; every beat names its letter.

One line: **read the reference like an editor, keep its craft, swap in our story, build it as code.**

Relation to other skills: `/motion-design-videos` covers talking-head and list reels (plan only by default);
`/brag-slim` turns a project into a launch video. This skill is for a short, wordless or captioned motion piece
whose look comes from a reference. The owner asked Claude to execute these (2026-11-29): plan, then build and render.

## 0. Free stack

ffmpeg, whisper-cli (`~/.local/share/your-team-motion/models/ggml-small.en.bin`), yt-dlp, Node with puppeteer-core and the local
Google Chrome. Engine: `engine/index.html` + `engine/render.mjs` in this folder (copy into the project's `film/`).
OpenMotion itself (Studio + Cloud MCP) needs an OAuth sign in and its media generation runs on paid API keys:
do not connect it without the owner; its method is all here. Its clone lives in
`~/.local/share/your-team-motion/vendor/openmotion` (300+ Motion.md guides under `templates/` and `library/` are
useful reading for a named style).

## 1. Get and read the reference

```bash
mkdir -p refs && cd refs && yt-dlp -o "%(id)s.%(ext)s" --write-info-json <reel url>     # caption in .info.json
ffprobe -v error -show_entries stream=width,height,r_frame_rate:format=duration -of compact ref.mp4
ffmpeg -i ref.mp4 -vf "fps=2,scale=270:-1,tile=6x5:padding=4" -frames:v 1 sheet.jpg            # navigation only
ffmpeg -i ref.mp4 -vf "fps=4,crop=<screen area>,scale=540:-1,tile=4x15" -frames:v 1 detail.jpg # the actual graphic
ffmpeg -i ref.mp4 -vf "select='gt(scene,0.15)',showinfo" -f null - 2>&1 | grep -o "pts_time:[0-9.]*"   # hard cuts
```
Fallback when yt-dlp is blocked: in Chrome read `video_versions` from the page JSON and download the blob.
A half-second sheet is for navigation only; judge motion from consecutive frames around each change.
At every change note four things (OpenMotion's rule): how the element enters (blur, pop, wipe, type, word by
word), how it changes on screen, how it leaves, and its edge (solid, stroke, gradient, light). Also: ground,
type size as a share of frame height, where the text sits, cuts per second, how transitions hide the change
(light blooms, fly-throughs), and the grade. If the reel has a comment keyword for the resources, comment it from
the signed-in account and check DMs (Primary, General, Requests) a few minutes later.

For a spoken method reel: `ffmpeg -i b.mp4 -ar 16000 -ac 1 b.wav && whisper-cli -m <model> -f b.wav -otxt -of transcript`.

## 2. Plan (PLAN.md, Motion.md style)

Concept in one sentence ("what the viewer goes through"), then a table: beat, time range, on screen copy, light
and motion, elements and their source. Keep the reference's craft (density, type scale, camera, pacing) but our
story: no copied copy, logos or screens. Element list with a source per row. Music notes only (silent master).
Paid items listed. your team: brand 3 colours, Neue Montreal / Plus Jakarta Sans / one Awesome Serif word, no dashes,
forward-looking lines, never past work, metrics, "agency", "studio", "team", "freelancers".

## 2b. Draft every section before polish

**Draft first, polish second (the owner, 2026-12-06, every motion, video, film, animation and 3D piece; idea from
reel De_s0cqSj0n, NullMotion).** Before any polish, build every section of the piece (hook, reveal, product, proof,
end card, or each beat of the plan) as a plain DRAFT: black and white, one system font, flat grey shapes or greybox
geometry, the real timing, one simple move per element. Show the drafts in order against the timeline (a contact sheet
plus a low resolution MP4, or the section drafts side by side) and get approval of the idea, the order and the timing.
Only then polish: brand colour and type, real elements, light, texture, 3D. The polished piece keeps the approved
timing, and a story or timing change goes back to the draft, never into the polished build.

## 3. Elements

- Everything with pixels (3D objects, room plates, textures) comes from ChatGPT in the owner's Chrome. Save every
  prompt to `prompts/NN-name.txt`. Ask for a flat solid background in a brand colour so a crop needs no keying, or
  a plate with a flat black screen for compositing. Download via JS: fetch the largest `img` as a blob and click a
  temporary `a[download]`.
- Logos only from the official SVGs, composited in code. Never let a model draw the logo.
- Text, UI panels, charts, pills, cursors and light fields are code.

## 4. Build: the engine

`engine/index.html` is a deterministic composition: `window.__frame(t)` draws the whole frame for time t (no
timers), sized by `?w=&h=`, with unit `U = min(W,H)/1080` so the same file renders 9:16, 4:5 and 16:9.
Building blocks in it, reuse and restyle:
- **Light field** (the Apple Intelligence look): gaussian "blobs" (orb, band, rotated column for a V pour) summed
  into an intensity field at 1/5 resolution, then gradient-mapped through a brand ramp (ink, the primary colour, peach,
  cream). Blue is a separate channel that only shows where red is absent, so red and blue never mix into purple.
  CSS blur + film grain overlay on top. Bloom transitions = push intensity past 2 so the ramp reaches cream.
- **Word-by-word lines** that recentre as each word arrives (blur 16 px to 0, rise 22 px, ease out quint), scale
  1.12 to 1.0 per line, blurred exit. Any element (a logo tile) can be a "word".
- **Tilted card** rising in 3D (rotateX 62 to 24 deg), typed prompt field, tiles that get a ring when clicked,
  a vector cursor that glides and presses.
- **Tunnel**: panels on four walls (rotate 68 deg), camera on z, panels fade while their projected inner edge is
  inside the text zone so the centre line stays readable; a fly-through panel for the transition.
- **Progress pill** with stepped fill and word labels riding the leading edge; a sheaf of SVG curves drawing with
  dashoffset.
- **End**: symbol on the light orb, flood to cream, logo lockup and URL.

Render: `node film/render.mjs <w> <h> out.mp4` (60 fps, JPEG frames, x264 CRF 16, yuv420p, faststart; about 1.5 min
for 22 s at 1080x1920). Stills for checking: `node film/render.mjs 1080 1920 stills 1.0,4.8,10.5`.
Fonts load from `your-app` by absolute file URL at render time only (licensed, never copied).
Chrome needs `--allow-file-access-from-files`.

Presented on a monitor like the reference: render 16:9-ish (match the plate's screen aspect, e.g. 1760x960), then
`ffmpeg -i plate.png -i film.mp4 -filter_complex "[1]scale=<sw>:<sh>[f];[0]scale=1080:1920[b];[b][f]overlay=<x>:<y>"`,
optionally a perspective filter for a tilted screen and a light screen glow on the plate.

## 5. Check before calling it done

Contact sheet of the render (`fps=2,tile`), look at every frame: the logo is the official file, no clipped text,
text readable over the light (move the light, never darken the text), no purple, no pure black or white grounds,
no dashes in copy. Fix and re-render. Deliver the master, the 4:5 and any extras to
`~/Downloads/your-team Work Imagery/Social/<topic>/` with PLAN.md, the prompts and transcripts.

## 6. v2 lessons (the owner's feedback on the first film, 2026-11-29): use `engine-v2/`

v1 read as hard and basic. The v2 engine is the default now:
- **Light = blended hills, not shapes.** Layered organic bands (the carousel bg2.mjs method) drifting and
  breathing, ink to deep brown, maroon, the primary colour, orange, peach, cream highlights, feGaussianBlur ~62 (orb ~115),
  drawn at 1/3 resolution and scaled up. Blue only as a far, separate accent.
- **Small and refined:** headline ~46 px on a 1080 frame, hairlines, real shadows, lots of negative space.
- **Real iOS UI** when a phone appears: Dynamic Island, status bar, SF system font (-apple-system renders SF Pro
  in Chrome on the Mac), composer with caret, keyboard with key balloons, springy keyboard dismiss, bubbles, cards.
  Study 60fps.design for the interaction, rebuild it.
- **Springs everywhere:** analytic damped spring `spring(dt, k 110..200, c 12..17)`; cursor on a curved eased path;
  soft press = squash ~0.955 + cursor dip + ripple + springy release. No linear moves.
- **Motion blur:** render 120 fps, `tmix=frames=2,fps=60` (180 degree shutter).
- **Sound:** SFX from `~/Downloads/Motion Graphics/SFX Library` (read `~/.claude/memory/sfx-library-workflow.md`).
  Measure each file's peak time and place cues so the peak lands on the frame (`mix.mjs`), low pass for softness,
  normalise the stem to -18 LUFS with gain + limiter. Leave VO and music as slots; `add-vo.sh` drops them in.
  When sound is made, check it with `earshot critique film.mp4` (scored against 7 pro launch films, timestamped
  fixes; `/sound-design` section 4).

## 7. v3 lessons (2026-11-29): use `engine-v3/`
- **Gradients only in a WebGL shader** (`field.js`): float math, domain-warped noise at 3 octaves (more reads as
  smoke), logistic masses plus warped gaussian blooms, gaussian-weighted colour ramps, triangular dither of about
  1 LSB. No SVG or CSS blur (8-bit bands), no grain overlay (reads as "noise").
- **Lossless to the encoder:** PNG frames piped into ffmpeg, tmix, error-diffusion RGB to YUV, x264 CRF 10, tune film,
  aq-mode 3, bt709 tv tags. Check banding by boosting shadows 6x on extracted frames.
- **Palette switches go through dark:** the shader multiplies by `1 - 3.6 b (1 - b)`, so red never meets blue.
- **No vector curve sheafs;** light carries transitions (pour, bloom, drain, flood).
- **Cut to the song:** put cuts, blooms and reveals on its beat, eighth and sixteenth grid; SFX at about -26 LUFS so
  they sit 10 to 15 dB under the music. Never embed licensed music; note where in the song to start.
- **Story before spectacle:** match each beat to the voiceover line. For your team the phone must show a brief, a plan
  with people and steps moving over time (tracked, in view), never instant AI results.
- **Render one job at a time** and keep every process under about 8 GB (PNG frames piped, never zoompan on long
  clips). A wait loop that greps for `render.mjs` matches itself; wait on the PID or the log's "done" line instead.
- **References 2026-11-29:** @xzecreative reels DgSKNz-o33Z and DesrDGAoX_Q (Apple Intelligence style; the second
  shows it built in After Effects), @dnyx DgUFVW3hER_ (Taskade concept, music "Optimus" by Nail), and @nick_saraev
  (OpenMotion).

## 8. v4 lessons (2026-11-30)
- **Time the film to the real voice take:** use whisper `-ml 1 -oj` word timestamps, then confirm the onsets with
  `silencedetect` (whisper smears words; silence gaps are exact).
- **ChatGPT transparent PNGs come with a soft alpha halo** that reads as a glow. Clean the alpha with a smoothstep
  (0.5 to 0.9) and split the row into one PNG per object (`engine-v4/cutout.mjs`).
- **Insert prompts with JS:** `.ProseMirror` focus, selectAll and delete, then `execCommand('insertText')`. Verify
  the text before sending.
- **Phone UI must mirror the real app captures** (header with the mark, cards, tab bar). Entrances come from outside
  the frame on a spring, carried by light. They never fade in on the spot.
- **Shader smoothness:** a small warp (0.22), little noise texture, slow drift and a clean ramp. Big warps read as
  smeared shadows.

## 9. The "made in Claude" screen ad: a structure for product and tool ads (added 2026-12-20)

From reel DgrZ9AIhHHY (@adll.ui, an ad for a paid "Reel Studio" skill file, 50 s). The skill file itself is sold
behind a comment keyword; we do not buy it (build before buy: our brand film engine and Remotion already do this).
What is worth keeping is the ad's structure and its visual system, filmed as a real laptop on a cafe table playing the
animation, so the screen reads as proof.

Structure, with the time each beat took:
1. **Hook question, 0 to 3 s**: "What if Claude could make videos like mine?" over a chat screen.
2. **Two negations, then the reveal, 4 to 9 s**: "Not an editor. Not a team. Just this. A skill file." One word group
   at a time, big kinetic type over a calm photographic wallpaper, the file shown as a floating card.
3. **The action, 10 to 16 s**: a prompt box ("What should we make today?") gets typed into, Enter, "Watch."
4. **Show each capability while naming it, 17 to 31 s**: smooth motion, then "something more subtle" on a glass slider
   that moves from bold to subtle, then 3D camera moves (a row of numbered camera cards, one picked), transitions,
   kinetic type. Every claim is shown on screen in the same second it is said.
5. **Kill the old way, 32 to 35 s**: "No After Effects, no keyframes": the After Effects icon in a dock is swapped for
   the product's own icon.
6. **Proof and objection, 36 to 42 s**: "Every frame you just watched came from that one file. You're thinking: no way."
7. **Offer and CTA, 43 to 50 s**: logo end card, product name, one button: "Comment SKILL".

Visual system: one restful photographic background reused throughout (hills and sky), app UI drawn as clean floating
panels (prompt box, slider, file card, dock), one accent colour on buttons and highlights, words timed to the voice,
slow camera tilts across the panels, and a real device filmed for the whole piece.

For your team (a client product ad, an app or tool launch, or our own app): keep the seven beats and the "show it as you
say it" rule; swap in brand 3 (cream or the dark neutral ground, the primary colour as the one accent with white on it, Neue
Montreal and Plus Jakarta Sans, no serif, no glass by default); use our real product screens, never invented ones; the
CTA is a comment keyword wired to a per-post DM automation (Instagram comment automations SOP). The owner or a
freelancer makes the reel; Claude writes the beat table and builds the screen animation pieces if asked.

## Prompt libraries
**prompt-motion.com** (2026-12-18): about 250 Claude and ChatGPT motion videos with their exact prompts, six guides and two
tested templates. The full method distilled from it is `PROMPT-MOTION.md` in this folder, mandatory for every piece.

### awesome-opus5-5-videos (MIT)
`github.com/yihui-dev/awesome-opus5-5-videos` (MIT, 2026-12-06 from reel DeQWqNXOa72): 703 prompts behind videos people
made with Claude Opus 5.5 as code (HTML, Canvas, SVG, Three.js): motion graphics, explainers, 3D scenes, games;
`data/videos.json` lists them, remakes play on skillry.dev. Use it to find a technique or a prompt shape fast,
then rebuild in brand 3 with our own copy. Never copy someone's video as is; credit is not needed for a technique.
Find by type and stack: the README groups them (motion graphics, explainers, 3D scenes, games and interactive) and
tags each one (Canvas, SVG, GSAP, GLSL, Three.js, Web Audio); prompts are `prompts/<handle>-<id>.md`, 418 of the 703
have a live remake on `skillry.dev/ai-videos/opus-5-5`. The repo and remakes are free; Skillry's Pro plan ($9.99 a
month, premium skills) is not needed.

## Covers and the profile grid
Every cover, thumbnail or first slide follows ~/.claude/memory/profile-grid-safe-areas.md: design to the profile-grid tile first (Instagram reel cover: title inside x 60 to 1020, y 480 to 1440 of 1080x1920), extras outside it, and send a check image with the tile drawn on.

## Match cuts and free archive pictures (the owner, 2026-12-22)
For real historical photos, objects and art, search ten free libraries first: Wikimedia Commons, Europeana, Internet Archive, Library of Congress, Smithsonian Open Access, Rijksmuseum, The Met, New York Public Library, NASA Image and Video Library, National Gallery of Art. Use only items marked public domain or CC0 on their own page, and keep a credits file. A match cut locks one shape (circle, both eyes, horizon) in the same place while pictures change every 2 to 3 frames, in families of 5 to 10, then holds on the one that matters. Full method: /motion-design-videos section 8c.

## Video strategy by type (the owner, 2026-12-23, every account and client)
Before a script or a frame: pick ONE type (story, sales, teaching, launch, tool demo, meme). The type sets structure, hook, narration, ending and the one number it is judged by. Take apart three or more current strong videos of that type and borrow shared moves, never remake one winner. Frame one names the owner or their problem. Movement: something always drifting, key word 2 to 3 times its neighbour, fast in with a long soft landing, springs on small objects only, camera pushes and pulls, each scene born from the last, 4 to 7 big changes per 10 seconds. Never two beats with the same type size and place. Real looking interface and photos, never grey placeholders. Songs: the exact trending part from Instagram. Full playbook with beat tables and the eight question script check: your team repo docs/

## Safe area and on-screen text (every vertical video; the owner 2026-12-23)
Full rule: ~/.claude/memory/video-safe-area-and-subtitles.md. On 1080x1920, text, logos, cards, faces and the subject stay inside x 70 to 1010, y 290 to 1248, and stop at x 888 from y 840 down (app buttons). Background and accents run to the edges. Never crowd it: show fewer things in turn. Only one keyword or number per scene goes big; every other spoken word is a normal size designed subtitle in short phrases with the word being said in focus. Draw the safe area over the contact sheet and check every frame before showing.


---

## Stack note

Where this copy says "the payment provider", "the database platform", "the auth
provider" and so on, a product name was removed, and it means whichever one the
project in front of you already uses. Where it names a tool outright, that name
is part of the method and was left alone.

Work that out before you act on this skill: read the dependency manifest, the
environment example file and the existing configuration. If it is still ambiguous,
ask. Then apply the method to that provider, on its own terms.

Commands and code in this file may contain `YOUR_PROVIDER` where a real name was
removed. Fill those in before running anything. A search or check left unfilled will
run, find nothing, and look like a pass.


---

## Source, licence and changes

Original: https://github.com/nexu-io/openmotion
Licence: Apache-2.0

**This copy has been modified from the original.** Identity, client and project
names, email addresses, machine paths and platform names were removed or replaced
with the role they play, and house rules may have been added to the method over time.
For the canonical version, use the link above.

The full licence text ships as `LICENSES/Apache-2.0.txt` in the repository this file was
published in.
