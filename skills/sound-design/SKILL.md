---
name: sound-design
version: 1.0.0
type: workflow
description: |
  ALL sound for ALL video and media, not only 3D: sound effects, background music, foley, ambience, UI sounds,
  voice-over beds, mixing and mastering for every kind of edit (motion graphics, talking head and normal video,
  reels, ads, explainers, AI-generated elements and clips, product films, 3D films, apps and sites). Covers finding
  the moments, picking and timing music, sourcing licence-safe sounds (Openverse, earshot, our SFX Library, the Real
  SFX method), designing them, frame-accurate placement, ducking, loudness, and checking by numbers because Claude
  cannot hear. Every other skill that touches sound (motion-design-videos, brand-film, blender-3d, motion-video-effects)
  hands its sound work to this one.
---

> **Video styles are read live, never from a copy (2026-12-28).** They live in the Creative brain (admin: Knowledge, Creative, Video styles).
> Message first, style second. From `~/Projects/your-project`: `node scripts/video-styles.mjs suggest "<what the video says>" --type launch --brand "<brand>"`
> gives two or three styles with reasons (the person decides), then `node scripts/video-styles.mjs brief "<what it says>" --style "<name>" --task sound --brand "<brand>"`
> gives the style, the brand's own look and the rules for this job. Also `list`, `study <key>`, `rules`. If anything in this file disagrees with `rules`, `rules` wins.
> "REFERENCE ONLY" videos belong to other people: study them, never show, link or reuse them. One brand's colours, type or voice never go to another.


> **Mandatory first read for any motion work: `~/.claude/skills/brand-film/PROMPT-MOTION.md`**
> (the Prompt Motion method, 2026-12-18): brief in seven blocks (inputs, direction with one concept and a banned list,
> structure on a beat grid, build, sound, gotchas, start), then plan, check, fix: three ideas with stills, a beat
> table with a reason per beat, a contact sheet and transition strips before the full render, one fix at a time with
> frames as proof. Every frame a pure function of time. Applies in every project, ours and clients'.

# Sound design

Claude cannot hear. Every decision is made from frames, event lists and measurements (LUFS, true peak, onsets,
spectrum), and every result is reported honestly as "measured, not listened to", with the moments the owner should
listen to named by timestamp.

## 0. Scope and who does the sound (read first)

This skill owns sound for every kind of video, never only 3D: motion graphics, talking head and normal footage,
reels and ads, explainers, AI-generated elements and AI clips, screen recordings, product and 3D films, app and site
UI sounds. Whenever a task has sound in it, load this skill and give the sound to sound-agent.

- **Product reels and 3D films (a client project, hero film):** the owner does the sound himself
  (2026-12-06). Deliver a silent master plus a music-only version and NO sound effects, unless he asks.
- Everything else (motion graphics, explainers, app and site UI sounds, client edits): use this skill when sound
  is part of the task, and still deliver a separate SFX stem beside the mixed file so it can be redone by hand.

## 1. The method (what failed and what worked on a client project, 2026-12-05)

- Raw recordings laid one to one on every event = "a total flop": pure metal, no softness, no life.
- Every sound is DESIGNED: a soft transient, a pitched-down warm body, a sub thump only on big moments, an air swell
  or riser leading INTO the impact, one short shared reverb, metal EQ'd hard (cut 2 to 6 kHz) and compressed soft.
- Few big moments timed to the music, with space between them. Not every event gets a sound. "Space" means a low
  bed, not dead air: see 1b for where real silence goes.
- Study the reference reel's sound numerically first (loudness, onset density, spectrum balance) and match it. For
  3D motion films the numbers are already measured: section 1b and the earshot profile in `profiles/`.
- Never UI pops, dings or notification sounds on a real-product film. Pitched tonal notes in the music's key are
  fine (1b, rule 9); a phone-style ding is not.

## 1b. Rules for 3D motion films (learned from the owner's references, 2026-12-06)

