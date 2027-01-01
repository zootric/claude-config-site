---
name: ios-fix
version: 1.0.0
description: |
  Autonomous iOS bug fixer. Iron law: NO FIX WITHOUT REPRODUCING FIRST.
  Phase 1: Reproduce → 2: Locate root cause → 3: Apply minimal fix → 
  4: Verify fix → 5: Add regression test. Saves test fixtures.
  REQUIRES: macOS + Xcode + physical iPhone.
  Triggers: "fix ios bug", "ios bug", "fix this crash", "ios crash"
triggers:
  - fix ios bug
  - ios bug
  - fix this crash
  - ios crash
  - ios fix
  - debug ios
allowed-tools:
  - Bash
  - Read
  - Write
  - Edit
  - Grep
  - Glob
  - AskUserQuestion
---

# /ios-fix — iOS Bug Fixer

Find the root cause. Apply the minimal fix. Add a regression test.

## ⚠️  Requirements

**This skill requires macOS + Xcode + physical iPhone.**
Running on Windows: Cannot run on Windows.

## Iron Law

**NO FIX WITHOUT REPRODUCING FIRST.**

If the bug cannot be reproduced, do not touch the code. Investigate further until reproduction is confirmed.

---

## Preamble

```bash
if [[ "$(uname)" != "Darwin" ]]; then
  echo "ERROR: iOS bug fixing requires macOS."
  exit 1
fi

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔨 iOS FIX — $(date +%Y-%m-%d)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
```

---

## Phase 1 — Reproduce

Get precise reproduction steps from the owner:
1. What exact steps trigger the bug?
2. What device + iOS version?
3. Is it deterministic (always happens) or intermittent?
4. What's the exact error message / crash?

```bash
# Read crash logs
find ~/Library/Logs/CrashReporter/ -name "*.crash" 2>/dev/null | head -5
find . -name "*.crash" 2>/dev/null | head -5

# Get current crash log if app just crashed
xcrun simctl spawn booted log stream --type error 2>/dev/null | head -20
```

**STOP if not reproducible.** Note: "Cannot reproduce. Needs more information." Do not proceed to fix.

---

## Phase 2 — Locate Root Cause

Once reproduced, trace to root cause:

```bash
# Read the crash stack trace
# Find the relevant Swift files
grep -rn "[SYMBOL_FROM_CRASH]" --include="*.swift" . 2>/dev/null | head -10
```

Read the relevant source files. Understand exactly WHY the crash/bug happens.

Do not fix until the cause is understood with confidence.

---

## Phase 3 — Apply Minimal Fix

Apply the smallest possible fix that addresses the root cause:
- Don't refactor unrelated code
- Don't add features while fixing
- Single commit, single purpose

```bash
# Build to verify fix compiles
xcodebuild -scheme "[SCHEME]" -destination "platform=iOS Simulator,name=iPhone 16" build 2>&1 | tail -10
```

---

## Phase 4 — Verify Fix

Reproduce the original steps. Confirm the bug is gone.

Test adjacent functionality to confirm nothing broke:
- The feature the bug was in
- Any feature that touches the same code
- The feature immediately above and below in the nav

---

## Phase 5 — Add Regression Test

Add a unit or UI test that would have caught this bug:

```bash
mkdir -p test/fixtures/ios-fix/
```

Test file location: `[TestTarget]/[FeatureName]Tests.swift`

Test naming: `func test_[description_of_bug_that_was_fixed]()`

---

## Phase 6 — Commit

```bash
git add -A
git commit -m "fix: [description of what was fixed]

Fixes: [description of the bug]
Root cause: [one-line explanation]
Co-Authored-By: Claude Sonnet 4.6 <you@example.com>"
```
