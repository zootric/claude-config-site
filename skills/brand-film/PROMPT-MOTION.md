# The Prompt Motion method: how to brief and build motion graphics from code

**Mandatory on every motion piece Claude plans, briefs or builds, in every project** (the owner, 2026-12-18): brand
films, launch films, reels, UI motion, explainers, showreels, animated charts, kinetic type, logo reveals, 3D web
films, and every brief written for a person or another agent. Skills and agents that make motion read this file
before they plan.

Source: reel DfHo_IvtlL0 (@sanjeev_tells, 2026-10-30) pointing to **prompt-motion.com**, a free library of about 250
motion videos made with Claude (most Opus 5.5) and ChatGPT, each with the exact prompt or skill behind it, plus six
guides that analyse 230 of those prompts. Machine index: `https://prompt-motion.com/llms.txt` (every entry, tag
page, template and guide). The prompts belong to their creators: read them for technique and prompt shape, then
write our own in brand 3. Never copy someone's video. Its "Customize" page and the Pro waitlist are not needed.

## 1. Why: what the 230 prompts showed

- One 26 word prompt ("make a dynamic 15 second showreel... go all out") was run 33 times. Results ranged from
  0 to 17,000 likes, median 5. A short prompt leaves every decision to chance; max effort did not fix that.
- Prompts over 100 words had a median of 56 likes against 5 for 26 words or fewer. Length is not the point: each
  part below makes a decision Claude would otherwise make by default.
- Only 14 of 233 prompts asked Claude to check its own work, and even then the first render missed empty frames,
  tiny text and long holds. The loop (section 4) is what produces a good video, not the prompt alone.

## 2. The brief: seven blocks, always

Write every motion brief in these tagged blocks (Claude to Claude, or for a person):

1. `<inputs>` **Ask me for**: the exact assets the piece needs (product name and one line promise, 3 to 5 real
   UI moments or screens, 9 to 12 real photos, logo, brand colours, a track with a clear drop and its BPM). Give
   defaults for anything skipped. Missing assets are questions, never inventions.
