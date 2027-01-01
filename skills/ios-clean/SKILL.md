---
name: ios-clean
version: 1.0.0
description: |
  Remove debug-only code from an iOS app before release. Removes debug bridges,
  #if DEBUG blocks (keeping production logic), test-only view modifiers, and
  development scaffolding. Three phases: Inventory → Remove → Verify.
  Safe: always shows what will be removed before touching anything.
  REQUIRES: macOS + Xcode.
  Triggers: "ios clean", "clean ios app", "remove debug code", "prepare for release"
triggers:
  - ios clean
  - clean ios app
  - remove debug code
  - prepare ios for release
  - strip debug from ios
allowed-tools:
  - Bash
  - Read
  - Write
  - Edit
  - Grep
  - Glob
  - AskUserQuestion
---

# /ios-clean — Remove Debug Code for Release

Safely strip development scaffolding before submitting to App Store.

## ⚠️  Requirements

**This skill requires macOS + Xcode.**
Running on Windows: Cannot run.

---

## Preamble

```bash
if [[ "$(uname)" != "Darwin" ]]; then
  echo "ERROR: iOS clean requires macOS + Xcode."
  exit 1
fi

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🧹 iOS CLEAN — $(date +%Y-%m-%d)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

SWIFT_FILES=$(find . -name "*.swift" -not -path "*/Pods/*" 2>/dev/null | wc -l)
echo "Swift files to scan: $SWIFT_FILES"
```

---

## Phase 1 — Inventory (Show Before Removing)

Find all debug-only code:

```bash
echo "=== #if DEBUG blocks ==="
grep -rn "#if DEBUG" --include="*.swift" . 2>/dev/null

echo ""
echo "=== print() statements ==="
grep -rn "^\s*print(" --include="*.swift" . 2>/dev/null | grep -v "//.*print" | head -20

echo ""
echo "=== Debug-only view modifiers ==="
grep -rn "\.border\|\.background(Color\|debugLayouting\|layoutGuides" \
  --include="*.swift" . 2>/dev/null | head -10

echo ""
echo "=== TODO/FIXME comments ==="
grep -rn "TODO\|FIXME\|HACK\|XXX" --include="*.swift" . 2>/dev/null | head -20

echo ""
echo "=== Test files that shouldn't ship ==="
find . -name "*Debug*" -o -name "*Mock*" -o -name "*Stub*" 2>/dev/null | \
  grep -v "Tests\|Test\|Pods\|node_modules" | head -10
```

Show the inventory to the owner. Ask: "Shall I proceed with removing these items?"

---

## Phase 2 — Remove

Only remove AFTER the owner confirms the inventory.

**Remove print statements (keep intentional logging):**
```bash
# Preview what will be removed
grep -rn "^\s*print(" --include="*.swift" . 2>/dev/null | grep -v "Logger\|log\."
```

For each `print()` statement:
- If it's debug output → remove it
- If it's intentional user-visible output → keep it
- If unclear → flag it for the owner

**Clean #if DEBUG blocks:**
For each `#if DEBUG` block:
- If the entire block is debug-only → remove block + contents
- If the block contains production fallback → keep the `#else` branch, remove `#if DEBUG`/`#endif`

**Remove development comments:**
Remove TODOs that are resolved or no longer relevant. Keep TODOs that represent real future work.

---

## Phase 3 — Verify

```bash
# Build must pass after clean
xcodebuild \
  -scheme "[SCHEME]" \
  -destination "platform=iOS Simulator,name=iPhone 16" \
  clean build 2>&1 | tail -20
```

Run any existing tests:
```bash
xcodebuild test \
  -scheme "[SCHEME]" \
  -destination "platform=iOS Simulator,name=iPhone 16" 2>&1 | tail -20
```

---

## Phase 4 — Clean Summary

```
iOS CLEAN COMPLETE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Removed:
  print() statements:  [N]
  #if DEBUG blocks:    [N]
  TODO comments:       [N]
  Debug files:         [N]

Kept (intentional):
  [N] items kept with reason

Build: [✅ Pass / ❌ Fail]
Tests: [✅ Pass / ❌ Fail / ⬜ None]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```
