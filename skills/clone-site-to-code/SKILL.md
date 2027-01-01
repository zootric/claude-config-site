---
name: clone-site-to-code
description: |
  Turn a public URL into a self-contained TypeScript codebase with ditto.site —
  a deterministic capture-to-code pipeline (NOT an LLM page author): it captures
  what the browser actually rendered and emits a byte-stable Next.js App Router
  project by default, or Vite React on request, with Tailwind or plain CSS.
  Use when someone wants to "clone", replicate, rebuild, or reverse a live
  website into an editable project — a reference site to riff on, a client's
  existing site into a modern stack, or a landing page to own in code. This is
  code generation from a rendered URL, never `git clone` of a repo.
  Triggers: "clone this site", "turn this URL into code", "rebuild this website",
  "recreate this landing page in Next.js", "reverse this site into a project"
license: MIT
modified: identity and platform names removed; see the source link
source: https://github.com/ion-design/ditto.site
source_path: (whole tool — CLI + hosted API)
vendored: 2026-09-29
---

# Clone a live site into a codebase (ditto.site)

ditto.site freezes a rendered page and compiles it to a deterministic app: same
capture in, same code out. It is a capture-to-code compiler, not a page-writing
LLM — so output is stable and reviewable, but it reproduces what rendered, not
the site's original source or backend.

Two ways to run it. Prefer the **hosted API** for a one-off; use the **local CLI**
when you want the tool in-repo, offline capture, or `--serve` previews.

## Secrets first (house rule)
The hosted API needs a key. NEVER paste it inline — it lands in shell history,
logs, and chat. Put it in an env var and reference the var:
```bash
export DITTO_API_KEY="dtto_live_..."   # get one at https://www.ditto.site/api-key
export DITTO_API_URL="https://api.ditto.site"
```
Never commit the key. Add it to the project's `.env.local` (gitignored), not `.env.example`.

## Option A — Hosted API (fastest, no local deps)
```bash
curl -sS -X POST "$DITTO_API_URL/v1/clones" \
  -H "authorization: Bearer $DITTO_API_KEY" \
  -H "content-type: application/json" \
  -d '{"url":"https://example.com/","options":{"mode":"single","styling":"tailwind","framework":"next"}}'
```
The result is a file map (every generated file keyed by app-relative path, text
or binary-by-URL). Turn it into a project on disk with the official unpacker from
a checked-out ditto.site repo — do not hand-roll the JSON→disk step (binary
assets are fetched by URL). There is also an MCP server at
`https://api.ditto.site/mcp` if you'd rather wire it as a connector.

## Option B — Local CLI (in-repo, offline, live preview)
```bash
git clone https://github.com/ion-design/ditto.site.git && cd ditto.site
npm ci
npx playwright install chromium            # capture needs a real browser
npm run clone -- https://example.com/ --out=./output
```
Generated app lands at `output/<site>/app`; the CLI prints a copy-paste
`cd … && npm install && npm run dev` line. Straight to a running preview:
```bash
npm run clone -- https://example.com/ --serve   # clone, install, dev server
npm run clone -- https://example.com/ --open    # ...and open the browser
```
Note: the package is `private` with no npm bin yet — `npx ditto` does NOT work.
Use `npm run clone` from the cloned repo, or the hosted API.

## Options (both paths)
- `mode`: `single` (one page) or `multi` (crawl linked pages)
- `styling`: `tailwind` (default) or `css`
- `framework`: `next` (default) or `vite`

Without `--out`, local runs land in `runs/<site>/<timestamp>/` with a
`runs/<site>/latest` symlink. Validate a run: `npm run validate-site -- <run-dir>`.

## After cloning — this is a starting point, not a delivery
The output reproduces the rendered page; it is not production-ready by your team
standards. Before it ships, it still goes through the normal gates:
- `/performance-audit` — captured pages often carry heavy inline assets
- `/security-audit` — never trust captured third-party scripts/inline handlers
- Universal Standards — mobile 16px inputs, alt text, focus rings, error/empty states
- Safe-to-edit entry points the CLI names: `src/app/content.ts`,
  `src/app/components/`, and the generated `AGENTS.md`.

## Legal / ethics gate
Only clone sites you own or have permission to reproduce. Cloning a site's
rendered output can carry copyright and trademark exposure — for client work,
confirm the client owns or licenses the source before rebuilding it. Do not
represent a cloned site as original design work.


---

## Source, licence and changes

Original: https://github.com/ion-design/ditto.site
Licence: MIT

**This copy has been modified from the original.** Identity, client and project
names, email addresses, machine paths and platform names were removed or replaced
with the role they play, and house rules may have been added to the method over time.
For the canonical version, use the link above.

The full licence text ships as `LICENSES/MIT.txt` in the repository this file was
published in.
