---
name: blender-3d
version: 1.1.0
type: workflow
description: |
  Make photoreal 3D films, product reels, hero films and stills in Blender on this Mac: the pipeline we proved
  on the your team hero film and the a client project product reel (Cycles from the command line, playblast for motion,
  stills for look, one final render, crop audits, silent masters), the asset sources (Megascans on Fab, CC0),
  the AI 3D toolbox (Blender MCP, TRELLIS.2, Nerfstudio) with when each one fits, and real place import (city,
  terrain and site context from map data, with its licence rules), plus shading recipes such as a photoreal
  planet or globe (surface, cloud shell, volume atmosphere, city lights). Use for any 3D product
  reel, hero film, 3D scene, product render, image-to-3D or photo-to-3D task. Not for 3D on a web page: that is
  the threejs-* skills and /design-resources.
---

> **Mandatory first read for any motion work: `~/.claude/skills/brand-film/PROMPT-MOTION.md`**
> (the Prompt Motion method, 2026-12-18): brief in seven blocks (inputs, direction with one concept and a banned list,
> structure on a beat grid, build, sound, gotchas, start), then plan, check, fix: three ideas with stills, a beat
> table with a reason per beat, a contact sheet and transition strips before the full render, one fix at a time with
> frames as proof. Every frame a pure function of time. Applies in every project, ours and clients'.

> Sound for this work (SFX, music, mix) is done with `/sound-design` and sound-agent. This skill only notes where sound goes.


# Blender 3D production

Read before any Blender, product render, 3D film or image-to-3D work. Web 3D (Three.js, R3F, scroll scenes) is
the `threejs-*` skills plus `/design-resources`; this skill is offline rendering.

## 1. The pipeline (proven 2026-12, hero film and a client project)

1. **Build in Python, render from the command line.** `Blender -b --factory-startup -P scene.py -- <quality> <out_dir> <f0> <f1>`.
   One script owns the model, materials, lights and camera; quality presets in the script (`previz`: half res,
   ~10 spp + OIDN; `preview`; `final`: full res, ~200 spp, NO blur: depth of field, motion blur and bloom all off, the owner 2026-12-06). Frames as numbered PNGs, rendered in
   resumable chunks (skip frames that already exist), never one long job that a crash loses.
2. **Approval order, never skipped:** playblast or previz for MOTION, then a few full-quality stills for LOOK,
   then ONE final render. Never render the whole film at final quality to find out the motion is wrong.
2b. **Draft first, polish second (the owner, 2026-12-06, every motion, video, film, animation and 3D piece; idea from
   reel De_s0cqSj0n, NullMotion).** Before any polish, build every section of the piece (hook, reveal, product, proof,
   end card, or each beat of the plan) as a plain DRAFT: black and white, one system font, flat grey shapes or greybox
   geometry, the real timing, one simple move per element. Show the drafts in order against the timeline (a contact sheet
   plus a low resolution MP4, or the section drafts side by side) and get approval of the idea, the order and the timing.
   Only then polish: brand colour and type, real elements, light, texture, 3D. The polished piece keeps the approved
   timing, and a story or timing change goes back to the draft, never into the polished build. In 3D the draft is the greybox playblast:
   grey materials, one light, final camera and timing, per section.
3. **Audit with crops, not the contact sheet.** Pull full-resolution frames at every key moment and zoom into
   textures, edges, seams, text and logos (moire, seams on radial/tangent maps, blown highlights, smeared
   denoise). A preview's denoise smear is not a final's; check finals at final samples.
4. **Encode:** H.264 High, yuv420p, BT.709 tagged, CRF 14 to 18, faststart, 30 fps.
5. **Product reels are delivered as two files: a silent master and a music-only version, never sound effects**
   (the owner does the sound himself, 2026-12-06). Reference music cut from someone's reel is for review only,
   never for posting.

## 2. Running on this Mac

