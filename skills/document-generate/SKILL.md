---
name: document-generate
version: 1.0.0
description: |
  Generate complete, structured documentation for any project, feature, module,
  or codebase. Uses the Diataxis framework (tutorial / how-to / reference /
  explanation) to produce the right type of documentation for the right audience.
  Covers README, API docs, component docs, setup guides, and client handover docs.
  Triggers: "write docs", "generate documentation", "document this feature",
  "create a readme", "write a tutorial", "explain this module", "docs for this"
triggers:
  - write docs
  - generate documentation
  - document this feature
  - create a readme
  - write a tutorial
  - explain this module
  - docs for this
  - write documentation
  - create documentation
  - document this project
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - Grep
  - Glob
  - AskUserQuestion
---

> **Placeholders:** `YOUR_PROVIDER` stands for a product name that was
> removed. Fill it in before running any command below. A search or a check
> left unfilled will run, find nothing, and look like a pass.

# /document-generate — Documentation Generator

Generate complete, structured documentation.
Good docs save hours of confused questions and failed onboarding.

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
PROJECT_DIR=$(pwd)

echo "📅 Date: $TODAY"
echo "📁 Project: $PROJECT_DIR"

# Get a quick project snapshot
echo ""
echo "Project overview:"
ls 2>/dev/null
echo ""
echo "Existing docs:"
find . -name "*.md" -not -path "*/node_modules/*" -not -path "*/.git/*" 2>/dev/null | sort
```

---

## Phase 0 — Documentation Type

Ask what kind of documentation is needed:

Options:
1. **README** — project overview, setup, usage
2. **API documentation** — endpoints, request/response, auth
3. **Component documentation** — props, states, usage examples
4. **Setup guide** — step-by-step installation and configuration
5. **Tutorial** — learning-oriented walkthrough (beginner to working)
6. **How-to guide** — task-oriented (how to do X)
7. **Reference** — exhaustive technical reference (no explanations)
8. **Explanation / Architecture** — why things are the way they are
9. **Client handover docs** — non-technical, for the client
10. **CLAUDE.md** — Claude Code context file for this project

Also ask: **Who is the audience?** Options: `Developer (technical)` | `Client (non-technical)` | `New team member (onboarding)` | `Internal / the owner only`

---

## Phase 1 — Read the Codebase

Before writing a word of documentation, read what exists:

```bash
# Project structure
find . -type f \
  -not -path "*/node_modules/*" \
  -not -path "*/.git/*" \
  -not -path "*/.next/*" \
  -not -path "*/dist/*" \
  | sort | head -60

# Existing documentation
cat README.md 2>/dev/null
cat CLAUDE.md 2>/dev/null
cat ARCHITECTURE.md 2>/dev/null

# Package info
cat package.json 2>/dev/null | head -30

# Environment variables used
grep -rn "process.env\." . \
  --include="*.ts" --include="*.tsx" \
  --exclude-dir=node_modules \
  | grep -o 'process\.env\.[A-Z_]*' \
  | sort -u

# Main entry points
cat app/layout.tsx 2>/dev/null | head -30
cat pages/index.tsx 2>/dev/null | head -30
```

---

## Phase 2 — The Diataxis Framework

Match the documentation type to the right format:

| Type | Oriented towards | Answers | Use for |
|---|---|---|---|
| **Tutorial** | Learning | "How do I get started?" | First-time users, onboarding |
| **How-to guide** | Tasks | "How do I do X?" | Experienced users with a goal |
| **Reference** | Information | "What does X do?" | Looking things up |
| **Explanation** | Understanding | "Why does X work this way?" | Architecture, design decisions |

Most projects need a combination. README typically contains all four.

---

## Phase 3 — Write by Document Type

### 3a — README Template

```markdown
# [PROJECT NAME]

> [One-sentence tagline — what it is and who it's for]

[Optional: badge row — build status, version, license]

---

## What is this?

[2–3 paragraphs. What problem does this solve? Who uses it? What makes it different?]

## Features

- [Feature 1] — [one line explanation]
- [Feature 2] — [one line explanation]
- [Feature 3] — [one line explanation]

## Getting Started

### Prerequisites

- Node.js [version]
- [Other requirement]

### Installation

```bash
git clone [repo-url]
cd [project-name]
npm install
```

### Environment Variables

Create a `.env.local` file:

```
[VAR_NAME]=[description of what value goes here]
[VAR_NAME_2]=[description]
```

[Where to find each value — include actual URLs/dashboards if safe to share]

### Run locally

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000).

---

## Project Structure

```
[project-name]/
  app/              # Next.js App Router pages
    [route]/
      page.tsx      # [what this page does]
  components/       # Reusable UI components
  lib/              # Utilities and helpers
  .claude/          # Claude Code project context
```

---

## Tech Stack

| Layer | Technology | Why |
|---|---|---|
| Framework | Next.js 15 | [reason] |
| Styling | Tailwind v4 | [reason] |
| Database | YOUR_PROVIDER | [reason] |
| Deployment | YOUR_PROVIDER | [reason] |

---

## Deployment

[Link to /deploy skill instructions or brief steps]

---

## Contributing / Working on this project

[Read CLAUDE.md for Claude Code context, agents, and project rules]

---

## License

[License type — or "Private — your team client project"]
```

### 3b — API Documentation Template

```markdown
# API Reference — [PROJECT NAME]

Base URL: `https://[domain]/api`
Authentication: [method — Bearer token / API key / session cookie]

