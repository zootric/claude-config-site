---
name: pr-review
version: 1.0.0
description: |
  Pre-landing PR review. Analyzes diff against base branch for SQL safety, auth
  gaps, LLM trust boundary violations, conditional side effects, and structural
  issues. Use before merging any PR. Produces a review report with severity-ranked
  findings and specific fix instructions.
  Triggers: "review this pr", "code review", "check my diff", "pre-landing review"
triggers:
  - review this pr
  - code review
  - check my diff
  - pre-landing review
  - review before merge
  - pr review
allowed-tools:
  - Bash
  - Read
  - Edit
  - Write
  - Grep
  - Glob
  - Agent
  - AskUserQuestion
  - WebSearch
---

# /pr-review — Pre-Landing PR Review

Review the diff before it lands. Find what automated tests miss.

## When to Run

- Before merging any PR
- Before handing off to a client for review
- After a significant refactor

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "unknown")
BASE=$(git merge-base HEAD main 2>/dev/null || git merge-base HEAD master 2>/dev/null || echo "HEAD~10")

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔍 PR REVIEW — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Branch: $BRANCH"
echo ""
echo "Changed files:"
git diff --name-only "$BASE" HEAD 2>/dev/null | head -30

echo ""
echo "Diff summary:"
git diff --stat "$BASE" HEAD 2>/dev/null | tail -5
```

---

## Phase 1 — Read the Diff

```bash
git diff "$BASE" HEAD 2>/dev/null | head -500
```

For large diffs, read by file:
```bash
git diff "$BASE" HEAD -- [filename] 2>/dev/null
```

---

## Phase 2 — Automated Checks

```bash
# TypeScript clean?
npx tsc --noEmit 2>&1 | tail -10

# Build passes?
npm run build 2>&1 | tail -10

# Any tests?
npm test 2>&1 | tail -20 || true
```

---

## Phase 3 — Security Review

Check every changed file for:

**SQL Safety:**
- [ ] No raw string interpolation in queries (`\`SELECT * WHERE id = ${userId}\``)
- [ ] Parameterised queries used throughout
- [ ] RLS policies not accidentally bypassed
- [ ] Service role key not used where user key should be

**Auth / Permissions:**
- [ ] Every new API route checks auth before executing
- [ ] Auth checks at the server layer (not just client/UI)
- [ ] No privilege escalation paths introduced
- [ ] Sensitive data not leaked to unauthenticated endpoints

**Secrets:**
- [ ] No API keys, tokens, or passwords hardcoded
- [ ] No secrets in comments or console.logs
- [ ] .env.local pattern followed (not .env)

**Input Validation:**
- [ ] All user inputs validated/sanitised before use
- [ ] No prototype pollution vectors
- [ ] File uploads validated for type and size

---

## Phase 4 — Logic Review

Check for common logic issues:

**Conditional Side Effects:**
- Are there branches where critical operations (DB writes, emails, payments) happen in only ONE path of a conditional?
- Flag any case where a failure in one branch leaves the system in an inconsistent state.

**Error Handling:**
- Is every async/await wrapped in try/catch or using error-safe patterns?
- Are errors swallowed silently anywhere?
- Do catch blocks have meaningful error messages?

**Data Mutations:**
- Are arrays/objects mutated directly (instead of returning new copies)?
- Is state update order correct in React components?
- Are race conditions possible in async sequences?

**Edge Cases:**
- What happens with empty arrays/null values?
- What happens with 0, negative numbers, very large numbers?
- What happens when external services return unexpected shapes?

---

## Phase 5 — Code Quality

```
QUALITY SCAN
─────────────────────────────
Console.logs:  [find and list any console.logs in changed files]
TODO/FIXMEs:   [find and list any new TODOs in the diff]
Dead code:     [any obvious unreachable code introduced?]
Complexity:    [any functions > 50 lines? list them]
```

```bash
# Find console.logs in changed files
git diff "$BASE" HEAD 2>/dev/null | grep "^+" | grep "console\." | head -10

# Find TODOs
git diff "$BASE" HEAD 2>/dev/null | grep "^+" | grep -i "TODO\|FIXME\|HACK" | head -10
```

---

## Phase 6 — Review Report

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🔍 PR REVIEW — [BRANCH]
Date: [TODAY]
Files changed: [N] | Lines added: [N] | Lines removed: [N]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

AUTOMATED CHECKS
  TypeScript:  [✅ Clean / ❌ N errors]
  Build:       [✅ Passes / ❌ Fails]
  Tests:       [✅ Pass / ❌ Fail / ⬜ None]

SECURITY (N findings)
  🔴 CRITICAL: [Finding — file:line]
  🟠 HIGH:     [Finding — file:line]
  🟡 MEDIUM:   [Finding — file:line]

LOGIC (N findings)
  [Finding — file:line — description]

CODE QUALITY (N findings)
  [Finding — file:line — description]

VERDICT
  [✅ Approved — merge when ready]
  [🟡 Approved with notes — fix before merging]
  [🔴 Changes required — do not merge]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Phase 7 — Fix Critical Issues

For any CRITICAL or HIGH security finding:
- Fix it now (don't just report it)
- Re-verify the fix
- Update the review report with ✅ Fixed status

---

## Quality Gates

- [ ] Full diff read
- [ ] Automated checks run
- [ ] Security review completed
- [ ] Logic review completed
- [ ] Review report produced
- [ ] Critical issues fixed
- [ ] TypeScript clean after fixes
