---
name: motion-design-videos
version: 1.3.0
type: workflow
description: |
  Plan and brief a motion design video (Claude never renders the finished reel:
  the owner makes reels by hand or a freelancer does): premium minimal talking head edits (designed captions, paper textures, a line
  that leads the eye, paintings, illustrations, graphs), faceless list reels
  and illustrated explainers, rendered from code with Remotion (or HTML + GSAP
  + headless Chrome) and ffmpeg. Covers teaching Claude a style from reference
  videos, the plan document, the human edit plan, and the build method (scenes,
  numbered revisions, sound) as reference for the person making it. Use when the owner asks for a
  motion video, a reel, an animated explainer, a minimal edit of a raw clip,
  or to learn a video style. For a launch video from a project use brag-slim;
  for effect libraries see motion-video-effects; for light and camera see your team SOP Directing video and imagery.
  Triggers: "motion design video", "make a reel", "edit this clip",
  "minimal edit", "animated explainer", "motion graphics reel",
  "Arthur Brooks style", "learn this video style", "match cut",
  "public domain images", "archive photos"
source: Studied 2026-11-08 from "How to edit viral minimal Instagram reels using Opus 5.5" (Joseph, YouTube g9xoKm5DEeU), plus reels @sanjai.builds (DewoJYoMOjJ) and @virex.explains (DfCi2s4zNno). Write-up is house-authored.
---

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

# Motion design videos, end to end

> **STORIFY is a must here (2026-12-23).** Read `~/.claude/skills/storify/SKILL.md` and fill the story line first: Someone, Tension, Obstacle, Risk, Intervention, Future You. In this skill: the story line comes before the script; the hook is T or O, the last frame is FY.

The method in one line: **a person plans, a person makes the video, the style lives in writing.**

**Hard rule (the owner, 2026-11-20, reaffirmed 2026-11-22): agents and Claude never produce a finished
reel or video** (credit usage). Claude does steps 1 to 4 (brief, style, transcript, plan document) and
may write a build kit: scene specs, timings, an asset list with sources, captions and on-screen text.
Steps 5 to 8 are the method for the person (the owner or a freelancer) who builds and renders it; do not
run the Remotion or ffmpeg render yourself. Nothing is bought: if a source names a paid tool, use the
free path here.