---

## Endpoints

### [POST /api/[endpoint]]

[What this endpoint does in one sentence.]

**Request**

```http
POST /api/[endpoint]
Content-Type: application/json
Authorization: Bearer [token]
```

```json
{
  "[field]": "[type] — [description]",
  "[field]": "[type] — [description, required/optional]"
}
```

**Response — 200 OK**

```json
{
  "[field]": "[type] — [description]",
  "created_at": "2026-05-27T09:00:00Z"
}
```

**Error Responses**

| Status | Code | Description |
|---|---|---|
| 400 | VALIDATION_ERROR | [field] is required |
| 401 | UNAUTHORIZED | Missing or invalid token |
| 404 | NOT_FOUND | [resource] does not exist |
| 409 | CONFLICT | [resource] already exists |

**Example**

```bash
curl -X POST https://[domain]/api/[endpoint] \
  -H "Authorization: Bearer [token]" \
  -H "Content-Type: application/json" \
  -d '{"[field]": "[value]"}'
```
```

### 3c — Component Documentation Template

```markdown
# [ComponentName]

[One-line description of what this component does.]

## Usage

```tsx
import { [ComponentName] } from '@/components/[ComponentName]'

<[ComponentName]
  [prop]="[value]"
  [prop]="[value]"
/>
```

## Props

| Prop | Type | Default | Required | Description |
|---|---|---|---|---|
| [prop] | [type] | [default] | ✅/— | [what it does] |
| [prop] | [type] | [default] | — | [what it does] |

## States

| State | When it appears |
|---|---|
| Loading | While [condition] |
| Empty | When [condition] |
| Error | When [condition] |

## Examples

### Basic usage

```tsx
<[ComponentName] [props] />
```

### With [variant]

```tsx
<[ComponentName]
  [prop]="[value]"
  [prop]="[value]"
/>
```

## Notes

- [Any gotchas or important details]
- [Mobile behaviour differences]
```

### 3d — Client Handover Documentation

Non-technical. Written for the client's team, not developers.

```markdown
# [PROJECT NAME] — Handover Documentation

**Prepared by:** your team
**Date:** [TODAY]
**Client:** [CLIENT_NAME]

---

## What was built

[Plain English description. What the project is, what it does, who uses it.]

---

## How to access

[Step-by-step for non-technical users:]
- Live URL: [URL]
- Admin panel (if applicable): [URL + login]
- Dashboard: [URL + login]

---

## How to make updates

[For content updates the client can do themselves:]

### [Type of update — e.g., "Update team members"]

1. Go to [URL]
2. Click [button/menu]
3. [Step 3]
4. Click Save

---

## Who manages what

| Task | Who | How |
|---|---|---|
| Content updates | Client team | [instructions or link] |
| Technical changes | your team | Email you@example.com |
| Hosting / infrastructure | your team | Included in retainer |
| Domain renewal | [who] | [when / where] |

---

## Services and accounts

| Service | What it's for | Account owner | Access info |
|---|---|---|---|
| YOUR_PROVIDER | Hosting | your team | Client added as member |
| YOUR_PROVIDER | Database | your team | Client added as member |
| Domain | Web address | [who] | [registrar] |

---

## Support

For any issues or questions:
Email: you@example.com
Response time: Within 1 business day
```

### 3e — CLAUDE.md Update

If generating/updating a project's CLAUDE.md:

```markdown
# [PROJECT_NAME] — Claude Code Context

## Project Info
[From brand.json and existing context]

## Tech Stack
[From package.json and codebase]

## Active Agents
[From project brief]

## Architecture Notes
[Key decisions and constraints not obvious from code]

## Common Tasks
[Frequent tasks and how to do them — saves re-explaining]

## Known Issues / Gotchas
[Things that have tripped up work before]

## File Structure Key Points
[Non-obvious structure decisions]
```

---

## Phase 4 — Review and Save

Review checklist:
- [ ] Correct audience (technical / non-technical)
- [ ] No lorem ipsum or placeholder text
- [ ] All environment variables listed and described
- [ ] Code examples are real (from the actual codebase, not invented)
- [ ] Links work (not fictional URLs)
- [ ] Installation steps tested (actually work)
- [ ] Saved to correct location

Save documentation:
```bash
# Standard doc locations:
README.md           → project root
ARCHITECTURE.md     → project root
docs/[name].md      → project docs folder
.claude/[name].md   → Claude Code context docs
```

---

## Quality Gates

- [ ] Documentation type matches audience need (Diataxis)
- [ ] All code examples are real and tested
- [ ] Environment variable table is complete
- [ ] Client handover docs are non-technical (no jargon)
- [ ] README has: what it is, setup steps, env vars, structure
- [ ] No placeholder text remaining
- [ ] Saved to correct path

---

## Edge Cases

**Undocumented codebase (first docs ever):**
Start with README + ARCHITECTURE.
Infer from code what to document.
Flag: "Some details inferred from code — verify with team."

**Large codebase (50+ files):**
Focus on the most-used paths first.
Don't try to document everything at once.
Start with: README, key components, API endpoints.

**Client receives the docs:**
Use handover template (3d).
No technical jargon. No mention of internal tools.
Review for anything that reveals internal agency processes.

**Documentation conflicts with code:**
Flag the conflict. Don't silently document what the code does — document what it SHOULD do.
Note: "[Spec says X, code does Y — confirm which is correct]"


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
