---
name: investigate
version: 1.0.0
description: |
  Systematic debugging with root cause investigation. Four phases: investigate,
  analyse, hypothesise, implement. The Iron Law: never fix without root cause.
  Use when anything is broken, erroring, or behaving unexpectedly.
  Triggers: "debug this", "fix this bug", "why is this broken", "investigate",
  "root cause analysis", "it was working yesterday", "getting a 500 error",
  "something's wrong", "trace this error"
triggers:
  - debug this
  - fix this bug
  - why is this broken
  - root cause analysis
  - investigate this error
  - it was working yesterday
  - getting an error
  - something's wrong
  - trace this
  - 500 error
  - this is broken
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - Grep
  - Glob
  - AskUserQuestion
  - WebSearch
source: https://github.com/obra/superpowers
license: MIT (c) 2025 Jesse Vincent
modified: identity and platform names removed; see the source link
---

> **Placeholders:** `YOUR_PROVIDER` stands for a product name that was
> removed. Fill it in before running any command below. A search or a check
> left unfilled will run, find nothing, and look like a pass.

# /investigate — Systematic Debug & Root Cause Analysis

**The Iron Law: Never fix without root cause.**
Guessing wastes time and creates new bugs. Investigate first, always.

## When to auto-invoke

This skill should trigger automatically when the user:
- Reports an error message or stack trace
- Says "it was working" / "stopped working" / "broke after X"
- Asks "why is Y not working?"
- Reports unexpected behaviour (not a missing feature — a broken one)
- Shows a 500, 404, CORS, hydration, or TypeScript error in context

**Do NOT debug directly without running this skill.**

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d %H:%M")
PROJECT_DIR=$(pwd)
GIT_BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "no git")
LAST_COMMIT=$(git log --oneline -1 2>/dev/null || echo "no commits")

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔍 INVESTIGATE — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📁 Project : $PROJECT_DIR"
echo "🌿 Branch  : $GIT_BRANCH"
echo "📌 Last    : $LAST_COMMIT"
```

---

## Phase 1 — INVESTIGATE: Gather Evidence

**Never skip this. Never go straight to hypotheses.**

### 1a — Capture the exact error

Document verbatim:
- Full error message (not paraphrased)
- Stack trace (all lines, not truncated)
- HTTP status code if applicable
- Which environment: local / staging / production?

```bash
# Check recent logs
git log --oneline -10

# Check for recent changes near the broken area
git diff HEAD~3 -- [relevant-file] 2>/dev/null

# Look for error patterns in code
grep -rn "console.error\|throw new\|Error(" . \
  --include="*.ts" --include="*.tsx" \
  --exclude-dir=node_modules | tail -30
```

### 1b — Reproduce the bug

**Can you reproduce it? Yes/No/Sometimes.**

- What exact steps trigger it?
- What is the ACTUAL result?
- What is the EXPECTED result?
- Is it consistent or intermittent?

If intermittent: what's different when it fails vs. when it works?

### 1c — Establish the timeline

```bash
# When did this last work?
git log --oneline --since="3 days ago" 2>/dev/null

# What changed recently near the affected area?
git log --oneline -- [affected-file] 2>/dev/null | head -10
```

Key questions:
- Did this EVER work? (regression vs. first-time build)
- When exactly did it stop working?
- What was the last change deployed/merged before it broke?

### 1d — Map the blast radius

- Which parts of the app are affected?
- Which parts are NOT affected? (narrows scope)
- Is it a specific user, route, data type, or environment?

---

## Phase 2 — ANALYSE: Read the Code

**Read everything relevant before forming hypotheses.**

### 2a — Trace the execution path

Follow the flow from trigger to failure:
```
User action / API call
    → Which function handles it?
    → What data does it receive?
    → What does it transform/process?
    → Where exactly does it fail?
    → What state exists at the failure point?
```

### 2b — Read the failing code

```bash
# Find files related to the error
grep -rn "[ERROR_KEYWORD]" . \
  --include="*.ts" --include="*.tsx" \
  --exclude-dir=node_modules

