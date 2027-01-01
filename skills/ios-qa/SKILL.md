---
name: ios-qa
version: 1.0.0
description: |
  Live iOS device QA testing. Connects to a physical iPhone via USB, installs
  a debug build, and runs systematic QA testing through a vision-driven loop.
  Tests all screens, interactions, and edge cases on real hardware.
  REQUIRES: macOS + Xcode + physical iPhone connected via USB.
  Triggers: "ios qa", "test on iphone", "ios testing", "test the ios app"
triggers:
  - ios qa
  - test on iphone
  - ios testing
  - test the ios app
  - qa the ios app
  - run ios tests
allowed-tools:
  - Bash
  - Read
  - Write
  - AskUserQuestion
  - mcp__Claude_in_Chrome__list_connected_browsers
  - mcp__Claude_in_Chrome__select_browser
  - mcp__Claude_in_Chrome__navigate
  - mcp__Claude_in_Chrome__read_page
---

# /ios-qa — Live iOS Device QA

Test the iOS app on a real iPhone. Find what simulators miss.

## ⚠️  Requirements

**This skill requires macOS.**
- macOS with Xcode installed
- Physical iPhone connected via USB
- Developer mode enabled on the iPhone
- Project builds and installs successfully

Running on Windows: This skill cannot run on Windows. Switch to a macOS machine to use this skill.

---

## Preamble

```bash
# macOS only
if [[ "$(uname)" != "Darwin" ]]; then
  echo "ERROR: iOS QA requires macOS. Current OS: $(uname)"
  echo "This skill cannot run on Windows or Linux."
  exit 1
fi

TODAY=$(date +"%Y-%m-%d")
PROJECT=$(basename "$(pwd)")
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📱 iOS QA — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Project: $PROJECT"

# Check for connected devices
xcrun xctrace list devices 2>/dev/null | grep -v "Simulator" | head -10
```

---

## Phase 0 — Warm Start

Verify prerequisites:

```bash
# Xcode command line tools
xcode-select --print-path 2>/dev/null || echo "ERROR: Xcode not installed"

# Connected device
xcrun xctrace list devices 2>/dev/null | grep -v Simulator | grep -v "^==" | head -5

# Build target
cat *.xcodeproj/project.pbxproj 2>/dev/null | grep PRODUCT_NAME | head -3
```

Ask the owner:
1. **Which scheme/target to test?**
2. **Debug build or TestFlight build?**
3. **QA scope?** Options: `Quick (critical flows only)` | `Full (all screens + edge cases)`

---

## Phase 1 — Build and Install

```bash
# Build and install to connected device
xcodebuild \
  -scheme "[SCHEME]" \
  -destination "platform=iOS,name=[DEVICE_NAME]" \
  -configuration Debug \
  build 2>&1 | tail -20
```

If build fails: show errors, stop here.

---

## Phase 2 — Read Source for Test Plan

```bash
# Get all SwiftUI views / UIViewControllers
find . -name "*.swift" -not -path "*/Pods/*" 2>/dev/null | \
  xargs grep -l "struct.*View\|UIViewController" | head -20

# Get navigation structure
grep -rn "NavigationView\|NavigationStack\|TabView" \
  --include="*.swift" . 2>/dev/null | head -10
```

Build a mental map of all screens.

---

## Phase 3 — Test Execution

For each screen/flow in the app:

**Navigation:**
- [ ] All tab bar items navigate correctly
- [ ] Back navigation works (swipe back gesture)
- [ ] No dead-end screens (always a way back)

**Core Flows:**
- [ ] Main user flow works end-to-end
- [ ] All CTAs/buttons respond to tap
- [ ] Forms validate correctly
- [ ] Success/error states appear correctly

**iOS-Specific:**
- [ ] Safe area respected (no content behind home indicator)
- [ ] Dynamic Type: text readable at large sizes
- [ ] Dark Mode: UI looks correct
- [ ] Rotation: landscape handled (or locked correctly)
- [ ] Background/foreground transition: app state preserved

**Performance:**
- [ ] No visible frame drops on scroll
- [ ] Launch time reasonable (<3 seconds)
- [ ] No memory warnings in console

---

## Phase 4 — Bug Report

For each bug found:
```
BUG-[N]: [Title]
Screen: [Screen name]
iOS Version: [version]
Device: [device name]
Severity: Critical / High / Medium / Low
Steps:
  1. [Step]
  2. [Step]
  3. [Observe: ...]
Expected: [what should happen]
Actual: [what happens]
```

---

## Phase 5 — QA Report

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📱 iOS QA REPORT — [PROJECT]
Date:    [TODAY]
Device:  [device name + iOS version]
Build:   [version/build number]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Screens tested:    [N]
Bugs found:        [N]
Critical:          [N]
High:              [N]

[Bug list]

VERDICT: [✅ Ready for TestFlight / 🟡 Fix criticals first / 🔴 Not ready]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Save to: `.claude/qa/ios-qa-[DATE].md`