your team projects: read `docs/` first (our
motion system, brand 3 from 2026-11-22: Neue Montreal headlines, Plus Jakarta Sans
captions and labels, Awesome Serif Tall Italic for one accent word; Moonlight
Serenade cream #F5F0E8 or the dark neutral #1A1A1A grounds, the primary colour #CC3322 as the
one accent, the secondary colour #2255AA for data only, the three brand gradients only
behind one statement or a cover; Symbol in a corner, Tertiary logo on the end
card; real work only, our own characters). Values in
`your-app`; logo SVG and PNG files in
`your-app`, gradients in `.../v3/gradients`; the
licensed Neue Montreal and Awesome Serif files are in `your-app`
(never shared outside the team, never committed into a client or motion repo).
Brand 2 (Inter, Geist Mono, orange #CC5522) is history. Also read
`docs/` (script formula, 40 to 47 s, series). Full
studies with frames: `docs/<id>/notes.md`. Other projects:
read their `.claude/brand.json` and use those tokens instead.

## 0. The free stack (check, install only what is missing)

```bash
which ffmpeg ffprobe node            # ffmpeg is on the owner's Mac (Homebrew)
brew install whisper-cpp             # free local transcription with word timing, if missing
# a model, once:  curl -L -o ~/models/ggml-base.en.bin https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-base.en.bin
```

- **Remotion** (React to MP4). Free for individuals and companies of up to 3
  people; above that it needs a company licence, so say so before a bigger team
  depends on it. Free alternative with no licence question: scenes as HTML + GSAP
  (global gsap-* skills), stepped frame by frame in headless Chrome (Playwright
  `page.clock` or GSAP `timeline.seek(t)` then `page.screenshot`), joined with
  `ffmpeg -framerate 30 -i f%05d.png -c:v libx264 -pix_fmt yuv420p out.mp4`.
- Assets: own work first; public domain paintings from Wikimedia Commons; free
  stock video from Pexels; Google Fonts. Record the source of every asset in
  `assets/SOURCES.md`. Photos of real people only with permission.
- Work in the owning project's `motion/<slug>/` folder (e.g. `~/Projects/your-project/<slug>`, `your-project/files/motion/<slug>`, `your-project/<site>/motion/<slug>`), kept out of git with `/motion/` in that repo's `.git/info/exclude`. The old shared `~/Projects/your-project` folder was disbanded 2026-12-21. Shared tools (whisper model, OpenMotion, render queue) live in `~/.local/share/your-team-motion/`.

## 1. Brief (one message, then go)

Collect: the raw clip or the script, the platform and size (default 1080 x 1920,
30 fps), the length, the style (house style, a named reference, or "learn this
style"), the CTA. If the user gives only a topic, write the script with the
Instagram formula first and show it before building.

## 2. Style (skip if the style already has a reference file)

A style is principles, not vibes. Use the scene library below, or teach a new
style:
1. Get about 20 examples of the style (links or files). Watch them as an editor:
   for each scene, why this design, colours, effect, animation.
2. Ask the owner for a breakdown board (Figma or a folder of screenshots grouped
   by scene type, one annotated example per group: fonts, colours, sizes,
   patterns). The board teaches design; the videos teach timing.
3. For every video: word-by-word transcript plus a frame-by-frame breakdown of
   (a) where each animation sits against the words, (b) how each design is
   composed, (c) duration and easing of each move. Extract frames with
   `ffmpeg -i v.mp4 -vf fps=6 f/%04d.jpg` and contact sheets with
   `ffmpeg -i v.mp4 -vf "fps=4,scale=270:-1,tile=6x5" strip.jpg`.
4. Save `styles/<style>/STYLE.md` (sizing, layout, textures, shapes, colours,
   motion, rhythm rules) and one folder per animation:
   `styles/<style>/refs/V01-A06 <name>/` with `still.png`, `strip.jpg`, `clip.mp4`
   and `notes.md` (category, source seconds and frames, words covered, key frame,
   measured motion: "key word gets a box wipe over 15 f while shrinking 17%, then
   camera pans down 770 px in 26 f, slow-fast-slow"). References of other
   people's work are study only and never ship.

### Ten code made animations for one trade (from reel DgKneS2s-pc, 2026-12-28, information, not a style reference)

One fixed frame, only the card changes: title on top, a numbered list on the left that fills as it goes (current number marked), a tall card on the right, the comment keyword always visible; the end shows all cards at once with the keyword. About 2 s an item, 20.6 s in all. The ten ideas, all possible in code: route drawing itself over a tilted city map, country map with lines from one city to others and a counter, floor plan pulled apart in layers, one building lifting and lighting up among grey ones, walking route with a photo pinned at the end, floor area counting up while the outline draws, photo tiles opening from one tile, a line plan turning into a blueprint, before and after with a sliding line, two options compared with running totals. Use for: property, travel, local shops, any client with places or plans; pick a trade and name it in the title.

### Name the style, then test it on one shot (from reel Dg8aFEwhVpF, 2026-12-28)

A style prompt works best when it names a known craft, and the fair way to compare styles is to animate the SAME shot with the
same timing in each one, changing only the style words. When the style is open, test one 2 to 3 s shot in two or three styles
before building. The reel names 17 (its prompts were not shown, so these are names only): dark pixel grunge, stick figure story,
paper cut-out puppet, HD pixel sprite 3D, cardboard diorama, minimal counter story (black ground, one number counting), hand
puppet theatre, whiteboard explainer, pixel art, limited animation, low poly neon 3D, woodcut print, sketchnote, coloured shadow
puppetry, stop motion clay, silent film, papercraft. Vocabulary, not a list to follow: the account's own style rules still win.

### Scene library (default)

| # | Scene | Build notes |
|---|---|---|
| 1 | Designed captions | Per line of 5 words or fewer: 1 to 2 key words big and bold centre, the rest small above and below. Two voices (plain sans + emphasis by weight, accent colour or an italic serif if the brand has one). Words enter with the voice. |
| 2 | B-roll + text | Literal footage, paper grain overlay (multiply, 10 to 20%), vignette, edge blur, caption logic on top. |
| 3 | Painting | Public domain painting, paint + paper texture, text around the subject, 0.5 s camera slide in. |
| 4 | Line + text | Accent line draws itself (SVG stroke-dashoffset), is interrupted by the words, continues to the next phrase; camera follows the line tip. |
| 5 | Line + illustration | Line to an object marked with a dot; or zigzag with pans for steps. |
| 6 | Quote | Text centred between two large quotation marks on rough paper. Good ending. |
| 7 | Centre illustration | Textured figure in the lower half fading into the ground, text around it. |
| 8 | Side illustration | Figure one side, text the other; two things at once. |
| 9 | Object + text | One photo or object, rough reveal, text around. |
| 10 | Graph | Dark ground, thin glowing grid, a ball drawing the line, camera follows. |
| 11 | List card | Mono pill eyebrow with a counter (01 / 03), headline with one highlighted word, proof panel (real screen in a browser frame), name chips, word-by-word caption low. |
| 12 | Colour world per item | Same glow and grid, new ground colour per item (brand accents only). |
| 13 | Story chapters | One business, one recurring own character, one failure per chapter and the fix as payoff, mono chapter label (// 07 rag), a growing checklist panel, a twist that calls back the first failure. |
| 14 | Machine metaphor | Draw the abstract thing as a physical machine (conveyor, railway points, gauge). |

Never: a borrowed cartoon character or famous person as a mascot, invented
clients or numbers, purple to blue gradients, glows and glass panels as defaults.

## 3. Transcript and cuts

```bash
ffmpeg -i raw.mp4 -ar 16000 -ac 1 audio.wav
whisper-cli -m ~/models/ggml-base.en.bin -f audio.wav -ojf -ml 1   # word timestamps (json full)
ffmpeg -i raw.mp4 -af silencedetect=noise=-35dB:d=0.25 -f null - 2> silences.txt
```
Cut every silence leaving about 30 ms padding on each side (build a concat list
or trim in the Remotion timeline with `<Sequence>` and `<OffthreadVideo startFrom>`).
Shift the word timings to the cut timeline and save `transcript.json`.
For a voiceover reel with no clip: use the script and the voiceover file the
same way.

## 4. Plan document (Claude proposes, a person decides)

Write `plan.html` (open it for the user, or publish as an artifact if they want
a link): one row per beat with the time range, the script line, the clip at that
point, and **three scene options** from the library or the style refs, each
with a one line reason and the ref id, plus a notes box and "my pick". Apply the
rhythm rules in the recommendations:
- open on the face (or the hook frame) so the viewer connects first;
- a new idea is introduced on the face or as text, then explained with a visual;
- hold an important visual long enough to read (about 1 s per 3 words on screen);
- balance the scenes, end on a quote or the CTA.

Stop and ask the user to pick. Never plan and build in one step: left alone the
plan is unimaginative. If the user says "you pick", pick and say why per beat.

## 4b. Draft before polish

**Draft first, polish second (the owner, 2026-12-06, every motion, video, film, animation and 3D piece; idea from
reel De_s0cqSj0n, NullMotion).** Before any polish, build every section of the piece (hook, reveal, product, proof,
end card, or each beat of the plan) as a plain DRAFT: black and white, one system font, flat grey shapes or greybox
geometry, the real timing, one simple move per element. Show the drafts in order against the timeline (a contact sheet
plus a low resolution MP4, or the section drafts side by side) and get approval of the idea, the order and the timing.
Only then polish: brand colour and type, real elements, light, texture, 3D. The polished piece keeps the approved
timing, and a story or timing change goes back to the draft, never into the polished build.
Here: after the plan is picked, build each beat as the draft in Remotion first, then polish.

## 5. Build (Remotion)

```bash
mkdir -p <project>/motion/<slug> && cd <project>/motion/<slug>
npm init -y && npm i remotion@4 @remotion/cli@4 react@18 react-dom@18 typescript
mkdir -p src/scenes public/assets
```
- `src/index.ts`: `registerRoot(Root)`. `src/Root.tsx`: one `<Composition id="Reel"
  width={1080} height={1920} fps={30} durationInFrames={…}>` built from the plan.
- One component per scene type in `src/scenes/` taking props (words, timing,
  asset), so later reels reuse them. Timing from `transcript.json`; animate with
  `interpolate`, `spring` and `Easing.bezier(0.45,0,0.55,1)` (slow-fast-slow).
- Shared `Paper` (grain PNG or SVG feTurbulence overlay), `Vignette`, `Caption`
  (the key-word logic), `Line` (SVG path with dash offset and a camera transform
  that follows its tip).
- Fonts with `@remotion/google-fonts` or `staticFile` + `@font-face`.
- Asset list first (`assets/SOURCES.md`), then fetch, then build.
- Test the hardest scene as ONE second (`npx remotion render src/index.ts Reel
  test.mp4 --frames=0-29`), and a contact sheet of key frames
  (`npx remotion still … --frame=N` for 6 to 9 frames, tile with ffmpeg) before
  the full render. Look at them.
- Full render: `npx remotion render src/index.ts Reel out/v1.mp4 --codec=h264 --crf=18`.

## 6. Review and revise

Treat v1 as 60 to 70 percent. Watch it (extract frames every 0.5 s and look),
fix what you can see, then hand it over and ask for **numbered notes with the
second each happens** (rough cut at 0:24, text too small in scene 1, hold the
spiral longer, texture too heavy and not moving). Apply all, render v2. Ask:
"Locked and ready for sound, or more notes?"

## 7. Sound (only after picture lock)

> Sound for this work (SFX, music, mix) is done with `/sound-design` and sound-agent. This skill only notes where sound goes.

Music bed we have the right to use (YouTube Audio Library, Pixabay Music, or
the client's), a soft click when text lands, a highlighter sound on graph lines,
a whoosh on transitions, voice on top at -14 LUFS overall. Free effects from
Pixabay or freesound.org (CC0). Place them on the scene start frames with
`<Audio>` in Remotion or mix with ffmpeg `amix`/`adelay`. Final render.
Better sources and the checks (Openverse search, earshot to choose, build and critique, the Real SFX placement
method) live in `/sound-design` sections 3 and 4; run `earshot critique` on the final before calling the sound done.
When a reel uses a licensed song, plan the music as a score, not a single track: note the song's key in the plan
document and mark where a drone, chord progression, melody or tonal transition carries the edit instead of the song
(`/sound-design` section 2e). The plan, not the song, decides where the emotion rises.

Style seen in the same reel (Multiply Sound, Dg0DmSZo3Vp), usable as a talking head scene set in brand 3: the
speaker on a plain light wall with the DAW timeline itself as graphics (audio clips as flat coloured bars with
waveforms floating behind the head, a red playhead crossing them while the sound plays), one word label plus a short
line under the subject when a term is introduced ("Drone", then what it does), a 12 key wheel that spins to the key
being named, a "Songs" card where a flat track turns into a curved emotional line stamped "Already decided", and
monospaced caption pills. For us: Plus Jakarta Sans captions (no mono face in brand 3), clips as the secondary colour bars on
cream with the dark neutral type, the playhead and the one stamped word in the primary colour with white text on it.

## 8. Deliver

- `out/final.mp4` (1080 x 1920, H.264, AAC), a cover frame, the caption.
- For Instagram: up to five variants of the first 3 seconds as trial reels.
- Keep `src/scenes` and `styles/` so the next reel reuses them; add any new
  approved scene to the style refs.
- your team: no em or en dashes on screen or in the caption; label AI imagery when
  Instagram asks; real work only.

Expected time: about 2 hours per reel, about 30 minutes of it the person.

## 8b. Talking head effect menu: 17 named effects (added 2026-12-20)

From reel Def9pj5TWtA (@tenfoldmarc, "17 video effects Claude can create"): every effect below is applied to a plain
talking head clip, and all of them can be built from code (Remotion or HTML + GSAP) with the clip, a cut-out of the
speaker (background removal) and our own graphics. The reel shows them only; its pack is behind a waitlist, so nothing
was copied. Use the names as a shared vocabulary in briefs ("beat 3: frame break, beat 5: chart grow"). Pick one or
two per reel, each tied to what is being said at that second; never stack effects for show (Prompt Motion beat table).

| Effect | What it looks like | Use it when the line is about |
|---|---|---|
| Orbit | The camera circles the speaker, or cards and screens orbit around them | a big idea, an overview |
| Couch wall | The speaker sits small in a wide room shot, with a wall of related pictures or posts behind | context, many examples |
| UI world | The speaker is placed inside an app or browser frame, as if living in the interface | software, a tool, a workflow |
| Frame break | The cut-out speaker steps or reaches past the edge of the video frame | a surprise, breaking a rule |
| Digital zoom | A hard punch-in on the face with one big caption word | the key word of the sentence |
| Phone mockup | A phone held beside the speaker shows the thing being described | an app, a post, a result on screen |
| Checklist | A card with items that tick off as each is said | steps, requirements |
| Headline wall | A wall of notes, headlines or screenshots fills the background | proof, "everyone is saying" |
| Zoom-through cut | The camera pushes through an object or screen into the next shot | a transition between two ideas |
| Chart grow | A bar or line chart grows beside the speaker | numbers, growth (real figures only) |
| Pull-back reveal | Starts tight, pulls back to show the speaker inside a page, document or screen | where something lives |
| Green screen | The speaker is keyed over a page, site or screenshot they talk about | walking through a website |
| Paper cut | Collage: torn paper, stickers, cut-out letters around the speaker | a playful or creative point |
| Doodle boil | Hand drawn lines that jitter ("boil") around the speaker, arrows and circles | emphasis, a sketch of an idea |
| Vertigo | Dolly zoom: the speaker holds size while the background stretches | a realisation, a turn |
| Cover story | The frame becomes a magazine cover with a masthead word over the speaker | a bold claim, a title moment |
| Glass type | Big type sits behind frosted or refractive glass, the speaker in front | a statement word |

your team rules still apply: brand 3 colours and fonts, no serif, the primary colour only as fill or large type with white on it,
real numbers only in Chart grow, no fake headlines or reviews in Headline wall (use our own posts or public sources),
and glass only as a deliberate choice (it is on the anti-AI-slop list). The owner or a freelancer makes the reel; Claude
writes the beat table naming these effects.

## 8c. Match cuts from free public libraries (added 2026-12-22)

One shape stays in the same place and size while the picture around it changes very fast.
**Sources, ten libraries:** Wikimedia Commons, Europeana, Internet Archive, Library of Congress, Smithsonian Open Access, Rijksmuseum, The Met, New York Public Library, NASA Image and Video Library, National Gallery of Art. Keep only items marked public domain or CC0:
some of these sites also host restricted items, so read each item's own licence field and save title, institution,
licence and link in a credits file.

**Method:** name the shape and length; gather 40 to 80 candidates; make a contact sheet and pick 15 to 25; detect the
shape, crop and scale so it lines up; cut; hold the final picture that matters.

**Measured from the reel (Ben Kaluza, instagram.com/reel/Df5T5Cxsau3, watched in full again 2026-12-22):**
- **Speed:** a new picture every 2 to 3 frames at 30 fps (about 0.07 to 0.1 s). 4 to 8 frames is the slower, calmer version.
- **Families:** 5 to 10 pictures of one shape, then a jump to the next family on a word: sword guards, coins and mirrors; portraits; moon phases; hand fans; butterflies; pointing hands; discs and wheels.
- **What is locked:** for circles, the centre and the diameter; for faces, both eyes on the same two points; for fans, the pivot and the spread; for long objects, the angle and the centre line.
- **Order inside a family can tell a story:** the moon grows from thin crescent towards full, so the run reads as one movement.
- **Grounds are extended, not cropped:** each object keeps its own photo ground, stretched softly to fill 9:16, so no picture has bars or a hard edge.
- **The caption stays still** in one small spot while the pictures change, so the words remain readable.
- **Prompt shape:** first give Claude the ten libraries and "only use public domain images from these", then ask for the piece: "make me a 5 second match cut of circles using images from those libraries".
- **Our additions:** keep neighbouring grounds close in brightness, because very fast light and dark flicker can harm people with photosensitive epilepsy; cut on the music's 16ths; end the run by holding on the one picture that matters.

Use it when a line says "again and again", "everyone", "through history" or "all the same". The idea picks the shape,
and each brand picks its own. Real archive objects are preferred to generated pictures for this.

## 8d. Real archive footage (added 2027-01-01)

For true stories and then-and-now cuts use real old film, not an old film filter. Find the shot by describing it on
findanyfootage.com (search free, 5 downloads a month free) or destockd.com (US government shots, not verified one by one), then take the full original free from the archive it names.
Also: movingimagearchive.com (sets: grain, countdowns, maps, objects on black), Prelinger on archive.org (many are NOT public domain: only those marked with the Public Domain Dedication), loc.gov,
catalog.archives.gov, NASA. Read the licence on each item's own page and keep a copy. Mute the film's own sound unless
cleared. In client adverts avoid recognisable people and trademarks. Keep 4:3 whole, add no fake scratches, grade all
clips to one look. Never a YouTube copy. Full method: docs/ section 5 in your team repo.

## Prompt library (reference, MIT)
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

## Video strategy by type (the owner, 2026-12-23, every account and client)
Before a script or a frame: pick ONE type (story, sales, teaching, launch, tool demo, meme). The type sets structure, hook, narration, ending and the one number it is judged by. Take apart three or more current strong videos of that type and borrow shared moves, never remake one winner. Frame one names the owner or their problem. Movement: something always drifting, key word 2 to 3 times its neighbour, fast in with a long soft landing, springs on small objects only, camera pushes and pulls, each scene born from the last, 4 to 7 big changes per 10 seconds. Never two beats with the same type size and place. Real looking interface and photos, never grey placeholders. Songs: the exact trending part from Instagram. Full playbook with beat tables and the eight question script check: your team repo docs/

## Safe area and on-screen text (every vertical video; the owner 2026-12-23)
Full rule: ~/.claude/memory/video-safe-area-and-subtitles.md. On 1080x1920, text, logos, cards, faces and the subject stay inside x 70 to 1010, y 290 to 1248, and stop at x 888 from y 840 down (app buttons). Background and accents run to the edges. Never crowd it: show fewer things in turn. Only one keyword or number per scene goes big; every other spoken word is a normal size designed subtitle in short phrases with the word being said in focus. Draw the safe area over the contact sheet and check every frame before showing.

## Faceless problem and answer story (reference Dd_t1ZhNAoR, 2026-12-28)
For any video that tells a problem and its fix without a face: act the problem out in the picture, give the obstacle a body, use one picture for problem and answer, cut on the word. Story steps in `/storify` ("Telling a problem without a face"), sound in `/sound-design` ("Voice led story"). Every script marks each line high or low, fast or slow, and where the voice stops so the picture can speak.