# Read the most relevant files
```

Read:
- The file/function where the error originates
- Any direct callers of that function
- Any data providers (API routes, database queries) feeding it
- Environment variable usage in that path

### 2c — Check environment and config

```bash
# Verify environment variables are set
env | grep -E "NEXT_PUBLIC|DATABASE|API" 2>/dev/null || echo "no matching env vars"

# Check package versions
cat package.json | grep -E '"dependencies"|"devDependencies"' -A 50 | head -60
```

### 2d — Check for known patterns

| Pattern | Signal | Where to look |
|---|---|---|
| Works locally, fails in prod | Missing env var | `.env.local` vs your host's settings |
| Works in build, fails at runtime | Client/server boundary | `use client` directives |
| Intermittent / race condition | Async/state issue | `useEffect` deps, async/await |
| "undefined is not an object" | Missing null check | Data shape mismatch |
| Hydration error | SSR/CSR mismatch | Server vs client state |
| CORS error | Missing header or wrong origin | API route / proxy config |
| TypeScript error | Type mismatch | `.d.ts` files, type assertions |
| 404 after deploy | Framework preset null | your host's settings |

---

## Phase 3 — HYPOTHESISE: Form Theories

**Only after Phases 1 and 2. Never before.**

### 3a — Generate hypotheses

List ALL plausible causes based on evidence gathered:

```
Hypothesis 1: [Specific theory about root cause]
  Evidence FOR: [What supports this]
  Evidence AGAINST: [What contradicts this]
  Test: [How to confirm or rule out]

Hypothesis 2: [Alternative theory]
  Evidence FOR: [What supports this]
  Evidence AGAINST: [What contradicts this]
  Test: [How to confirm or rule out]

[Continue — usually 2–5 hypotheses]
```

### 3b — Rank by likelihood

Order hypotheses from most to least probable based on evidence.

### 3c — Test the top hypothesis first

**The cheapest test first** — try to rule out or confirm without writing code:
```bash
# Examples of cheap tests:
# Check if env var exists
echo $NEXT_PUBLIC_API_URL

# Check if file exists
ls -la [expected-file-path]

# Check if endpoint responds
curl -I http://localhost:3000/api/[route]

