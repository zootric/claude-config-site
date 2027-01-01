---
name: ios-sync
version: 1.0.0
description: |
  Sync iOS project configuration and dependencies. Runs pod install/update,
  resolves package dependencies (SPM), checks for outdated packages, and
  verifies the project builds cleanly after sync.
  REQUIRES: macOS + Xcode.
  Triggers: "ios sync", "update ios packages", "pod install", "sync ios deps"
triggers:
  - ios sync
  - update ios packages
  - pod install
  - sync ios deps
  - ios dependencies
  - sync ios project
allowed-tools:
  - Bash
  - Read
  - Write
  - AskUserQuestion
---

# /ios-sync — Sync iOS Dependencies

Keep packages up to date, resolve conflicts, verify clean build.

## ⚠️  Requirements

**This skill requires macOS + Xcode.**
Running on Windows: Cannot run.

---

## Preamble

```bash
if [[ "$(uname)" != "Darwin" ]]; then
  echo "ERROR: iOS sync requires macOS + Xcode."
  exit 1
fi

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔄 iOS SYNC — $(date +%Y-%m-%d)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Detect dependency manager
ls Podfile 2>/dev/null && echo "CocoaPods: YES" || echo "CocoaPods: NO"
ls Package.swift 2>/dev/null && echo "SPM: YES" || echo "SPM: NO"
ls *.xcworkspace 2>/dev/null && echo "Workspace: YES"
```

---

## Phase 1 — Detect Dependency Managers

```bash
# CocoaPods version
pod --version 2>/dev/null || echo "CocoaPods not installed"

# Xcode version
xcodebuild -version 2>/dev/null | head -2

# Swift version
swift --version 2>/dev/null | head -1
```

Ask if sync scope:
1. **What to sync?** Options: `CocoaPods only` | `SPM only` | `Both` | `Auto-detect`
2. **Update to latest or just install locked versions?** Options: `Install locked (Podfile.lock / Package.resolved)` | `Update to latest compatible`

---

## Phase 2 — CocoaPods Sync

If Podfile exists:

```bash
# Install or update
pod install 2>&1 | tail -20
# Or for update:
# pod update 2>&1 | tail -20

# Check for warnings
pod install 2>&1 | grep "WARN\|warning" | head -10
```

---

## Phase 3 — SPM Sync

If Package.swift exists:

```bash
# Resolve dependencies
swift package resolve 2>&1 | tail -10

# Show resolved versions
cat Package.resolved 2>/dev/null | python3 -c "
import json, sys
data = json.load(sys.stdin)
for p in data.get('pins', []):
    print(f\"{p['identity']}: {p['state'].get('version', p['state'].get('branch', '?'))}\")
" 2>/dev/null | head -20
```

---

## Phase 4 — Check for Outdated Packages

```bash
# CocoaPods: show outdated
pod outdated 2>/dev/null | head -20

# SPM: show current vs available (manual check via Xcode)
echo "For SPM updates: Xcode → File → Packages → Update to Latest Package Versions"
```

Flag any packages with known security vulnerabilities.

---

## Phase 5 — Verify Clean Build

```bash
xcodebuild \
  -scheme "[SCHEME]" \
  -destination "platform=iOS Simulator,name=iPhone 16" \
  clean build 2>&1 | tail -20
```

---

## Phase 6 — Sync Summary

```
iOS SYNC COMPLETE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
CocoaPods:  [✅ Updated / ⬜ Not used / ❌ Error]
SPM:        [✅ Resolved / ⬜ Not used / ❌ Error]
Build:      [✅ Clean / ❌ Errors]
Outdated:   [N] packages have updates available

Next: Run /ios-qa to verify the app works after the sync.
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```