the owner is not an editor, so instead of finished edits he shared 9 reference reels of proper 3D motion films (not
motion graphics): a keyboard ball with hand-recorded foley, a plug and lamp, a wooden radio, BOUNC (ball and stones),
Loewe apple to soap, AirPods Max, a Work Louder keyboard with a 4-stem sound breakdown, a Game Boy, a wooden chair.
Measured with ffmpeg ebur128, librosa and `earshot timeline` / `earshot profile`; nothing here was listened to.
The full numbers (median, p10 to p90, per film) are in
`profiles/the-owner-3d-refs-2026-12-06.json`: run `earshot critique film.mp4 --profile <that file>` on every 3D
mix. Section 0 still holds: on your team's product reels and 3D films the owner does the final sound himself unless he
asks for SFX; these rules guide any version we do make (music-only, an SFX stem on request, client films).

**Sync (picture to sound)**
1. An onset lands within 100 ms of 82% of cuts and big visual changes (68 to 100%), within 1 frame of 44% (33 to 60%).
   Median offset per film 10 to 64 ms. So: place on the frame, never more than 3 frames off at 30 fps.
2. Only about a quarter of visual events get a salient hit (24%, range 0 to 69%). The rest get a whoosh, a swell
   or the music beat. Hits go on the ACTION frame (contact, landing, glow bloom), which can be 0 to 4 frames after
   the cut; on the Work Louder film the hero hit sits 4 frames after the cut, on the frame the keys light up.
3. Whooshes start 0.3 to 0.9 s before the cut and PEAK 0 to 300 ms after it, on the camera move, then fall in 0.4
   to 0.7 s. Not peaking before the cut.
4. Where the edit has a steady rhythm, cut picture to the music: 31% of cuts sit on the beat grid overall (chance
   about 20%), 67% on Work Louder, 100% on AirPods. Music lands the cuts, SFX land the actions.

**Risers, hits, silence**
5. Riser or reverse swell 0.5 to 1.0 s long into a hero moment (up to 2 s for the single biggest build), peaking
   on the action frame with the impact on top. Seen in 7 of 9 films.
6. Hero hit = 3 to 6 layers stacked on one frame (Work Louder: 9 impact and riser tracks, 3 to 6 deep at each hero
   moment; whooshes 2 to 4 deep). Body transient decays 20 dB in 0.1 to 0.25 s; sub booms (40 to 60 Hz) ring 0.6
   to 0.8 s; tonal hits ring 1 to 2.7 s.
7. Real silence is rare INSIDE a film (longest gap median 0.04 s). It is used in two places only: a stop-down of 0.5
   to 2 s right before the biggest moment (4 of 9 films; Work Louder mutes the music 2.0 s before its hero hit and
   lets the riser carry it), and the end: the last sound rings out 1.1 to 3.9 s (median 2.4 s), the last 10% of the
   film sits about 21 LU under integrated, then 0.1 to 2.2 s of quiet.
8. Start fast: first sound within 0.04 s (median; 0 to 0.9 s), and the opening is already at full level (about
   -1 LU). A reverse swell from frame 0 into the first reveal is common (plug, Loewe, Game Boy). The loudest 3 s
   sit at 30 to 66% of the length, about +2 LU over integrated: the peak is past the middle, not at the logo.

**Music and SFX balance**
9. On these films music and sound design are one piece (most are credited to one "music and sound design" person).
   Tonal SFX (bells, glockenspiel, stabs, shimmers) are pitched into the music's key and rhythm.
10. With no voice, SFX lead: Work Louder's SFX sum sits 7.5 dB over its music (whooshes -6 dB, impacts -7 dB, music
   -11 dB, tonal -14 dB of the mix energy). Music drops out under the hero build and carries the logo alone (SFX stop
   about 1.5 s before the end). Exception: music-led films (chair, plug, BOUNC) keep the score on top and fold the
   hits into it.
11. Density follows the mood: calm or luxury films 1.5 to 3.5 events a second and 0.2 to 0.9 salient hits a second;
   playful, fast-cut films 5 to 8.5 events a second. Median 3.1 events and 0.87 hits a second.

**Physics (size, material, energy)**
12. Small and light (knob ticks, key clicks): about 30 ms long, energy at 2 to 6 kHz, nothing under 250 Hz (radio
   knob: sub 60 dB under the click).
13. Heavy landing or final settle: sub and low within 1 to 3 dB of the loudest band, a 40 to 60 Hz boom, 0.6 to 0.8 s
   decay (Loewe soap landing, BOUNC stone hit). The final settle gets the biggest low end of the film.
