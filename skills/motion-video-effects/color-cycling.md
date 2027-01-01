# Color cycling (palette animation): motion from a still image

Source: reel DhFEonBgqIl (@dreamwieber, 2026-12-17, "The mind-blowing animations of Mark Ferrari"), watched frame by
frame on 2026-12-18; reference engine: Joseph Huckaby's Canvas Cycle (github.com/jhuckaby/canvascycle, demo
effectgames.com/demos/canvascycle). Mark Ferrari's scenes are his copyrighted art: study them, never reuse them. We
take the technique only and draw our own art in brand 3 (or the client's brand.json).

## What it is

One flat indexed image, no layers, no alpha, no video. Every pixel stores a NUMBER (a slot in a palette of up to 256
colours), like paint by numbers. Changing a slot's colour repaints every pixel that points at it, instantly and almost
for free. Rotate a RANGE of slots (shift each colour one slot along, wrap the last to the first) and the pixels that use
that range appear to move: water falls, waves roll, snow drifts, rain streaks, fog and clouds slide, fire flickers.

## The craft (what made Ferrari's work great and everyone else's look bad)

- **Cycling the whole palette gives a psychedelic mess.** Most 90s games drew the scene, picked some colours and set
  them cycling. That is the look to avoid.
- **Design the colour ORDER on purpose.** Give each moving element its own small range (the waterfall used about 7
  slots, 196 to 202) and paint that element so the slot numbers run in the direction of motion: slot 196 at the top of
  each streak, 202 at the bottom, repeating down the fall. When the range rotates, the light bands travel downward.
- **Hidden tracks.** For snow or rain, paint thin paths of slot numbers through the scene, mostly dark slots plus one
  bright slot (e.g. 9 dark + 1 snow in a 10 slot range). Rotation walks the single bright value along every path, so
  flakes seem to fall along tracks you can only see when you look at the index map.
- **Several ranges at different speeds and directions** in one image: falls fast, mist slow, surf back and forth
  (ping pong mode), so nothing moves in lockstep.
- **Time of day by palette swap.** The same index image with a different palette (morning, day, sunset, night)
  re-lights the whole scene; blend between two palettes over time for a living day cycle.
- **BlendShift** (Huckaby): fade each slot into its neighbour instead of stepping whole slots, so slow cycles stay
  smooth and the scene seems to hold more colours.

## How to build it (web, video or a reel)

- Data: an index map (`Uint8Array`, one byte per pixel), a base palette (256 RGB), and a list of cycles
  `{ low, high, rate, reverse | pingpong }`.
- Each frame is a pure function of time (fits the Prompt Motion build rule, `brand-film/PROMPT-MOTION.md`): for every
  cycle, `offset = (t * rate) mod (high - low + 1)`; build this frame's palette by rotating that range by `offset`
  (with BlendShift, lerp between the two neighbouring colours by the fractional part).
- Draw: write palette colours into an `ImageData` for the pixels whose index is inside any cycling range (precompute
  that pixel list once; static pixels are drawn a single time), `putImageData`, scale up with
  `image-rendering: pixelated`. Or upload the index map and palette as two textures to a WebGL shader and do the
  lookup on the GPU: one draw per frame, any resolution.
- Cost: tiny. A 640x480 scene is about 100 KB of data, and only moving pixels update; far lighter than video or a
  particle system, deterministic, and it loops perfectly when the frame count is a multiple of every cycle length.
- Making the art: paint with a limited palette (Aseprite, Pro Motion NG, Grafx2 support indexed colour and cycling),
  or quantise our own art to an indexed palette and then repaint the moving areas with ordered slot runs. Legacy
  Deluxe Paint files are Amiga IFF/ILBM; `lbmtool` (Huckaby) converts them to JSON.
- Reduced motion: stop the cycles and show the base palette.

## Where it fits our work

- Ambient motion on a hero, a 404 page, a loading screen or a portal header that costs almost nothing to run.
- Brand films and reels with a pixel art or retro chapter; a day to night palette move as a transition.
- Explaining "small budget, clever system" ideas: it is a strong visual story in itself.
- Not for: photographic scenes (it needs designed indexed art), or anywhere the brand would read as a game.

## The reel itself is a format worth copying (technique explainer)

1. Hook: the finished effect at full screen, a line saying who and why it is remarkable.
2. The constraint: why it existed (little memory, 256 colours), with an empty palette panel filling in.
3. The mechanism made visible: zoom an inset into a few pixels and show their slot NUMBERS (an 8x8 index map), then
   the palette panel with the relevant range outlined and labelled.
4. The wrong way first (cycle everything, psychedelic), then the right way (one planned range), so the viewer feels
   the difference.
5. A second, harder case revealed the same way (snow on hidden tracks shown as a lit path diagram).
6. A third variation (palette per time of day), then the takeaway line and the follow card.
Burned in captions in a small mono face, a small corner label naming each scene, panels as dark translucent cards.