2. `<direction>` **One concept** in one line that gives every shot a reason ("one shape, never cut", "the red dot
   connects every scene", "every scene is made out of the previous one"). Canvas, type, palette, camera language,
   format and pixel size (9:16 1080x1920 for reels; say it, 76 of 94 launch videos defaulted to landscape because
   nobody did). Then a **Banned** line (section 3).
3. `<structure>` **Timing on a grid**: BPM and bar count, "something happens on every beat", the scene sequence in
   order (A becomes B becomes C), hook in the first bar, strongest moment in the last full bar, end card.
   For explainers: a process with a visible start and end (empty glass to finished cocktail), or a scene list
   (problem, what we do, how it works in 3 steps, one proof point, name).
4. `<build>` **The build method** (section 5), named, so results repeat.
5. `<sound>` beat grid from the audio, one SFX per event placed by its measured peak, voice above music, -14 LUFS.
   Hand the actual work to `/sound-design` and sound-agent.
6. `<gotchas>` known traps for this piece (section 6).
7. `<start>` what happens first: "Ask me for the inputs, then show me the beat table and stills before any code."

For explainers add: the audience in one line, and "research it first; never invent numbers, names or quotes".

## 3. The banned list (the AI tells)

Default line, adapt per piece: **Banned: glows and neon, particle bursts, lens flares, camera shake, RGB split,
crossfades and blur ins, bouncy easing, text and labels in the corners, holds longer than 1 s (0.5 s in a
showreel), gradients on UI chrome, stock footage and stock UI kits, selection box highlights behind words, white
flashes, Math.random, anything that looks like a template.**

Rules for writing it:
- Say what to do instead: "no crossfades: every scene grows out of the one before".
- Ban "motion that is not connected to an element already on screen": a burst that comes from nothing is filler.
- Springs, yes; cartoon bounce, no: "springs everywhere, a tiny overshoot at most".
- End with "anything that looks like a template" so unlisted effects get the same scrutiny.
- Keep it to one line of five to nine items plus what you saw go wrong in the last run.
- This sits on top of the global Visual Design Standards list (no purple gradients, no glass panels, no Inter...).

## 4. The loop: plan, check, fix (where the quality comes from)

1. **Plan before any code** and wait for a go:
   - Three genuinely different ideas, one still each (three versions of one idea are not three ideas).
   - The asset list: every screen, logo, image, and where it comes from.
   - A **beat table**: time, on screen, what moves, transition in, and **why the beat exists**. A beat without a
     reason is cut.
   This is our draft first rule (b/w section drafts before polish): the beat table and stills are the draft.
2. **Check stills before the render**: a contact sheet, one still from the middle of each beat. Look for: one
   focal element per frame at 50 to 60% of the width or more (crop at the edges, never shrink to fit); text
   readable on a phone (32 px or more at 1080p); nothing in the corners; even spacing; a new layout every frame.
   A problem on the sheet costs one edit, after the render it costs a render too.
   **Frame check, mandatory (the owner, 2026-12-23):** score every key still 1 to 5 on five tests and fix or replace any
   frame with a single score under 4. (1) Thumbnail: at 150 px wide it is clear at once what is happening, one subject.
   (2) Light: you can point to where it comes from, one key light on the subject, the rest deeper and less saturated.
   (3) Colour: only 10 to 15% of the frame is loud, and it is on the subject. (4) Shadows: never flat black, detail
   inside. (5) Depth: clear foreground, middle ground, background, haze if it helps. Detail lives inside the subject,
   the surroundings stay quiet. Flat graphic styles may waive a test only with a written reason; thumbnail is never waived.
   **Nothing touches, mandatory (the owner, 2026-12-28):** no word, line, picture, button, card, highlight or cursor touches or
   crosses another unless it was designed that way and can be named. Check the last moment of every scene, when all words are
   out and the zoom is largest, and measure the ground around each word instead of trusting the eye.
   **Whole subject, mandatory (the owner, 2026-12-28):** the main thing in a picture (car, person, machine, sign, book) is
   fully visible, never cut off by its frame. The picture's shape follows the subject: a car gets a wide box. Crop only as a
   clear design choice (an object placed in a corner, a texture, a close detail). Check pictures as cropped on screen.
3. **Check the motion**: for each transition, a strip of every frame from 0.3 s before to 0.3 s after. Scan frame
   differences for single frame pops. A low quality full speed preview before the final render.
   **Glyph clip guard, mandatory:** every render runs an automatic check that no letter or digit is cut by its mask
   (negative tracking shrinks the box, not the glyph). Reference: your team
   `docs/brand/stories/2026-12/final/engine/glyphcheck.mjs` + `render.mjs` (fails on a word cut 2+ frames at rest);
   copy it into any new engine. Masks get `padding:.12em .18em; margin:-.12em -.13em`. Rotated text: zoom-check.
4. **Fix one thing at a time**: name the second and what should happen instead ("at 18.3 s the Copied button cuts
   to an empty chat box; the text lifts off, arcs into the box and grows to its size as it lands"). Protect what
   works ("change nothing from 2.9 s on"). Prove it with frames ("show every frame 18.0 to 19.0 s"), never "it is
   fixed".
5. **Keep decisions in files** (PLAN.md, the beat table, a decisions log) and start a fresh session per fix round:
   their third fix round in one session cost 2.3x the first because the whole conversation is re-read.
6. **What Claude cannot judge**: sound (Claude cannot hear: measure loudness and beats, a person listens) and feel
   (Claude and a motion designer ranked 13 videos only moderately alike). A person watches every render at full
   speed. Budget reference: a 30 s film was about $14 to $15 and 1.5 to 2 hours with Opus in Claude Code.

Fix phrases that work:
| You see | Say |
|---|---|
| Small things in big empty frames | "The focal element spans at least 60% of the width; crop at the edges rather than shrink." |
| Text overlaps for a few frames | "Exits before entries: old text is gone before new text appears." |
| Scenes cut or fade | "At [time], [element] leaves scene A, travels into scene B and becomes [its role there]." |
| Everything in lockstep | "Durations, delays and speeds vary per element; never equal staggers." |
| Bounce everywhere | "Smooth settles, no bounce or overshoot." |
| Things pop from nowhere | "Nothing simply appears: it grows, slides in from an edge or is revealed by a mask." |
| Stutter, renders differ | "Compute every frame from time; no CSS animations, timers or unseeded random." |
| Cuts miss the beat | "Map the beats from the audio first; every cut on a beat or half beat." |

## 5. Build method (name it in every brief)

- **One HTML file, every frame a pure function of time** inside `seek(t)` (our engines use `window.__frame(t)`):
  no CSS transitions, no timers, no state carried between frames, seeded randomness only.
- **Closed form springs**: a value whose target changes many times is the sum of one spring step per change, so it
  stays a function of time. Two edges on different springs give a liquid stretch (tab indicator, toggle knob).
  Draw a graph from the same spring that moves the dot, or it feels fake.
- **Direct manipulation drags**: while the cursor holds, the value follows the cursor; on release it springs back
  from where it was. A visible cursor drives changes with real clicks, drags and long presses; the camera zooms
  (screen studio style) so each moment fills the frame, and the cursor scales with it.
- **One continuous take**: shapes change state instead of cutting (circle to square to pill is one element; text
  rises out of a mask line; a shape floods the frame past all four corners and contracts into the next scene).
- **Capture**: headless Chrome steps through time and screenshots each frame, ffmpeg encodes. 60 fps, 3 to 8
  subframes per frame blended with ffmpeg `tmix` for motion blur. Never screen record a live animation.
- **Beat grid**: analyse the track (numpy / ffmpeg) for beats, start on a downbeat, anchor the drop to the key
  line. Without a licensed track, write one in code with the Web Audio API (OfflineAudioContext: kick per beat,
  riser into the last bar, hit per scene change) and mux it.
- **Loops**: the last frame equals the first, cursor position and speed included.
- **Renderer choice**: plain HTML + headless browser (simplest, most used, our default: the brand-film engines);
  Remotion when the product is React and we can reuse real components (check its licence for commercial use);
  HyperFrames (HeyGen, Apache 2.0, HTML with data attributes, works with GSAP) when an agent friendly renderer
  without React helps; Three.js for real 3D (same capture, add a `?render` mode with seeded randomness, no clock);
  Manim for maths explainers.
- **3D web films** (Three.js): design the signature shot first and build every shot toward it; a film camera with
  one named move per shot (dolly, crane, orbit, push in, rack focus), never orbit controls, never through
  geometry; key, fill and rim light, PMREM environment, physical materials with varied roughness, ACES tone
  mapping, fog for depth; things react to each other on springs or simple physics. Banned there: default
  materials and lighting, floating text labels, glow on everything, a slowly spinning object as the whole idea,
  anything that looks like a tech demo. Set shadow bias, keep near and far planes tight.

## 6. Gotchas worth carrying into every brief

- Never `will-change` on anything the camera scales: text renders blurry.
- Text that swaps inside a morphing container needs its own enter and exit timing or it overlaps.
- If the camera resets to 1.0 at a handoff the zoom snaps: start each scene at the zoom the last one ended on.
- A 0.05 s fade reads as a pop in; use at least 0.3 s eased fades where something fades at all.
- A highlight box behind a word looks like a text selection.
- When a shape fills the screen, scale it past all four corners.
- A single Whisper pass can place words up to 0.5 s late: split at pauses, transcribe each segment, align the
  first word to the measured onset (for word timed captions).

## 7. your team adaptation (overrides the gallery defaults)

- Brand 3 always: Moonlight cream `#F5F0E8` ground (or the dark neutral `#1A1A1A`), the primary colour `#CC3322` as the one
  accent, the secondary colour `#2255AA` only for data. Text on red is always white. No purple, no pure black or white
  grounds.
- Type: Neue Montreal headlines, Plus Jakarta Sans body and UI, loaded from `your-app` at render
  time only. Never Geist, Inter or Archivo (the gallery defaults). No serif unless the owner asks.
- Copy: sentence case, no em or en dashes, no orphan words, our own words. Positioning per the your-team-brand skill.
- **Every picture is detailed, textured and realistic (rule, 2026-12-28).** No blank screens, paper, packs, tags or empty cards; print, handwriting, wear and a real surface behind it. Real photographs first, generated second. Check each at full size. Full rule: `~/.claude/memory/photos-must-not-look-ai.md`.
- Images, 3D renders and logo art come from ChatGPT in his Chrome; code composites and animates, never draws the
  logo. The symbol is the official file.
- Client work: the client's brand.json replaces brand 3; everything else here still applies.
- Reels: Claude builds the visuals when asked (since 2026-11-27); the owner records the voice. Product and 3D reels
  ship silent plus music only.

## 8. Using the library

- Find a technique fast: `curl -s https://prompt-motion.com/llms.txt` lists every entry with its title and kind
  (prompt or skill); each entry page shows the full prompt, model, effort, stack (HTML + Playwright, Remotion,
  HyperFrames, Three.js) and date. Tag pages: product-ui, phone, charts, diagrams, kinetic-type, shapes,
  particles, characters, photos, music, code.
- Worth studying first: shape morphing through UI states, the photo print app launch film (Apple keynote style,
  one continuous take, liquid glass), the landing page 3D fly-over, the orange dot motion system (one element
  connects every scene), the image model launch film (voice, word timed captions, self checks built in), the
  Negroni recipe (process explainer), and the two templates (`/templates/showreel`, `/templates/realtime`).
- Entries marked Skill link to an installable skill; read it, never install a third party skill without review.
- Effect techniques worth knowing beyond this gallery: color cycling (one indexed image, rotating palette ranges,
  almost free and deterministic), `skills/motion-video-effects/color-cycling.md`.
- Other prompt libraries we keep: `github.com/yihui-dev/awesome-opus5-5-videos` (703 prompts, MIT), and the
  OpenMotion Motion.md guides in `~/.local/share/your-team-motion/vendor/openmotion`.