14. Material sets the timbre: wood gets wooden knocks and a warm, dark mix (chair film: 4 to 8 kHz 30 dB and air 46
   dB under the total); digital light, screens and glow get bright 5 to 10 kHz shimmers and tonal notes (Game Boy,
   Work Louder glow). The best realness came from real foley of matching objects (pencil, keyboard, hanger).
15. Transformations (apple to soap, plug to lamp) get a swell into a soft wooden or drum hit, not a metal clang.
   No Doppler pass-bys occurred in these references; use 2b only when an object really flies past the lens.

**Master**
16. Spectrum share of the whole mix: sub -4.5 dB, low -4.7, 250 Hz to 1 kHz -7.7, 1 to 4 kHz -15, 4 to 8 kHz -26,
   8 to 16 kHz -30; median centroid about 1.2 kHz (0.8 to 1.9). Warm and low, little air. Stereo stays narrow: side
   about 9 dB under mid (5 to 11), L/R correlation 0.77; music near mono.
17. Loudness: -14.1 LUFS median (-16.6 to -14.0), LRA about 5 to 10 LU. The references hit -0.6 dBTP median and 4 of
   9 go over 0 after encoding; ours stay at -1 dBTP or lower.
18. No spoken lines in any reference (speech 0%); text on screen carries words.

## 2. Finding the moments

1. Use the project's own event list when it has one (a 3D film's keyframes, a Remotion or HyperFrames timeline).
2. Otherwise pull frames with timestamps (`ffmpeg -vf fps=10`) and list the moves by eye: cuts, whips, impacts,
   reveals, text in, product turns. Frame-accurate times, 30 fps.
3. Rank them: 2 to 4 hero moments a 15 s film get the full treatment (riser, stacked hit, sub, maybe a stop-down);
   about a quarter of the other visual events get a smaller hit; the rest get whooshes, textures or the music
   beat (numbers in 1b).


## 2b. Sound from the 3D motion (from mromidev/claude-blender-skills `blender-film`, MIT)

For a 3D film, read the animation per frame into JSON (distance to camera, radial speed, side, throttle, nearby
objects) and drive the mix from it: throttle to engine pitch, radial speed to Doppler (pitch drops as it passes the
lens), side to equal-power pan, distance gain plus air absorption, bursts on punches, pass-bys at closest approach,
one space reverb. Make two versions (calm and busy) for a human pick; calm usually wins. Free CC0 recordings:
BigSoundBank. Mix with ffmpeg (start, volume, trim, fades, SFX ducked under voice).


## 2c. Background music (every kind of video)