- **One 3D render on the whole Mac at a time** (the owner 2026-12-13), across every session and project. Two
  renders pushing CPU and GPU together restarted the Mac on 2026-12-07. Before launching Blender run
  `~/.claude/scripts/render-queue.sh status`. If the slot is free: `start <project> hold` (multi-render jobs) or
  `run <project> -- <cmd>` (one script), and `done <project>` when finished. If busy: plan, build and test scenes
  without rendering, `join <project> "<note>"`, and start only when it is your turn (queue = request order). Never
  pause or kill another project's render. No render farm (2026-12-06).
- **Fastest device, never CPU-only by default.** GPU (Metal) passed a supervised test on 2026-12-13 and was about 4x
  faster than CPU on the hero film; scenes with heavy 4K textures can run slower in CPU+GPU hybrid, so time one
  frame per scene on GPU alone and on GPU+CPU and use the winner. Tile 256, `taskpolicy -c utility`, resumable
  renders. If the Mac restarts during a GPU render, check /Library/Logs/DiagnosticReports for WindowServer watchdog
  files and update the global memory one-3d-render-at-a-time.md.
- Keep the Mac awake with `caffeinate -dimsu -t <seconds>` and check the pid is alive on every check-in.
- Time a real chunk before giving a finish time (final a client project: ~15 s a frame at 1080x1920, 200 spp). Give
  honest times and update them when the measurement changes.

## 3. Assets

- **Megascans on Fab** (free, Standard License, no redistribution): photo-scanned surfaces and props; 4K texture
  sets preferred, raw glTF packages can be partial (check the maps). Record each asset in the project's
  `LICENSES.md`. the owner must be signed in to Epic; never sign in or accept terms for him.
  Update 2026-12-21 (reel DfsU5Q2OrYb, @renderrides): the WHOLE library (23,000+ scans) is free on Fab again, no end
  date announced and none promised; buyers since 1 Jan 2025 are refunded to their Epic balance. The new terms allow AI
  training on every Quixel asset, so popular scans will echo through AI generators: art-direct sets (light, grade,
  layout, our own hero objects), never stock scans as they come. Raw scans are not CC0: for a public web bundle
  (Three.js) check Fab's redistribution terms first, or use CC0 (Poly Haven) or bake into our own textures.
- Free CC0 HDRIs, textures and models (Poly Haven and similar) may be downloaded without asking; never paid.
- The brand logo is never redrawn: use the real vector files and prove the match with an overlay.

## 4. AI 3D toolbox (from reel Dfht817u9yA, 2026-12-06; verified on GitHub)

