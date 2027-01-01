---
name: devex-review
version: 1.0.0
description: |
  Live developer experience audit. Reviews the actual running development
  environment: setup friction, error message quality, hot reload behaviour,
  TypeScript feedback loops, and documentation gaps. Scores 8 DX dimensions
  0-10. Produces actionable improvements. Uses browser to check the live dev server.
  Triggers: "devex review", "dx review", "review developer experience", "audit dev setup"
triggers:
  - devex review
  - dx review
  - review developer experience
  - audit dev setup
  - check developer experience
  - how good is the dx
allowed-tools:
  - Bash
  - Read
  - Write
  - Glob
  - Grep
  - AskUserQuestion
  - mcp__Claude_in_Chrome__navigate
  - mcp__Claude_in_Chrome__read_page
  - mcp__Claude_in_Chrome__read_console_messages
  - mcp__Claude_in_Chrome__list_connected_browsers
  - mcp__Claude_in_Chrome__select_browser
---

# /devex-review — Live Developer Experience Audit

Review the dev environment as a developer using it for the first time.

## When to Run

- Before onboarding a new developer to the project
- After setting up a new project (catch issues before they're baked in)
- When development feels slow or frustrating

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
PROJECT=$(basename "$(pwd)")
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "⚙️  DEVEX REVIEW — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Project: $PROJECT"
```

---

## Phase 1 — Cold Start Test

Simulate a developer encountering the project for the first time:

```bash
# Time the install
time npm install 2>&1 | tail -5

# Count env vars required
cat .env.example 2>/dev/null | grep -v "^#" | grep "=" | wc -l
echo "env vars to configure"

# README quality
wc -l README.md 2>/dev/null | head -1
head -50 README.md 2>/dev/null
```

---

## Phase 2 — Live Server Check

```bash
# Start dev server and check
npm run dev 2>&1 &
sleep 5

# Check TypeScript in watch mode
echo "Check: does TypeScript run in watch mode during development?"
cat package.json | grep -A 5 '"dev"'
```

Using browser:
```
list_connected_browsers → connect
navigate → http://localhost:3000
read_console_messages → any errors on first load?
read_page → does the app load cleanly?
```

---

## Phase 3 — Score 8 DX Dimensions

### DX1 — Zero-to-Running Time (0-10)
How many steps from `git clone` to `npm run dev` working?
- 1-2 steps → 10/10
- 3-4 steps → 7/10
- 5+ steps → 4/10
- More than 10 steps → 1/10

### DX2 — Environment Configuration Friction (0-10)
```bash
cat .env.example 2>/dev/null
# Are all vars documented? Do they have example values?
```
- All vars documented with examples → 10/10
- Some vars undocumented → 6/10
- No .env.example at all → 2/10

### DX3 — TypeScript Feedback Quality (0-10)
- Is tsc in watch mode available? (`tsc --watch`)
- Do error messages point to exact files and lines?
- Are types descriptive enough to understand without docs?
- Strict mode enabled?

### DX4 — Hot Reload / Fast Refresh (0-10)
After making a change: how long until the browser updates?
- <500ms → 10/10
- 500ms-2s → 8/10
- 2-5s → 5/10
- >5s or full reload required → 2/10

### DX5 — Error Message Quality (0-10)
Trigger an error intentionally. Read the error message.
- Specific, actionable, points to file+line → 10/10
- Generic but correct → 6/10
- Cryptic or misleading → 2/10

### DX6 — Test Feedback Loop (0-10)
```bash
npm test -- --watch 2>&1 | head -10
```
- Tests run in <5s in watch mode → 10/10
- No tests exist → 4/10 (opportunity, not a blocker)
- Tests exist but run slowly → 5/10

### DX7 — Documentation Quality (0-10)
```bash
wc -l README.md 2>/dev/null
cat README.md 2>/dev/null | grep "##" | head -10
```
- Clear setup guide, architecture notes, common tasks → 10/10
- Basic README → 6/10
- No README or outdated → 1/10

### DX8 — IDE Support (0-10)
```bash
cat tsconfig.json 2>/dev/null | head -20
ls .vscode/ 2>/dev/null
```
- Path aliases work in IDE → +2
- Recommended extensions documented → +2
- Strict TypeScript config → +2
- Debugger configuration present → +2
- Custom snippets/settings → +2

---

## Phase 4 — DX Report

```
DEVEX REVIEW RESULTS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
DX1 Zero-to-Running:      [N]/10
DX2 Env Configuration:    [N]/10
DX3 TypeScript Feedback:  [N]/10
DX4 Hot Reload Speed:     [N]/10
DX5 Error Messages:       [N]/10
DX6 Test Feedback Loop:   [N]/10
DX7 Documentation:        [N]/10
DX8 IDE Support:          [N]/10
─────────────────────────────────────────────────
DX Score: [N]/10

QUICK WINS (improve DX significantly, low effort):
  1. [Action — estimated 10 min]
  2. [Action — estimated 10 min]

BIGGER IMPROVEMENTS:
  1. [Action — estimated N hours]

VERDICT: [✅ Excellent DX / 🟡 Decent, fixable gaps / 🔴 Friction will slow the team]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```
