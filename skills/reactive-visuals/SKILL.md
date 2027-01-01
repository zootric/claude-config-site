---
name: reactive-visuals
version: 1.0.0
type: reference
description: |
  Real-time reactive visuals in the browser: turn any image into a 3D particle "sand" point cloud (depth map, one
  grain per pixel, curl-noise flow on the GPU), drive it from music (kick, snare, hat, low, mid, high mapped to
  effects on the beat) and let people play it with their hands or head on a webcam, or with mouse, keyboard and touch.
  Also the offline route for music-synced visuals in reels. Triggers: "audio reactive", "music visualiser",
  "visualizer", "react to the beat", "particles from an image", "image to particles", "point cloud", "depth map",
  "hand tracking", "webcam control", "gesture control", "MediaPipe", "Depth Anything", "VJ visuals", "DJ visuals",
  "interactive installation".
source: "Reel by @be.of.dao (DAO), Substance 1.0, shared by the owner 2026-12-13 (instagram.com/reel/DgwEtCaOvqA)"
license: house-authored
---

# Reactive visuals: image to particles, music and hands

Learned from @be.of.dao's reel (2026-12-13) launching **Substance 1.0**, a free browser prototype: load any image and
it becomes 3D sand; load a track and the kick, snare, hats, lows, mids and highs move it on the beat; or play it live
with your hands and head on a webcam, or mouse and keyboard. No download, no account. The creator says how it is
built: depth map per image, a point cloud with one grain per pixel, flowing noise on the graphics card, WebGL,
MediaPipe for hands, Depth Anything for depth. Substance itself is the creator's own design; its link is handed out by
comment keyword and was not verified. We do not use it: we build the same thing from free parts, below.

What the reel showed on screen (worth copying as patterns, not pixels):
- A HUD around the canvas: name and version top left, the current mode top centre (DRIFT, GATHER, RELEASE), a clock,
  a level meter, small readouts per signal.
- A webcam panel: depth-style grey camera view, both hands boxed and labelled (open amount, speed, x and y per hand,
  "grip" when a fist closes), a head marker, a waveform strip along the bottom.
- An audio panel: play and scrub, file name, "Load a track", six band toggles with live level bars (KICK, SNARE,
  HAT, LOW, MID, HIGH), three routing chips (KICK to SCATTER, MID to RAKE, LOW to AIR) and an AUTO switch.
- Shapes: a sphere that tears into flowing filaments, a sculpted skull, a face and a bust as dense coloured sand.

## When to use it