| Tool | What it does | Fits | Limits here |
|---|---|---|---|
| **Blender MCP** `github.com/ahujasid/mcp-for-blender` (GPL-3.0, active) | MCP server plus Blender addon: Claude creates and edits objects, materials and whole scenes in a RUNNING Blender, reads the scene, can run Python in it, pulls Poly Haven assets and AI-generated models. | Fast blockouts, look development, set dressing, trying layouts live with the owner watching. | INSTALLED 2026-12-06 (user-level MCP server `blender`, telemetry off; addon enabled and saved in Blender 5.2 prefs; it auto-starts its server on port 9876 when the Blender GUI opens. If `open -a Blender` fails with -600, start `/Applications/Blender.app/Contents/MacOS/Blender` directly. Open the GUI only for an MCP session and quit it when done (the renders never need it). Poly Haven is a per-scene switch: set `bpy.context.scene.blendermcp_use_polyhaven = True` in each new file; paid generators (Tripo, Hyper3D, Meshy, fal) stay off). Interactive GUI Blender only; batch finals still go through the command-line pipeline above. It runs arbitrary Python inside Blender, so save the file first and never point it at untrusted prompts. Turn telemetry off. Only one MCP server instance at a time. Install (needs his OK): `claude mcp add blender uvx mcp-for-blender`, then `uvx mcp-for-blender install-addon`, restart the app. |
| **TRELLIS.2** `github.com/microsoft/TRELLIS.2` (MIT, model on Hugging Face `microsoft/TRELLIS.2-4B`) | One image in, a detailed textured 3D model (PBR materials) out. | Props, background objects, quick product blockouts from a reference image or a ChatGPT render. | Linux and an NVIDIA GPU with 24 GB or more only: it does not run on this Mac. Use the free Hugging Face Space demo for tries; never rent a GPU without the owner. Hero products are still modelled by hand to match references exactly. |
| **Nerfstudio** `github.com/nerfstudio-project/nerfstudio` (Apache-2.0) | Photos or a video of a real place or object become a full 3D scene (NeRF, Gaussian splats). | Real locations and real objects captured on a phone, as environments or reference. | Built for NVIDIA CUDA; on this Apple Silicon Mac it is not practical. Check for a Mac-native splat trainer before planning on it. |
| **Lupa AI connector** `https://mcp.lupa.art/mcp` (paid platform, lupa.art; reel DgwnFEqRNiw, @anya_forda, 2026-12-13) | Custom connector in Claude (Customize, Connectors, Add custom connector). Photo plus "create a 3D model of this object" runs `lupa_generate_3d` (Tripo H3.1, 4K texture, up to 1M faces, 1 to 4 min); export GLB, USDZ, OBJ, STL or SKP. | Same jobs as TRELLIS.2, inside a chat. | NOT added: about 115 tokens a model, plans from about EUR 16 a month, 200 trial tokens with watermarked downloads. Same route already here: Blender MCP `generate_3d` (one textured object from text or an image, lands in the open scene; may spend a generator credit, so ask first) or the free TRELLIS.2 Space. Connector or credits only on the owner say. |

Image to 3D order: free TRELLIS.2 Space first, then Blender MCP `generate_3d` with his OK, never a new paid connector.
Ask for GLB (keeps PBR textures; OBJ and STL are geometry only), import, check `world_bounding_box`, scale to real size
and put it on the ground before anything else.

Rule of use: AI-generated meshes are raw material. Retopologise or clean them, re-texture with scanned or
brand materials, and hold them to the same photoreal bar as hand-built work.

AI render pass: a viewport screenshot in, a photoreal still or a short clip out (reel DgzS9DltS09, @anya_forda,
2026-12-13: a coloured SketchUp kitchen screenshot plus "Create a realistic render of this kitchen using LUPA" through
the Lupa connector gave a warm sunset render; Lupa "Space Motion" then cut five stills, four of them close-ups, into a
9:16 video of three slow cuts such as "Slow Turn", for 400 tokens; image renders cost about 15 to 30 tokens each).
- What it is for: a look preview on top of an approved greybox or clay draft (step 2b), mood frames for a pitch, an
  interior or venue concept before the real lighting is built. It shows the owner the light and materials cheaply;
  it is not a final.
- Our route, no new connector: the stills come from ChatGPT in his Chrome (upload the viewport or Workbench
  screenshot as the structure reference, name the light and the time of day, ask for no text); with the scene open
  in Blender, Blender MCP `generate_image` finishes the camera's shot as a still and `generate_video` re-renders its
  animation as realistic video, both only when he asks (they spend money or credits). A walkthrough clip from stills
  is otherwise our own Blender camera animation: real slow moves, one per cut, 9:16 for reels.
- Limits: the AI repaints, so geometry, proportions, small details and logos drift. Never use it for a hero product
  final (finals stay command-line Cycles, matched to the references); logos are composited from the real vectors.
  AI video tends to add depth of field and motion blur, which product films never carry, so check every cut at
  full size. Label AI content as AI where the platform asks.
