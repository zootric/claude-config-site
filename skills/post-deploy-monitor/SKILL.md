---
name: post-deploy-monitor
version: 1.0.0
description: |
  Post-deployment production monitor. After a deploy lands, captures a production
  baseline, checks all critical pages every 60 seconds for N minutes, and alerts
  if anything breaks. Like a canary that watches production after you ship.
  Triggers: "monitor after deploy", "watch production", "post deploy check", "canary"
triggers:
  - monitor after deploy
  - watch production
  - post deploy check
  - canary
  - monitor production
  - watch for regressions
  - keep an eye on production
allowed-tools:
  - Bash
  - Read
  - Write
  - AskUserQuestion
  - mcp__Claude_in_Chrome__navigate
  - mcp__Claude_in_Chrome__read_page
  - mcp__Claude_in_Chrome__read_console_messages
  - mcp__Claude_in_Chrome__read_network_requests
  - mcp__Claude_in_Chrome__list_connected_browsers
  - mcp__Claude_in_Chrome__select_browser
---

# /post-deploy-monitor — Production Monitor

Watch production after a deploy. Catch regressions before users do.

## When to Run

- Immediately after a production deploy
- When deploying a risky change
- "Keep an eye on production for 10 minutes"

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d %H:%M")
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "POST-DEPLOY MONITOR — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
```

---

## Phase 1 — Config

Ask:
1. **Production URL?** (or read from CLAUDE.md Deploy Configuration section)
2. **Which pages to check?** Default: homepage + top 3 pages from nav
3. **How long to monitor?** Options: 5 minutes, 10 minutes, 30 minutes, Until I tell you to stop
4. **What just changed?** (helps focus checks on affected areas)

---

## Phase 2 — Capture Baseline

Connect to the browser and capture the production state immediately after deploy:

```
list_connected_browsers → connect
navigate → [production URL]
read_page → capture baseline screenshot + DOM state
read_console_messages → note any pre-existing errors
read_network_requests → note baseline network calls
```

For each monitored page:
- Record: page title, HTTP status, console errors, key visible elements

---

## Phase 3 — Monitor Loop

Check all pages once per minute for the configured duration:

Each check:
```
navigate → [page]
read_page → compare to baseline
read_console_messages → any new errors?
```

Flag immediately if:
- Page returns error (500, white screen)
- New console errors appeared
- Expected elements are missing
- Loading significantly slower than baseline

---

## Phase 4 — Alert on Issues

If an issue is detected:
```
PRODUCTION ISSUE DETECTED
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Time:     [timestamp]
Page:     [URL]
Issue:    [description]
Baseline: [what it looked like before]
Now:      [what it looks like now]

Recommended action: [rollback / hotfix / investigate]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Phase 5 — End of Monitor Report

```
MONITOR REPORT — [DURATION] monitoring complete
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Pages checked:  [N] pages x [N] checks = [N] total
Issues found:   [N]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Issue list or "All checks passed"]

Verdict: [Production stable / Issues require action]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Edge Cases

**Issue found immediately (deploy broken):** Stop monitoring. Report to the owner. Recommend rollback: git revert HEAD then git push.

**Flaky issue (appears then disappears):** Note as intermittent. Continue monitoring. Report frequency.

**the owner says stop:** Stop monitoring. Produce the report up to that point.