Music artists, DJs, labels, producers and events (live sets, release pages, visualisers for a track), launch and
campaign pages where the product or key art dissolves into sand, exhibition and retail installations with a camera,
a playful interactive hero for one brand. ONE signature effect per site (see design-resources, "Ten signature
effects"); this is heavy, so it is the whole idea of a page, not a garnish. Not for portals or app screens.

## Stack (all free)

| Job | Use | Licence and notes |
|---|---|---|
| Depth from any image | Depth Anything V2 **Small** in the browser via transformers.js: `pipeline('depth-estimation', 'onnx-community/depth-anything-v2-small')`, WebGPU when present, WASM otherwise | Code Apache-2.0, Small weights Apache-2.0. **Base and Large weights are CC-BY-NC-4.0: never in client or paid work.** For a fixed hero image, bake the depth map once offline and ship it as a PNG; run the model in the page only when visitors upload their own image |
| Rendering | Three.js `Points` + `ShaderMaterial` (R3F inside React), or OGL for a lone effect | MIT |
| Persistent flow (scatter and return) | GPGPU ping-pong: `GPUComputationRenderer` (position and velocity textures) | Ships with Three examples |
| Hands and head | MediaPipe Tasks Vision (`@mediapipe/tasks-vision`): HandLandmarker (21 landmarks per hand, up to 2 hands), FaceLandmarker for head pose | Apache-2.0. Self-host the .task model files and wasm, do not hot-link |
| Music | Web Audio API: `AudioContext`, `AnalyserNode`, decoded local file or `<audio>` element | Built in |

## 1. Image to point cloud

1. Downscale the image to the grain budget: about 512 px on the long edge on desktop (roughly 150k to 260k grains),
   256 px on phones (about 40k to 65k). One grain per pixel of THAT size, never of the original.
2. Get the depth map (baked PNG, or the model on upload). Normalise to 0..1 and smooth lightly (a small blur) so edges
   do not tear into spikes.
3. Geometry: a grid of points with a `uv` attribute only (plus a random seed per grain). Do the work in the vertex
   shader: sample the colour texture and depth texture at `uv`, position = `vec3((uv - 0.5) * aspect, depth * relief)`.
4. Drop background: discard grains whose depth is under a threshold or whose alpha is 0, so the subject floats.
5. Points: `gl_PointSize` with size attenuation, round soft sprites in the fragment shader, depth write on for solid
   sand, additive blending only for glow looks (glow is a tell: a written brand choice only).

## 2. Motion: drift, gather, release

- **Stateless flow (cheap, start here):** offset each grain by curl noise of its home position plus time:
  `pos = home + curl(home * freq + t * speed) * amp`. Looks like flowing sand, costs nothing, cannot remember a scatter.
- **Persistent flow (for scatter and return):** GPGPU textures hold position and velocity; each frame
  `vel += curl(pos) * flow + (home - pos) * spring + impulses; vel *= damping`. A kick adds an outward impulse, the
  spring pulls the image back together.
- **Modes, as in the reel:** DRIFT (flow only, spring on), GATHER (pull every grain toward a point or into a sphere),
  RELEASE (spring off, scatter outward). Switch with gestures, keys 1 to 3, or buttons.
- Sphere shape: put homes on a Fibonacci sphere and blend between image homes and sphere homes with one uniform.

## 3. Music: bands, onsets, routing

1. `AudioContext` only after a user gesture (autoplay policy). Decode the file locally; nothing is uploaded.
2. `AnalyserNode` with `fftSize` 2048, `smoothingTimeConstant` about 0.6; read `getByteFrequencyData` each frame.
3. Bands (bin = freq / (sampleRate / fftSize)): LOW 20 to 150 Hz, MID 150 Hz to 2 kHz, HIGH 2 to 16 kHz.
4. Onsets for the three drums: spectral flux (the sum of positive change from the last frame) in KICK 40 to 120 Hz,
   SNARE 150 to 250 Hz plus 2 to 6 kHz, HAT 6 to 12 kHz. Fire when flux beats its own running mean over about one
   second times 1.4, with a 120 ms refractory gap so one hit fires once.
5. Envelopes: fast attack, slow release (`env = max(level, env * 0.9)`), so grains jump on the hit and settle.
6. Routing (the reel's defaults, a good start): KICK to SCATTER (outward impulse), MID to RAKE (a directional comb
   displacement across the image), LOW to AIR (lift and float amplitude), HIGH to sparkle (point size and brightness),
   SNARE to a snap of the noise field, HAT to fine jitter. Each band toggle on or off, each route remappable.
7. AUTO: drift on its own with a slow mode cycle when no track and no hands are present.
8. Push the levels into shader uniforms once per frame; never read audio data inside the shader loop.

## 4. Hands and head (webcam)

1. Camera only after a clear "Use my camera" button; show that it is on and a Stop control. Frames stay on the device,
   nothing is recorded or sent. If permission is refused, fall back to mouse, keyboard and touch with a short note.
2. `HandLandmarker` and `FaceLandmarker` with `runningMode: 'VIDEO'`, GPU delegate, `detectForVideo(video, now)` once
   per animation frame (skip a frame on slow devices; 15 to 30 detections a second is plenty).
3. Signals per hand: position (palm centre, mirrored), openness (mean fingertip to wrist distance divided by palm
   size), grip (openness under a threshold), speed. Two hands: span between palms. Head: yaw and pitch from the face
   transform, or the nose position for a simple version.
4. Smooth every signal (a One Euro filter, or a lerp at about 0.2) so the sand does not jitter with the tracker.
5. Mapping that reads instantly: open palm releases, fist gathers, a moving hand is an attractor or a wind, two hands
   apart zoom, head turns orbit the camera.
6. Show the small preview with boxed hands and live numbers (the reel's panel): people learn the controls by seeing
   the system read them.
7. Mouse and keyboard parity: pointer is the attractor, hold to gather, release to scatter, keys 1 to 3 for modes,
   space for play and pause. Touch: drag and long-press do the same.

## 5. Offline route: music-synced visuals for reels

Same scene, deterministic: compute band envelopes and onsets per video frame from the track first (OfflineAudioContext
or ffmpeg plus a small script), store them as JSON, then render frame by frame with a fixed time step and a fixed
seed, captured with puppeteer and encoded H.264 (the logo3d capture route in design-resources). The owner records any
voice; the sound and the mix stay with sound-agent and the /sound-design skill. Logos stay exact: the particle look is
an effect over the official file, never a redraw.

## Rules that always hold

- **Flashing:** beat-driven brightness can flash. No more than three flashes a second (WCAG 2.3.1); keep big
  brightness jumps out of the kick route, and offer a calm mode.
- Poster still first, the effect loads after (dynamic import, models lazy loaded after first interaction).
  Reduced motion: the still image with a gentle depth parallax at most. Pause on `visibilitychange` and off screen.
- Grain budget per device class; measure frame time and halve grains if it stays over 20 ms.
- Sound never autoplays; visible volume and mute. The 10 UI states still apply (loading the model, no camera,
  permission denied, unsupported browser without WebGL).
- Uploaded images stay in the browser; say so on the page.
- Accessibility: every control is a real button with a label; the visual is decorative to screen readers, with a
  text description of what it does.