- Floor plan to walkthrough (reel DgfJuu8tQkv, @opusjake, 2026-12-13; buyers: estate agents, interior studios,
  builders, off plan developers). Steps: (1) the plan image to Blender MCP: trace walls at real scale from one known
  dimension (a door is about 0.9 m), extrude to about 2.7 m, cut door and window openings, clay material, return a
  preview to check against the plan; (2) the camera path: a line over the plan becomes a curve, camera on Follow Path
  at eye height 1.5 m, about 24 mm, easing to a slow drift in every room, with a Track To empty so it looks ahead,
  not at the floor; render that as a clay playblast (the driving video); (3) one still per room from ChatGPT with the
  clay frame as the structure reference and the SAME material line in every prompt (e.g. charred timber, clay plaster,
  pale oak, morning sun) or one named style (japandi, scandi, noir luxe, brutalist, art deco, coastal, loft);
  (4) the film: either real Cycles (materials and lights built to match the stills, the proper deliverable), or an AI
  video pass driven by the clay move with the first room still as start frame and the last as end frame ("follow
  the camera path, keep layout, materials and lighting consistent"); the reel used Higgsfield MCP with Seedance 2.5
  (paid credits; build-before-buy row), ours is Blender MCP `generate_video` only when the owner asks. Check every
  room against the plan (AI moves doors, windows and proportions) and label it a concept walkthrough, never the as
  built home.


## 4b. Film-making lessons (from mromidev/claude-blender-skills, MIT, reel DgbF1pRxmCZ, 2026-12-06)

Three proven workflows: `blender-film` (10 s night FPV drone flight through a city), `blender-car-film` (20 s
snowy-night car story) and `blender-forest` (a realistic forest with a car, rebuilt from a long tutorial). Read the
repo's `skills/<name>` scripts when a shot needs one of these steps; adapt, do not paste, and do not install them as
skills here (this file already carries their lessons). Their needs: Blender 4.4 or newer, Python 3 and ffmpeg, numpy
and scipy for the physics and sound steps; Windows `.ps1`/`.cmd` helpers have shell equivalents; on this Mac Cycles
runs on Metal. The 20 s car film took about 20% of a weekly Claude limit: plan big films against the limit.
- **Rebuild from a tutorial** (`blender-forest`): give Claude a long tutorial (1 h or more, free assets) instead of a
  prompt; it reads the transcript, captures the reference frames, writes `PLAN.md` with every shot and stage, then
  builds stage by stage with a test still next to the reference after each one. A sub-agent measures each reference
  shot (camera height, lens, fisheye, speed, cuts) and the cameras are built from those numbers.
- **Own tools instead of paid add-ons**: their own Geometry Nodes scatter (560k to 730k instances) and their own car
  rig (wheels spin by distance, front wheels steer, body bounce) replaced paid add-ons. Do the same before buying one.
- **Every downloaded asset is checked**: virus scan, list the archive, open each `.blend` with `--disable-autoexec`
  and look for embedded scripts before it goes into a scene.
- **Storyboard before Blender**: shot list with timing, camera, hero position and the feeling per shot, turned into
  one image sheet that every later decision is checked against. Do not touch Blender until it is approved.
- **Find real models, build only simple things**: downloaded hero models (Poly Haven CC0, Sketchfab CC BY with
  credit) scaled to real size; Claude builds roads, walls, simple buildings in Python. Bake external assets into the .blend.
- **Motion from physics, not hand keys**: simulate the move (gravity, drag, constraints), put it on a path with the
  offset keyed per frame; attitude from physics (thrust axis = acceleration + gravity, nose along velocity, bank into
  turns, flare when braking). Wheels roll by distance divided by radius.
- **Pivot early**: if a hero with limbs looks stiff, swap the hero and keep the set, camera and path.
- **Realism pass**: AgX view, thin haze volume, broken texture repeat, wear, dirt at wall bases, run-off streaks.
- **Night reads as night**: practical lights light the scene, not the sky; window masks from the facade roughness
  map (glass is smooth), a random lit subset; fog with a touch of emission; wet surfaces with puddles.
- **Camera like an operator**: Shakify (free add-on, real recorded shake) instead of procedural noise; 180-degree
  rule; stronger depth of field on wides; lens look (bloom, slight distortion and dispersion) instead of a heavy grade;
  if grading, shadows neutral blue and highlights warm, never green or purple.
- **Render speed**: benchmark first (128 samples + denoise matched 256 samples, 51 s to 28 s a frame), adaptive
  sampling + denoise, fewer bounces at night, BAKE particle caches to disk (158 s to 6 s a frame), Persistent Data on,
  camera and distance culling, remove hidden duplicate geometry, lighter LODs far away, render only the frames the
  edit uses. No colour grade by default: the look comes from the lighting.
- **Never render inside the live GUI Blender** (it crashes); render background Blender from a saved file, absolute
  output paths only. Work on copies before re-running non-idempotent scripts.
- **After the render**: every frame exists, no black or broken frames (brightness per frame, jumps only at planned cuts).
- **Clay build-up reveal**: on a fresh copy, everything white clay, camera frozen, pieces drop in one by one; a great
  "real 3D" proof and thumbnail.
- Their live bridge listens on 127.0.0.1:9876, the same port as Blender MCP: use Blender MCP, never both.

## 4c. Blender Skills pack (arjun988/blender-skills, MIT, v1.3.0, reel DfUBU1tPVZn, 2026-12-06)

94 specialist skills that drive Blender through the SAME Blender MCP we run (ahujasid, port 9876). Kept as a
reference library at `~/.claude/vendor/blender-skills/.claude/skills/` (not installed as 94 global skills, so the
skill list stays clean). Refresh: `cd ~/.claude/vendor/blender-skills && git pull`.
- Read `blender-director/SKILL.md` first for any live MCP build: it plans the job and routes to the specialists
  (model, UV, materials, lighting, render, export) with a todo list, like a technical art director.
- For our product reels and hero film, read only what the task needs: `realistic-style`, `lookdev`, `materials`,
  `texture-workflow`, `hard-surface`, `lighting`, `camera-cinematography`, `rendering`, `compositing`,
  `animation`, `qa-review`, and `references` (its reference-image matching loop: camera match, geometry, materials,
  light, screenshot comparison until it matches).
- Ignore the game-genre, horror, anime and engine-export skills unless a game or engine job comes in.
- Our rules still win: final renders from the command line (section 1), photoreal bar, exact logos.

## 4d. Characters and motion toolbox (reel Dgc9KO2xCIL, Jake Austin "14 free repos", 2026-12-07; verified on GitHub)

For figures that must move (the hero film's hall people, product reels with hands or a presenter). Nothing installed
yet: install a piece only when a shot needs it (free, so no need to ask; never an account or paid tier without him).

| Tool | Use here | Licence, limits |
|---|---|---|
| **Rigify** (built in) | First choice to rig any humanoid or mannequin. | Ships with Blender. |
| **GameRig** `Arminando/GameRig` | Rigify extension for clean, engine-friendly rigs when a figure goes to three.js or a game. | GPL-2.0 add-on, free. |
| **BlenRig** `jpbouza/BlenRig` | Film-quality auto rig and skinning with a full face system, for a close-up hero character. | GPL-3.0 add-on, free; heavy, only for close-ups. |
| **FreeMoCap** `freemocap/freemocap` | Record real moves with ordinary webcams or a phone video (the owner acts a walk or a gesture), export to Blender. Best route to natural motion on this Mac. | AGPL-3.0 desktop app, runs on macOS. Use the output, do not ship its code. |
| **Mixamo LLM Mocap** `squall01337/mixamo-llm-mocap` | Any locked-camera video to a Mixamo rig, agent run end to end via Blender MCP. | MIT, but needs CUDA ~8 GB (GVHMR): NOT on this Mac. Mixamo characters need an Adobe login (his). |
| **Rokoko Studio Live** `Rokoko/rokoko-studio-live-blender` | Live mocap stream and retargeting between rigs. Its retarget panel is useful even without a suit. | LGPL-3.0 add-on; live stream needs the Rokoko Studio app and an account (ask first). |
| **Jiggle Physics** `naelstrof/blender-jiggle-physics` | Real-time secondary motion on bones: cables, straps, antennas, soft parts, a key fob swinging. Bake before the final render. | GPL-3.0 add-on, free. |
| **glTF-Blender-IO** (built in) | Export to the web (three.js) as .glb. | Apache-2.0, ships with Blender. |

Skipped on purpose: **mcp-blender-agent** (PoBruno, MIT, 46 stars): a second Blender MCP; we run ahujasid's Blender MCP
and only one bridge at a time. **Effekseer** (game particle editor, not Blender; use Geometry Nodes or Blender
particles). **VRM add-on** (anime and VTuber avatars) and **Godot** (game engine): no use for our work.

Rule: motion from real captures or physics, never stiff hand keys on a human (see 4b "pivot early").

## 4e. Real places: city, terrain and site context (reel DgP2DH5M3zm, @conceptstudio3d, 2026-12-13)

When a shot or a web site plan needs a REAL place around it (an estate in its neighbourhood, a city flyover, a
location hero), import it from map data instead of modelling it. The reel imported a 1.2 x 1.2 km radius of Shibuya
(198 photo textured tiles, every tower at real height) in 21.6 s; by hand it is a week of reference photos.

| Tool | What it gives | Status here |
|---|---|---|
| **BlenderGIS** `domlysz/BlenderGIS` (GPL-3.0, about 9.8k stars) | OSM buildings and roads, SRTM terrain, web basemaps draped on terrain, georeferencing. | Free; install when a job needs it (no need to ask). First choice. |
| **Blosm base** `vvoovv/blosm`, free download on Gumroad (GPL) | OSM buildings with roof shapes and floors, roads with width, water and forests, ~30 m terrain, GPX tracks; the repo title also lists Google 3D cities. Pro (paid) adds texture baking for 3D Tiles and textured buildings. | Free base only. Pro needs the owner. |
| **Concept Studio OSM** (conceptstudio3d.gumroad.com, USD 49, closed source, Blender 4.2+, Mac and Windows) | Map picker (rectangle, path, address and radius), Google Photorealistic 3D Tiles with your own key, its own no key photo mesh, OSM, SRTM, Esri or Sentinel-2 imagery; crop to area as tiles arrive, quality by ring (2.5x the area for a fifth of the download, per the listing), flatten pad, sun at real solar position with a keyframed shadow study, "make buildings react to light" (3D Tiles ship unlit), sub-centimetre georeference, credit lines burned into renders, 3x3 neighbouring areas (v3.5). The reel's "one plugin, nine programs" (SketchUp, Unreal, C4D, Maya, 3ds Max, Unity, Rhino, Houdini) is not on the listing: unverified. | NOT bought. Only with the owner OK for a paid job that needs real city context fast. |

Rules for any map data:
- **Credit every render**: "© OpenStreetMap contributors" (ODbL), Google's attribution for 3D Tiles, "Sentinel-2
  cloudless by EOX" (CC BY 4.0). SRTM terrain is public domain. Record each source in the project's `LICENSES.md`.
- **Google Photorealistic 3D Tiles** only through our own Google Maps Platform key (his account and billing; ask
  first) and under Google's terms, which restrict storing or caching tiles: check them per client deliverable.
- **Esri World Imagery** has stricter commercial terms: prefer Sentinel-2 for client work.
- **A photo mesh with an unstated source** (Concept Studio's no key mesh) stays out of client work until its source and
  licence are confirmed.
- Borrow the good ideas whatever tool is used: crop tiles to the area, full detail near the subject and coarser rings
  outward, fix the unlit tile materials so they take our sun and HDRI, flatten a pad with a sloped edge for the new
  building, and drive the sun from the real date, time and latitude (a one-click shadow study is a strong pitch for
  property clients). Photogrammetry tiles are background context: the hero building is still modelled to our photoreal
  bar, and for the web the context is decimated and baked into the site plan GLB (design-resources, "Interactive 3D
  site plan").

## 4f. Recipe: a photoreal planet or globe (reel DfjumjjPz16, @habelfx, "Rendering Earth", 2026-12-13; values read from frames)

All built in nodes, no add-on. Direction first: the SOP "Directing video and imagery", "Planets, globes and space".
1. **Planet:** UV sphere, subdivided (or Subdivision Surface) until the rim is smooth at final res. Camera tight, about
   80 mm, framed so the limb crosses the frame as a horizon or a crescent.
2. **Light before texture:** one Sun lamp, black world. The reel landed near Strength 4.2 and Angle about 40 degrees;
   Angle softens the terminator, so raise it for a gentle falloff and lower it for a hard edge. Rotate the sun until
   the crescent tells the story; re-aim it at the end ("art direct the light").
3. **Surface:** Principled BSDF. Earth colour map (equirectangular, 8K to 10K; the reel used `earth_color_10K.tif`)
   into Base Color; the same map through a Color Ramp into Roughness (by eye: oceans glossy, land rough); a Bump node
   fed by the map (or a real elevation map) into Normal for relief.
4. **Clouds:** duplicate the sphere a little larger (about 1 to 2 percent, check the gap at the rim), new Principled
   material, white base, the clouds map (`earth_clouds_8K.tif`) through a Color Ramp into Alpha; crush the ramp's
   white stop inward so clouds read solid and thin haze drops out.
5. **Atmosphere:** duplicate again, slightly larger still. Delete the Principled BSDF, add Volume Scatter into the
   material's Volume socket, Henyey-Greenstein, raise Density, tint pale cyan (the reel used #A9E7E1). This gives the
   blue rim glow where the sun grazes the edge.
6. **City lights (our addition, not shown in the reel):** NASA Black Marble map into Emission Color, masked to the
   night side (a Dot Product of the surface normal with the sun direction through a Color Ramp), kept dim so the
   lights read as specks, never a glow.
7. **Finish:** compositor for grade and a faint glare on the limb only. Product renders stay blur free, but a planet
   shot may carry a small limb glare if it is the subject; no depth of field.

Maps: NASA Visible Earth Blue Marble and Black Marble (`visibleearth.nasa.gov`, public domain, credit "NASA Visible
Earth") first; Solar System Scope textures (`solarsystemscope.com/textures`, CC BY 4.0, up to 8K) when credit can be
shown. Record the source in `LICENSES.md`. On this Mac use the fastest measured device (section 2); volume scatter is slow, so drafts
use a low sample count and the atmosphere shell can be switched off for the greybox and motion previz (step 2b).

## 4g. Add-ons: free only, built in first (rule from the owner, 2026-12-07)

Use add-ons that make 3D easier, but only free ones. A paid add-on is named and skipped, and its built-in or free
route is used instead (build before buy). Free add-ons may be installed when a job needs them without asking; never
buy, sign in or accept terms for him. Check the Blender version support before installing. This Mac has no NVIDIA
GPU, so CUDA-only solvers will not run here at all, paid or not.

| Add-on | What it does for us | Free or paid | Where | Route we use |
|---|---|---|---|---|
| **Grain Operator** by @kamran.waziir (reel DgyZunRtliN, 2026-12-13) | "Houdini inside Blender": PBD grains (wet sand, soil, gravel, snow; glue, plasticity, pin and stitch constraints for slime, goo, flesh), MPM materials (snow, soil, mud, concrete, metal, jello, rubber, water, honey, sand), fluids, soft and rigid bodies with denting, presets and one-click setups, points to mesh and VDB, UV maps carried through the sim. | Unknown: link only by commenting "Grain" (DM funnel); no public store page, licence or version found. Treat as paid until proven free. | DM from the creator only | Not installed. Built-in route below. Revisit only if a public free GPL release appears. |
| **Carnage Grains** (Max Miles) | GPU grain solver. | Paid, USD 49.99, GPL, Blender 5.1+, NVIDIA only. | Superhive | Skip (cannot run on this Mac). |
| **Blender MPM Solver** (Bevel_3d) | MPM sand, snow, mud, jelly. | Paid, USD 29, GPL, Blender 5.0 to 5.2, RTX recommended. | Superhive | Skip. |
| **Pro Particles** (CG_Flow) | FLIP, SPH, pyro, MPM toolkit, Blender 4.3+. | Paid (free demo). | Superhive | Skip; the demo only to learn, never in a delivery. |
| **Molecular+** `u3dreal/molecular-plus` | Particle collisions and links for sand, snow, crumble and tearing. Spheres only, no rotation. | Free, GPL; thread lists Blender 3.0 to 5.0+. | GitHub | First free pick for grains when built-in nodes are not enough. |
| **Final Touch** | Relight and grade after the render via light groups. | Paid, USD 27. | Superhive | Built-in light groups plus the compositor. |
| **Merge Master** (miccoli3d) | Live mesh merge with fillet. | Paid, USD 60 (Pro 115). | miccoli3d | Bevel modifier with Harden Normals, plus free **Bool Tool** (Extensions). |
| **BlenderKit** | Asset browser. | Add-on free, plan paid. | blenderkit.com | Free assets only; Poly Haven and ambientCG CC0 first. |
| **materialiq, botaniq, Human Generator** | Material, plant and human packs. | Paid. | polygoniq and others | Poly Haven or ambientCG CC0, a maker's free lite version if offered; no faces needed. |
| **Shakify** | Real recorded camera shake. | Free. | See 4b | Use (see 4b). |

Built-in route for the Grain Operator effects (Blender 5.x, all free):
- **Sand, gravel, snow, crumble:** a Geometry Nodes simulation zone with points (gravity, collision against a
  ground and the product, friction by damping), or Molecular+; mesh it with Points to Volume then Volume to Mesh.
- **Liquids (water, honey, oil, blood, paint):** Mantaflow liquid domain; raise viscosity for honey and paint.
- **Jello, rubber, squash:** Soft Body, or Cloth with pressure for inflated shapes.
- **Rigid hits, breaks, dents:** Rigid Body with the free Cell Fracture extension; dents with a Displace or Lattice
  driven by the impact, baked.
- Always bake the cache to disk, sim at low resolution for the previz, raise only for the final, and keep one
  physical event per shot (see Directing video and imagery, "Material simulations").

## 4h. Nine techniques to name in every scene brief (reel DhYPFvpowkC, 2026-12-28)

| Words in the brief | What they change |
|---|---|
| Procedural modelling | Boxes become real arches, domes, trims and carved detail |
| PBR materials | Plastic looking surfaces become marble, metal, cloth |
| Instancing | One tree becomes hundreds, one visitor a crowd, at little render cost |
| Global illumination | Light bounces, so insides and shadows glow instead of going flat |
| Water shader | A flat blue floor becomes water with a true reflection |
| Physical sky | A real sun position and sky colour: sunrise, noon, full moon |
| Volumetric fog | Air and distance between near and far |
| Particle systems | Birds, dust, petals: small life that moves |
| Camera path | A planned flight through the scene in place of a still view |

Build in that order (shape, surface, light, air, life, camera), check a still after each step, and skip what the shot
does not need. Changing only the sky (sunrise to full moon) gives a second film from the same scene. Section 1 still
rules the final render.

## 5. Checklist before calling a 3D film done

- Motion approved on previz, look approved on stills, then final.
- Every shot audited at full resolution with crops; no seams, moire, fireflies or blown areas.
- Logos and text exact; brand colours exact.
- Silent master plus music-only version delivered; durations and frame counts checked with ffprobe.
- Asset licences recorded.
