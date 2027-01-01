---
name: health
version: 1.0.0
description: |
  Code quality dashboard. Runs TypeScript, lint, tests, dead code, and shellcheck
  checks. Produces a weighted composite 0-10 health score. Saves history so you
  can track quality trends over time. Hard gate: READ ONLY — reports issues, never
  fixes them. Use /investigate or /code-review for fixes.
  Triggers: "health check", "code health", "quality score", "is the code clean"
triggers:
  - health check
  - code health
  - quality score
  - is the code clean
  - run health
  - code quality check
  - how healthy is the codebase
allowed-tools:
  - Bash
  - Read
  - Write
  - Glob
  - Grep
---

# /health — Code Quality Dashboard

A scored snapshot of the codebase's health. Read-only — never fixes anything.

## When to Run

- Before starting a new feature (know what you're building on top of)
- Before a client demo or delivery
- Weekly to track quality trends
- After a large refactor (regression check)

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
PROJECT=$(basename "$(pwd)")
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🏥 HEALTH — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Project: $PROJECT"
echo "Date:    $TODAY"
```

---

## Phase 1 — TypeScript (weight: 25%)

```bash
npx tsc --noEmit 2>&1
TS_EXIT=$?
TS_ERRORS=$(npx tsc --noEmit 2>&1 | grep "error TS" | wc -l | tr -d ' ')
echo "TypeScript errors: $TS_ERRORS"
```

Scoring:
- 0 errors → 10/10
- 1-5 errors → 7/10
- 6-20 errors → 4/10
- 21+ errors → 0/10

---

## Phase 2 — Lint (weight: 20%)

```bash
npm run lint 2>&1 | tail -20
LINT_ERRORS=$(npm run lint 2>&1 | grep -c "error" || echo "0")
LINT_WARNS=$(npm run lint 2>&1 | grep -c "warning" || echo "0")
echo "Lint errors: $LINT_ERRORS, warnings: $LINT_WARNS"
```

Scoring:
- 0 errors, 0 warnings → 10/10
- 0 errors, 1-10 warnings → 8/10
- 1-5 errors → 5/10
- 6+ errors → 0/10

---

## Phase 3 — Tests (weight: 30%)

```bash
npm test -- --passWithNoTests 2>&1 | tail -20
```

If no test suite exists:
- Score: 5/10 (neutral — not actively bad, but opportunity)
- Flag: "No test suite found — consider adding tests for critical business logic"

If tests exist:
- All pass → 10/10
- <5% failing → 7/10
- 5-20% failing → 4/10
- >20% failing → 0/10

---

## Phase 4 — Dead Code (weight: 15%)

```bash
# Check for unused exports with knip (if available)
npx knip 2>/dev/null | head -30 || echo "knip not installed — skipping"

# Manual dead code indicators
echo ""
echo "Large files (>200 lines — review manually):"
find . -name "*.tsx" -o -name "*.ts" | xargs wc -l 2>/dev/null | sort -rn | grep -v node_modules | head -10

echo ""
echo "TODO/FIXME count:"
grep -rn "TODO\|FIXME" . --include="*.ts" --include="*.tsx" --exclude-dir=node_modules 2>/dev/null | wc -l
```

Scoring:
- 0 unused exports, 0 TODO/FIXME → 10/10
- Few unused exports or <5 TODOs → 8/10
- Moderate dead code → 5/10
- Heavily unused → 2/10

---

## Phase 5 — Shell Scripts (weight: 10%)

```bash
find . -name "*.sh" -not -path "*/node_modules/*" 2>/dev/null | head -10
# If shell scripts found, check with shellcheck if available
if command -v shellcheck &>/dev/null; then
  find . -name "*.sh" -not -path "*/node_modules/*" 2>/dev/null | xargs shellcheck 2>&1 | head -20
else
  echo "shellcheck not installed — skipping"
fi
```

If no shell scripts: score 10/10 (N/A → full marks).

---

## Phase 6 — Composite Score

```
HEALTH SCORE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
TypeScript  (25%): [N]/10 × 0.25 = [N]
Lint        (20%): [N]/10 × 0.20 = [N]
Tests       (30%): [N]/10 × 0.30 = [N]
Dead code   (15%): [N]/10 × 0.15 = [N]
Shell       (10%): [N]/10 × 0.10 = [N]
─────────────────────────────────────────────────
COMPOSITE:         [N]/10

Rating:
  9-10: 🟢 Excellent
  7-8:  🟡 Good — minor issues
  5-6:  🟠 Fair — needs attention
  0-4:  🔴 Poor — technical debt accumulating
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Phase 7 — Save History

Append to `.claude/health-history.jsonl`:

```json
{"date":"[DATE]","score":[N],"ts":[N],"lint":[N],"tests":[N],"dead_code":[N],"shell":[N]}
```

Show trend if history exists:
```bash
cat .claude/health-history.jsonl 2>/dev/null | tail -5
```

---

## Hard Gate

**This skill never makes any code changes.**
If issues are found:
- Use `/investigate` to understand root cause
- Use `/code-review` for refactoring guidance
- Fix the issues manually or in a separate session

---

## Quality Gates

- [ ] All 5 checks run (or skipped with reason)
- [ ] Composite score calculated
- [ ] History saved to .claude/health-history.jsonl
- [ ] No code changes made