# Check git blame on suspicious line
git log -L [line],[line]:[file]
```

---

## Phase 4 — IMPLEMENT: Fix the Root Cause

**Only after the root cause is confirmed.**

### 4a — State the root cause explicitly

Before writing a single line of fix code:
> "Root cause confirmed: [SPECIFIC CAUSE]"
> "This happened because: [EXPLANATION]"

If you cannot state the root cause — go back to Phase 1.

### 4b — Plan the fix scope

```
FIX SCOPE:
  Files to change: [list]
  Change type: [bug fix / missing null check / wrong dependency / config / etc.]
  Regression risk: [what could break from this fix]
  Test after fix: [how to verify it's actually fixed]
```

### 4c — Apply the fix

Make the minimal change that fixes the root cause.

**Anti-patterns — never do these:**
- "Try this" without understanding why
- Commenting out the error instead of fixing it
- Adding `try/catch` to hide the error
- Adding `!` (non-null assertion) to silence TypeScript
- Adding `// @ts-ignore` without a comment explaining why
- Changing multiple things at once when debugging

### 4d — Verify the fix

```bash
# After applying fix:
npm run build 2>&1 | tail -20
npx tsc --noEmit
```

- [ ] Error no longer appears
- [ ] Reproduction steps no longer trigger the bug
- [ ] Build passes
- [ ] TypeScript clean
- [ ] No new errors introduced

### 4e — Prevent recurrence

After fixing, assess:
- Should a test be written to catch this in future?
- Should a null check be added more broadly?
- Should an error boundary catch this class of error?
- Should this be documented in CLAUDE.md for the project?

---

## Investigation Report

After completing all 4 phases, output:

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🔍 INVESTIGATION COMPLETE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

BUG
  Error:        [exact error message]
  Environment:  [local / staging / production]
  Reproducible: [yes / no / intermittent]

ROOT CAUSE
  [Specific, precise description of why the bug exists]
  Introduced by: [commit/change if identified]

FIX APPLIED
  Files changed: [list]
  What changed:  [what and why]

VERIFIED
  Error gone:   [✅ / ❌]
  Build passes: [✅ / ❌]
  TypeScript:   [✅ / ❌]

PREVENTION
  [Note about what to do to avoid this class of bug]
  [Or: "No further prevention needed — one-off issue"]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Common Bug Patterns Quick Reference

### Next.js / React

**Hydration error:**
```
Error: Hydration failed because the initial UI does not match what was rendered on the server
```
→ Cause: State read during SSR differs from client render
→ Fix: Use `useEffect` + `useState` for browser-only values. Add `suppressHydrationWarning` only as last resort.

**"undefined is not a function" on optional chain:**
```tsx
// BAD — crashes if user is undefined
{user.profile.avatar}

// GOOD
{user?.profile?.avatar ?? '/default-avatar.png'}
```

**useEffect dependency missing:**
```tsx
// BAD — stale closure
useEffect( => {
  fetchData(userId)  // userId changes but effect doesn't re-run
}, [])

// GOOD
useEffect( => {
  fetchData(userId)
}, [userId])
```

**the database platform auth not loading on first render:**
→ Use `useEffect` to subscribe to `onAuthStateChange` — auth state is async.

**next/image missing `sizes` prop (layout shift):**
```tsx
// Add sizes for responsive images
<Image
  src={url}
  alt={alt}
  fill
  sizes="(max-width: 768px) 100vw, 50vw"
/>
```

---

## Quality Gates

- [ ] Root cause explicitly stated before any fix is applied
- [ ] Fix is minimal (changes only what's needed)
- [ ] No `@ts-ignore` or `try/catch` used to hide the error
- [ ] Build + TypeScript checked after fix
- [ ] Verification steps confirmed the fix worked
- [ ] Recurrence prevention assessed

---

## Edge Cases

**Cannot reproduce locally:**
Focus on environment differences. Check env vars, Node version, build vs. dev mode.
Try: `npm run build && npm start` locally to test production behaviour.

**Bug only in production (the hosting platform):**
1. Check your host's runtime logs (not build logs — RUNTIME logs)
2. Check env vars in your host's dashboard
3. Check if feature uses browser APIs in a server component

**Intermittent / race condition:**
Add `console.log` timestamps around the async operations.
Look for missing `await` or competing state updates.
Check for missing dependency in useEffect.

**Bug in third-party library:**
Confirm it's a library bug (not how we're using it).
Find the exact version that introduced it (git bisect or changelog).
Apply a workaround; file an issue with the library if confirmed.

**Stack trace is unhelpful (minified production build):**
Enable source maps in next.config.js: `productionBrowserSourceMaps: true`
Then reproduce with source maps to get real file:line references.

---

## Advanced: Systematic Debugging

> Root-cause discipline for hard bugs. See `root-cause-tracing.md`, `defense-in-depth.md`, and `condition-based-waiting.md` in this skill folder.
> *Adapted from [obra/superpowers](https://github.com/obra/superpowers) (MIT, © 2025 Jesse Vincent).*

### Systematic Debugging

#### Overview

**Core principle:** ALWAYS find root cause before attempting fixes. Symptom fixes are failure.

**Violating the letter of this process is violating the spirit of debugging.**

#### The Iron Law

```
NO FIXES WITHOUT ROOT CAUSE INVESTIGATION FIRST
```

If you haven't completed Phase 1, you cannot propose fixes.

#### When to Use

Use for ANY technical issue:
- Test failures
- Bugs in production
- Unexpected behavior
- Performance problems
- Build failures
- Integration issues

**Use this ESPECIALLY when:**
- Under time pressure (emergencies make guessing tempting)
- "Just one quick fix" seems obvious
- You've already tried multiple fixes
- Previous fix didn't work
- You don't fully understand the issue

**Don't skip when:**
- Issue seems simple (simple bugs have root causes too)
- You're in a hurry (rushing guarantees rework)
- Manager wants it fixed NOW (systematic is faster than thrashing)

#### The Four Phases

You MUST complete each phase before proceeding to the next.

##### Phase 1: Root Cause Investigation

**BEFORE attempting ANY fix:**

1. **Read Error Messages Carefully**
   - Don't skip past errors or warnings
   - They often contain the exact solution
   - Read stack traces completely
   - Note line numbers, file paths, error codes

2. **Reproduce Consistently**
   - Can you trigger it reliably?
   - What are the exact steps?
   - Does it happen every time?
   - If not reproducible → gather more data, don't guess

3. **Check Recent Changes**
   - What changed that could cause this?
   - Git diff, recent commits
   - New dependencies, config changes
   - Environmental differences

4. **Gather Evidence in Multi-Component Systems**

   **WHEN system has multiple components (CI → build → signing, API → service → database):**

   **BEFORE proposing fixes, add diagnostic instrumentation:**
   ```
   For EACH component boundary:
     - Log what data enters component
     - Log what data exits component
     - Verify environment/config propagation
     - Check state at each layer

   Run once to gather evidence showing WHERE it breaks
   THEN analyze evidence to identify failing component
   THEN investigate that specific component
   ```

   **Example (multi-layer system):**
   ```bash
   # Layer 1: Workflow
   echo "=== Secrets available in workflow: ==="
   echo "IDENTITY: ${IDENTITY:+SET}${IDENTITY:-UNSET}"

   # Layer 2: Build script
   echo "=== Env vars in build script: ==="
   env | grep IDENTITY || echo "IDENTITY not in environment"

   # Layer 3: Signing script
   echo "=== Keychain state: ==="
   security list-keychains
   security find-identity -v

   # Layer 4: Actual signing
   codesign --sign "$IDENTITY" --verbose=4 "$APP"
   ```

   **This reveals:** Which layer fails (secrets → workflow ✓, workflow → build ✗)

5. **Trace Data Flow**

   **WHEN error is deep in call stack:**

   See `root-cause-tracing.md` in this directory for the complete backward tracing technique.

   **Quick version:**
   - Where does bad value originate?
   - What called this with bad value?
   - Keep tracing up until you find the source
   - Fix at source, not at symptom

##### Phase 2: Pattern Analysis

**Find the pattern before fixing:**

1. **Find Working Examples**
   - Locate similar working code in same codebase
   - What works that's similar to what's broken?

2. **Compare Against References**
   - If implementing pattern, read reference implementation COMPLETELY
   - Don't skim - read every line
   - Understand the pattern fully before applying

3. **Identify Differences**
   - What's different between working and broken?
   - List every difference, however small
   - Don't assume "that can't matter"

4. **Understand Dependencies**
   - What other components does this need?
   - What settings, config, environment?
   - What assumptions does it make?

##### Phase 3: Hypothesis and Testing

**Scientific method:**

1. **Form Single Hypothesis**
   - State clearly: "I think X is the root cause because Y"
   - Write it down
   - Be specific, not vague

2. **Test Minimally**
   - Make the SMALLEST possible change to test hypothesis
   - One variable at a time
   - Don't fix multiple things at once

3. **Verify Before Continuing**
   - Did it work? Yes → Phase 4
   - Didn't work? Form NEW hypothesis
   - DON'T add more fixes on top

4. **When You Don't Know**
   - Say "I don't understand X"
   - Don't pretend to know
   - Ask for help
   - Research more

##### Phase 4: Implementation

**Fix the root cause, not the symptom:**

1. **Create Failing Test Case**
   - Simplest possible reproduction
   - Automated test if possible
   - One-off test script if no framework
   - MUST have before fixing
   - Use the `/tdd` skill for writing proper failing tests

2. **Implement Single Fix**
   - Address the root cause identified
   - ONE change at a time
   - No "while I'm here" improvements
   - No bundled refactoring

3. **Verify Fix**
   - Test passes now?
   - No other tests broken?
   - Issue actually resolved?
   - Use the `/verify-done` skill before claiming success

4. **If Fix Doesn't Work**
   - STOP
   - Count: How many fixes have you tried?
   - If < 3: Return to Phase 1, re-analyze with new information
   - **If ≥ 3: STOP and question the architecture (step 5 below)**
   - DON'T attempt Fix #4 without architectural discussion

5. **If 3+ Fixes Failed: Question Architecture**

   **Pattern indicating architectural problem:**
   - Each fix reveals new shared state/coupling/problem in different place
   - Fixes require "massive refactoring" to implement
   - Each fix creates new symptoms elsewhere

   **STOP and question fundamentals:**
   - Is this pattern fundamentally sound?
   - Are we "sticking with it through sheer inertia"?
   - Should we refactor architecture vs. continue fixing symptoms?

   **Discuss with your human partner before attempting more fixes**

   This is NOT a failed hypothesis - this is a wrong architecture.

#### Red Flags - STOP and Follow Process

If you catch yourself thinking:
- "Quick fix for now, investigate later"
- "Just try changing X and see if it works"
- "Add multiple changes, run tests"
- "Skip the test, I'll manually verify"
- "It's probably X, let me fix that"
- "I don't fully understand but this might work"
- "Pattern says X but I'll adapt it differently"
- "Here are the main problems: [lists fixes without investigation]"
- Proposing solutions before tracing data flow
- **"One more fix attempt" (when already tried 2+)**
- **Each fix reveals new problem in different place**

**ALL of these mean: STOP. Return to Phase 1.**

**If 3+ fixes failed:** Question the architecture (see Phase 4.5)

#### your human partner's Signals You're Doing It Wrong

**Watch for these redirections:**
- "Is that not happening?" - You assumed without verifying
- "Will it show us...?" - You should have added evidence gathering
- "Stop guessing" - You're proposing fixes without understanding
- "Ultra-think this" - Question fundamentals, not just symptoms
- "We're stuck?" (frustrated) - Your approach isn't working

**When you see these:** STOP. Return to Phase 1.

#### Common Rationalizations

| Excuse | Reality |
|--------|---------|
| "Issue is simple, don't need process" | Simple issues have root causes too. Process is fast for simple bugs. |
| "Emergency, no time for process" | Systematic debugging is FASTER than guess-and-check thrashing. |
| "Just try this first, then investigate" | First fix sets the pattern. Do it right from the start. |
| "I'll write test after confirming fix works" | Untested fixes don't stick. Test first proves it. |
| "Multiple fixes at once saves time" | Can't isolate what worked. Causes new bugs. |
| "Reference too long, I'll adapt the pattern" | Partial understanding guarantees bugs. Read it completely. |
| "I see the problem, let me fix it" | Seeing symptoms ≠ understanding root cause. |
| "One more fix attempt" (after 2+ failures) | 3+ failures = architectural problem. Question pattern, don't fix again. |

#### Quick Reference

| Phase | Key Activities | Success Criteria |
|-------|---------------|------------------|
| **1. Root Cause** | Read errors, reproduce, check changes, gather evidence | Understand WHAT and WHY |
| **2. Pattern** | Find working examples, compare | Identify differences |
| **3. Hypothesis** | Form theory, test minimally | Confirmed or new hypothesis |
| **4. Implementation** | Create test, fix, verify | Bug resolved, tests pass |

#### When Process Reveals "No Root Cause"

If systematic investigation reveals issue is truly environmental, timing-dependent, or external:

1. You've completed the process
2. Document what you investigated
3. Implement appropriate handling (retry, timeout, error message)
4. Add monitoring/logging for future investigation

**But:** 95% of "no root cause" cases are incomplete investigation.

#### Supporting Techniques

These techniques are part of systematic debugging and available in this directory:

- **`root-cause-tracing.md`** - Trace bugs backward through call stack to find original trigger
- **`defense-in-depth.md`** - Add validation at multiple layers after finding root cause
- **`condition-based-waiting.md`** - Replace arbitrary timeouts with condition polling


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


---

## Source, licence and changes

Original: https://github.com/obra/superpowers
Licence: MIT (c) 2025 Jesse Vincent

**This copy has been modified from the original.** Identity, client and project
names, email addresses, machine paths and platform names were removed or replaced
with the role they play, and house rules may have been added to the method over time.
For the canonical version, use the link above.

The full licence text ships as `LICENSES/MIT.txt` in the repository this file was
published in.