- Pick by the edit: tempo and energy that fit the cut, a clear intro, no vocals under a voice-over.
- Licence-safe only: tracks we own or have rights to (YouTube Audio Library, Pixabay Music, the client's), or
  Instagram's in-app library added at posting. Music cut from someone else's reel is review only, never shipped.
- Cut to the music: cuts, reveals and big moments on the beat (measure beats with onset analysis, do not guess).
- Under a voice: duck music 8 to 12 dB with sidechain; SFX sit 10 to 15 dB under the music (about -26 LUFS stem).
  Exception: with a quiet pad instead of a song, SFX lead and stay out of the voice's range (2d, kinetic type).
  With no voice on a 3D motion film the balance flips: SFX lead the music (1b, rule 10).
- Always deliver a music-only version and a version without music beside the full mix.

## 2d. By video type

- **Motion graphics and explainers:** soft clicks or ticks when text lands, swishes on transitions, a highlight
  sound on graph lines, risers into the reveal, one impact on the logo; never every element.
- **Talking head and normal video:** voice first and clean (noise reduction, EQ, light compression, -16 to -14
  LUFS), music ducked under it, sparing SFX on pattern breaks and on-screen text.
- **Voice plus kinetic type and picture cards** (the owner's reference, reel DhQvZSLSBUb, 22 s, 2026-12-23; measured on
  a voice and effects split, not listened to). Dense but orderly, because it is a small vocabulary, not many sounds:
  1. **One visual event = one sound, every time.** New background: a sub drop. Plain word: a dry tick. Box or key
     word: a short tone. Run of pictures: a run of notes. Colour sweeping through a word: a rising shimmer. Typing:
     key ticks. About 7 families in the whole reel. Write this table before placing any cue.
  2. **Rank by size.** The same sub drop (47 falling to 40 Hz, 20 dB down in 0.4 to 0.65 s, 6 to 14 dB over the
     average voice) lands on 22 of 25 background changes. The other 3 are cuts to black with a small set-up word:
     they get a tick or nothing, so the next drop feels bigger.
  3. **Sync:** hard-cut drops start within 16 ms of the cut (under half a frame). Flash and big turns get a low air lead-in 60 to 140 ms
     early. There is no beat grid: the words and cuts are the rhythm.
  4. **Room for the voice comes from frequency, not ducking.** 85% of the non-voice energy is under 90 Hz, ticks sit
     above 1 kHz and last 10 to 45 ms (15 dB down), and the 250 Hz to 3 kHz bed stays about 20 dB under the voice.
     Ducking is only about 1 dB. Subs near mono (side 15 to 22 dB under mid), key-word tones wide, voice centre.
  5. **Empty the low end before the payoff:** no sub for 0.5 s, then three drops in 0.32 s with a noise riser that
     stops dead on the last word's cut.
  6. **The chord tells the story:** a quiet pad in B minor under the doubt moves to D major (its relative) as the
     line turns to "we had a reason" and the colour turns from red to blue. Plan one such turn on the Intervention.
  7. **Ends:** sub drop on frame 0 and 5 more small sounds in the first second; after the last word, 2.8 s of pad,
     a few quiet ticks as the pictures leave, a 0.6 s fade, no logo boom.
  Not for calm or serious films as is: keep the vocabulary and the order, lower the density.
  **Effects must belong to the music** (his review of number 10, 2026-12-23: loose coin, clock and creak foley broke a
  deep, cinematic bed). Measure the song's spectrum first and keep effects near it: there, paper and coins sat 10 to
  40 dB over the song above 1 kHz. Every cue names the object that moves and its frame; no object, no sound. No tail
  crosses a cut unless the picture does. Take the spectrum of the passage he loves as the target for the rest.
- **AI elements and AI clips:** they arrive silent or with poor sound; add foley that matches what is seen
  (material, size, distance), room tone so it does not feel dead, and match one acoustic space across clips.
- **Screen recordings and UI:** real UI cues on clicks, toasts and scrolls; typing only where it is seen.
- **Product and 3D films:** the rules in 1b, sound from the motion (2b); for your team's own product reels, see the
  silent rule above.

## 2e. Tonal sound effects: score the edit in the song's key (from reel Dg0DmSZo3Vp, Multiply Sound, 2026-12-14)

Whooshes, risers, impacts and booms are noise. Tonal sound effects are short pieces of real music (a drone, a
melody, a chord progression, a tonal transition, a tonal hit) recorded in all 12 keys, so they stack on a timeline
like building blocks and sit under or around a licensed song without clashing. The point: the edit decides where the
emotion rises and falls, not the song's own roadmap ("the song's build, drop and end were already decided").

1. **Find the song's key first.** Many licensing sites list it. Otherwise estimate it: chroma from librosa (in
   earshot's venv, `~/.local/share/uv/tools/earshot/bin/python`) matched against the Krumhansl major and minor
   profiles, and check the top two answers against the track's opening bars by measurement. Write key and BPM in
   the cue list. Never guess.
2. **Four layers, one key** (the reel's set, the same as the "Film Score Blueprint" it sells):
   - **Drone or texture:** the atmospheric floor under a whole section; a low bed, never dead air (1, Space).
   - **Chord progression:** the emotional background that makes an edit feel scored; under the story, not the voice.
   - **Melody:** colour and personality on top, sparingly, on the moments that carry meaning.
   - **Tonal transition:** a pitched swell that hands over into the licensed song (or out of it) on a cut, instead
     of a hard music start. Also the intro and outro a song does not have.
   Plus tonal hits and shimmers on hero moments (1b, rule 9 and 14).
3. **Match the key, or a related one.** Same key is safe; the relative major or minor works for mood shifts. Label
   every file in the library Major, Minor or Universal (no clear third), as the pack does, so the pick is a lookup.
4. **Build before buying the sounds.** Order: (a) our own tonal set: render pitched sounds with
   `earshot sfx render <id> --pitch <note>` (bells, mallets, `pro_shimmer/*`, `pro_logo_sting/swell_sting` and swells
   carry a pitch parameter), and pitch-shift a real recording into the 12 keys with `librosa.effects.pitch_shift`
   (keep shifts within plus or minus 6 semitones so the timbre holds; use the next octave otherwise); (b) free tonal
   recordings with commercial licences from Openverse and Pixabay's "tonal" sound effects (read each file's licence);
   (c) only then a paid pack (section 3 row), and buying is the owner's decision.
5. **Mix:** tonal layers sit under the song while it plays (about 10 to 14 dB down), carry the section alone where
   the song is too much and silence is not enough, and the transition peaks on the cut, then hands over. Under a
   voice they duck like music (2c). Check by measurement: the song and the tonal stem must share the key's chroma
   peaks (compare their chroma means); a clash shows as a strong pitch class in one that is weak in the other.
6. **Deliver** the tonal layers as their own stem and their own track family in the editable timeline (4b, "tonal").

## 3. Sources (free and licence-safe only; never pay, never sign in for him)

| Source | What it is | Use |
|---|---|---|
| **Our SFX Library** `~/Downloads/Motion Graphics/SFX Library` | Sorted motion-graphics sounds (see memory sfx-library-workflow). | Whooshes, sub drops, risers, soft hits. Never its UI pops on product films. |
| **Openverse API** `api.openverse.org/v1/audio/` (WordPress/openverse-api, MIT) | Search over millions of CC and public-domain audio files, by API. | Real recordings an agent can search and download itself. Filter `license_type=commercial` (or `license=cc0`); record each file's licence and attribution in the project's `SOUNDS.md`; CC BY needs credit, avoid NC and ND. No key needed (anonymous: at most 240 results a query, so search narrow words: `deep whoosh`, `wooden block hit`). `GET /v1/audio/stats/` shows the sources: Wikimedia about 4.0M, Jamendo about 645k (music), Freesound about 592k (most of the usable SFX). Never filter `category=sound_effect`: Freesound files carry no category and drop out (tested 2026-12-06: 0 results against 240). `url` is a hq MP3 preview, fine for edits; the original WAV on Freesound needs a login, so skip it. When it finds nothing the site lists ccMixter, SoundCloud, Europeana and Free Music Archive: outside Openverse, check each licence by hand. |
| **earshot** `github.com/Leonxlnx/earshot` (MIT, CPU only) | Makes sound effects in code from plain words (922 designs, many learned from public-domain recordings), builds missing sounds from recorded parts, and LISTENS to files with a model to describe them. CLI, Python, MCP server (20 tools), Claude Code plugin and two skills (`earshot`, `real-sound`). | When nothing fits in the library or Openverse; whole sound kits for an app or film; its listening tool to check a mix in words. INSTALLED 2026-12-06 (`~/.local/bin/earshot`, uv tool, CPU only). Reinstall from GitHub, not PyPI (the PyPI name is another project). Commands (checked on v1.0.0; the reels showed 0.3): `earshot rank "<description>" <files>` and `match` pick which of several library or Openverse candidates fits (this is the "ears" the reels mean); `earshot sfx list`, `earshot sfx render <id> -o w.wav` (for example `whoosh_fast/crisp`), `earshot sfx check <file>` (clicks, clipping, truncation, DC, tails); `earshot kit init --preset calm|crisp|minimal|launch -o audio/kit.json` then `earshot kit render audio/kit.json --out audio/kit` (one sound per role: text, key, land, whoosh, snap, hit, tick, pop, with measured sync points; `kit audition` plays all in one WAV); `earshot forge <recipe>` and `build` for designs the bank lacks; `earshot critique film.mp4` and `earshot sheet film.mp4 -o sheet.png` for the check in section 4. |
| **Real SFX method** (Clipwing/skills `real-sfx`; public repo with no licence, so read the method, do not copy its code) | Finds every moment in a timeline (cue list, screen recording or the picture), places real recorded sounds on the exact frame at the author's level, keeps music and voice, outputs MP4 plus a separate SFX WAV plus a cue report and self-critique. Free `.skill` download at `clipwing.pro/skills/real-sfx`; also reads HyperFrames compositions. It only ships 78 CC0 UI sounds and never generates sound, so it needs a library (ours, then Openverse) for whooshes and hits. | The workflow to follow: cues, plan, mix, critique, levels. |
| EditAtlas/skills `sound-design` (Apache-2.0) | Same idea, tied to the EditAtlas service. | Reference only. |
| **Multiply Sound** `multiplysound.com` (@multiply.sound, about 194K on Instagram) | Paid tonal sound effect collections recorded with real players in all 12 keys, labelled Major, Minor or Universal: Vol 1 (696 sounds), Vol 2 (1,345), Vol 3 (1,116, with loopable "Story Loops"), Ambient Cinematic (1,000+), a Starter Pack (144) and a Drones and Textures pack (240); categories story loops, textures and drones, chord progressions, melodies, tonal hits, risers and transitions. Site says royalty free for client, YouTube, social and commercial work. Prices seen 2026-12-14 in INR: Starter Rs. 3,700, Vol 1 Rs. 18,700, Master Bundle Rs. 56,100. Free packs (24 to 72 sounds) are given out by comment keyword and sit behind a Mailchimp email signup. | The method (2e) is ours for free. Buying a pack, or giving an email for the free one, is the owner's decision; never sign up for him. |
| Pixabay sound effects, search "tonal" | About 100 free tonal hits, braams and drones under the Pixabay licence. | Free tonal layers for 2e; check each file. |

Order of use (the same three tools in all four sound reels, 2026-12-06): real recordings first (our library, then Openverse), `earshot rank` to choose between candidates, the Real SFX method to place them on the frame, earshot `sfx` / `kit` / `forge` only for what no recording covers, then the checks in section 4.

## 4. Mix and master

- Build with ffmpeg (adelay per cue, amix, one shared short reverb bus, sidechain duck under music if any).
- Everything under 120 Hz mono. Ticks and word sounds stay dry; only hits and tonal sounds go to the reverb.
- Product or motion reel for Instagram: about -14 LUFS integrated, true peak at or under -1 dBTP; check with
  `ffmpeg -af loudnorm=print_format=json` and `volumedetect`.
- Then `earshot critique final.mp4` (scorecard against 7 professional launch films: loudness, true peak, arc, ending,
  hits on cuts, onset density, spectrum, stereo, realness, with timestamped fixes; for a 3D motion film add
  `--profile ~/.claude/skills/sound-design/profiles/the-owner-3d-refs-2026-12-06.json`
  so it scores against the owner's own references; `earshot profile <films> -o <file>` builds a new one) and `earshot sheet final.mp4 -o sheet.png` (frames,
  spectrogram, events, loudness on one picture) so the mix is read, not guessed. `earshot sfx check` every
  generated take for clicks and clipping before it goes in.
- Always export: the mixed MP4, the SFX-only WAV stem, the music-only version when there is music, and a cue list
  (time, sound, source, licence).

## 4b. Hand the SFX over as an editable timeline (from reel Dej_tV7s5hN, 2026-12-06)

the owner finishes sound by hand, so a baked WAV is not enough: also give him the SFX laid out on tracks in his
editor, so he can nudge, swap or mute any cue. Installed here: Premiere Pro 2026 and 2027, After Effects, DaVinci Resolve.
0. **Follow his rules first.** The reel's method learns them from finished edits; the owner is not an editor, so
   for 3D motion films his reference reels replaced that (section 1b, 2026-12-06). For other kinds of edit, write
   new rules the same way: measure 3 or more references he picks and add them beside 1b.
1. Keep the plan as `cues.json` (time, frame, file, in point, length, gain, track, why). It is the single source.
2. Generate an **FCP7 XML (xmeml)** from it with Python: the picture on V1/A1 and SFX spread over A2, A3... (one
   track per sound family, no overlaps inside a track), clip gain per cue, absolute paths to the sound files.
   Families as the Work Louder breakdown lays them out: impacts and risers, whooshes, tonal, music (several
   tracks per family when layers overlap).
   Premiere (File > Import) and DaVinci Resolve (File > Import Timeline) both open it. Never write a .prproj by
   hand: the format is undocumented and breaks across versions.
3. Check the XML before handing it over: every path exists, clip count equals the cue count, starts and
   lengths match cues.json to the frame, frame rate matches the picture (30 fps unless stated).
4. Deliver the XML next to the mixed file, the SFX stem and the cue list. Files stay where the XML points.
Sources in his reel's method: Epidemic Sound and Artlist connectors need a paid subscription, so skip them; use
our SFX Library, Openverse and earshot (section 3), which cover the same need for free.

## 5. Report

What was placed where (timestamps), what was measured (LUFS, peak), what could not be found, and the 3 to 5
moments the owner should listen to. Never claim it "sounds great".

## Sound strategy by video type (measured 2026-12-23)

**Use the part of the song people are using.** Open the song's audio page on Instagram, take the sound of its top 5 to 10 reels and line them up. The part is proven when at least three reels play the same passage. Find its hit, put that hit on the video's turn, and work back to the start point. Never a store preview, never "the start of the song". Check that no sung words cover our voice, and that the account can use the song in the phone app.

| Type | Music | Effects per 10 s | Voice over music | Shape |
|---|---|---|---|---|
| Story | Sparse section with one hit | 10 to 15 | 14 to 20 dB before the turn, 12 after | A real stop of 0.4 to 0.8 s on the risk, the hit on the turn, let the end ring |
| Sales or service | Steady pulse, instrumental | 12 to 18 | 12 to 14 dB | Dull short sounds on the problem, warm longer ones on the answer |
| Teaching | Even bed | 8 to 12 | 13 to 16 dB | The same sound for the same kind of idea, a tick on each point, a stop before the rule |
| Launch | The song leads and builds | 15 to 25 | 3 to 8 dB, or no voice | Build from the first frame, stop 0.5 to 0.7 s, the name on the hit |
| Tool demo | Light bed or none | 20 to 35 with typing | 12 to 14 dB | The press is the loudest effect, keys 15 to 20 dB under it |
| Meme | The trending sound is the joke, untouched | 0 to 5 | Usually no voice | Cut on the sound's own moment |

- **Never dead silence between effects.** There is always a bed: music, room tone or tails. The only real stop is the one saved for the line that matters.
- **Every important sound has three layers:** air that starts 0.1 to 0.4 seconds early, a body on the frame, and weight underneath, all in one shared room so they ring out instead of stopping dead.
- **Repeats are never identical.** A run of pops climbs in pitch and moves with the object; keys vary in level.
- **Big moves always sound; small ones stay silent.** Presses, camera pushes, landings and scene changes get one. Words arriving, tint changes and logo holds do not.
- **Only the one big turn sits on the music's hit.** The voice sets the other cuts.
- Finish at about -14 LUFS, peak at or under -1 dB, and check a transcriber still reads every word. Claude cannot hear, so a person listens before anything is posted.

Layered recipes with files, trims, pitch and gain (pop, morph, slide, type, settle, turn): your team repo motion/social-videos/video-study/sound/SOUND.md section 5.


## Voice led story: how the parts lock (measured on reel Dd_t1ZhNAoR, 2026-12-28)

- **Cut to the word.** 19 of 25 cuts were within 0.15 s of a word starting. The object and its noun arrive together.
- **Take the music out on the problem line and on the last word.** There the bed fell by about 25 dB for a second. Two real stops in 95 seconds, so each one counts.
- **When the voice stops, effects tell the story.** In the wordless chat scene there was a hit about every 0.5 s: typing, waiting, sending. The bed comes forward there and sits back when the voice returns.
- About 13 hits per 10 s over the film, which matches the Story row above. Final loudness -14.2 LUFS.
- These are measurements; nobody here heard the file.

## Right creator first (the owner, 2026-12-24)
Before music, sound effects or direction: name the creator whose content has this video's tone and storytelling, take apart 5 to 8 of their closest reels, and brief from that. Never pick songs from charts alone. Learn the way, never re-create a video. Full steps: ~/.claude/memory/match-the-right-creator-first.md
