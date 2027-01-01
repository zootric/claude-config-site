---
name: dashboard-ui
version: 1.0.0
type: reference
description: |
  Designing and building dashboards, admin panels, client portals and AI product screens (agent chat, agent progress,
  tool logs, usage limits, generative UI answer cards) for your team and for clients: one question per screen, stat tile
  anatomy, chart choice by question, tables, the AI at work patterns, building it as a token system with an agent rules
  file, and when to use BoardUI. Triggers: "dashboard", "admin panel", "analytics screen", "KPI", "stat cards",
  "client portal", "AI chat UI", "agent UI", "agent progress", "thinking indicator", "tool calls", "usage limits",
  "generative UI", "composer", "BoardUI", "SaaS app screens".
---

# Dashboards and AI product UI

Learned 2026-12-13 from @griffinwooldridge1's BoardUI reel (shared by the owner), with BoardUI studied directly. The full
your team SOP, including upgrade ideas for our own admin and portals, is in the your team repo:
`docs/sops/creative/dashboards-and-ai-product-ui.md`. Read it when the project is your team own.

Load alongside: the `dataviz` skill before any chart, `/design-resources` for the library pick, `desktop-principles`
for dense desktop screens, `mobile-principles` for phones, `/design-system` for the tokens. The global UX laws, the 10
UI states and the never by default list apply to every screen.

## 1. Before layout

1. Write the ONE question the screen answers. Two questions, two screens or tabs.
2. First row answers it: 3 to 6 stat tiles. Below: main trend chart, then breakdown, then the records table.
3. Facts about one record go on its own page as a card, not a new list screen.
4. your team admin and portals: full width, no subtitle or helper line under titles (keep warnings only), no arrow cue on
   links (`.zt-action`), layout classes from apps/website/CLAUDE.md Layout Contract (`.zt-kpis`, `.zt-strip`,
   `.zt-stack`, `PageHeader`).

## 2. Stat tiles

Label (small, grey), one value (big, tabular figures), one delta chip vs the previous period with sign or words as well
as colour, "good" decided per metric (costs up is not green). Count up on first load, roll on change (about 250 ms),
final value under reduced motion. No description line.

## 3. Chart by question

| Question | Chart |
|---|---|
| Trend, against last period | Area or line, this period over the last |
| Month vs same month last year | Paired bars |
| Where from, where to | Sankey |
| Where people drop out | Funnel or stage bars |
| Biggest items | Ranked bar list, share bars behind labels |
| Level within a known limit | Meter or gauge |
| Up to three goals | Rings |
| When activity happens | Calendar heatmap |
| Two units at once | Combo bars plus line, two axes |
| One profile across 5 or 6 traits | Radar, rarely; bars usually clearer |

Every chart: in place readout on hover and drag, same values by touch and keyboard, a one sentence screen reader
summary, other series dim on hover, legend beside it, chart shaped skeleton, its own empty state with the action that
fills it. One period control per screen drives every tile and chart. Palette through the dataviz validator; in your team
surfaces Perfect Blue is data and Chilli Red only the one point that needs attention.

## 4. Tables

Sort, select, paginate; filter menus in one line above (sideways scroll on phones, never stacked); inline status change
when allowed; column priorities with a stacked card layout on phones; virtualise only true big data.

## 5. AI at work

1. Working state on the composer itself, plus Stop; one waiting flag drives it, fades in and out; acknowledge within
   400 ms.
2. Thinking indicator with label and elapsed timer; after about 3 s say what it is doing.
3. Step progress for multi-step work: pending, active (own progress), done; soft stagger; collapses to "3 of 5 steps"
   and keeps progress while minimised.
4. Tool calls and searches as a folded streaming tree under the reply; never raw JSON up front.
5. Streamed replies, readable while writing.
6. Generative UI: when the answer is a thing (status, invoice, chart, slot), render the component with its actions in
   the conversation; render early, reveal when the answer lands.
7. Limits in view: meter with numbers and reset time, breakdown on expand.
8. Prompt field with @ (files, people, records) and / (commands) as atomic tokens with caret suggestions.
9. Sends, payments and publishing stop at an approval card (what, to whom, how much; Approve, Edit).
States: empty (starter prompt), working, error keeps the message with retry, stopped shows what was done, offline
queues and says so, success then what is next.

## 6. Build as a system

- Source owned components (shadcn model). Semantic colour tokens only (text, surface, border, chart 1 to 5, accent),
  dark mode by token swap, never `dark:` with raw colours. Composite type styles only.
- Every project gets an agent rules block (AGENTS.md or a CLAUDE.md section): components first, install before writing
  a lookalike, tokens only, type scale only, focus ring recipe. BoardUI's AGENTS.md (github.com/BoardUI/boardui) is the
  model to adapt.
- Internal scroll areas fade the top edge once scrolled; headers outside the scroll area.
- React Aria or Radix underneath for accessibility; logical spacing (`ps`, `me`, `start`) when RTL markets are possible.

## 7. BoardUI

boardui.com: React 19, Tailwind v4, React Aria, TanStack Table; 105 components, 19 charts, 400+ tokens, light and dark,
Figma first. Free tier about 90 items, MIT, `npx boardui@latest add <name>`, `list`, `add --all`; MCP
`claude mcp add boardui -- npx -y boardui@latest mcp`; skill `npx skills add BoardUI/boardui`. Pro (Finance, HR,
Marketing, Home dashboards; AI chat, multi-agent chat, image generation; Agent progress, Agent limits, Composer,
generative UI Weather and Places cards; 3,000+ icons): USD 179 / 249 lifetime / 449 for five developers, one-off.

- Client dashboard or AI product on Next.js plus Tailwind v4 without a design system: the free tier is a fair base;
  restyle every token to the client brand first.
- your team admin and portals: do not add it (second system); build the patterns in portal-soft.css, `zt-*` and
  `components/dashboard`.
- MCP and skill: never global; only inside a client project that uses it, after reading its code, with the owner OK.
  Pro is the owner decision.
- Drop its defaults: lime, purple and pink chart palette; iridescent glow composer loader; rounded-3xl and pills on
  square brands; subtitles under titles; arrow links.

## Done check

The question is written on the screen spec; first row answers it; every chart has readout, keyboard path, summary,
skeleton and empty state; one period control; AI screens show working, steps, log, limits and Stop; all 10 UI states
built; light and dark both checked; 375 px and 1440 px both checked; tokens only, no raw colours.
