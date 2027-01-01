---
name: automate
version: 1.0.0
description: |
  Browser automation for mutating flows: form fills, button clicks, submissions,
  logins, and multi-step web workflows. Different from /scrape (read-only) —
  this skill TAKES ACTIONS in the browser. Always shows a preview before executing
  destructive actions.
  Triggers: "automate", "fill this form", "submit this", "click through", "browser automation"
triggers:
  - automate
  - fill this form
  - submit this
  - click through
  - browser automation
  - automate this workflow
  - fill and submit
allowed-tools:
  - Read
  - Write
  - AskUserQuestion
  - mcp__Claude_in_Chrome__navigate
  - mcp__Claude_in_Chrome__read_page
  - mcp__Claude_in_Chrome__find
  - mcp__Claude_in_Chrome__form_input
  - mcp__Claude_in_Chrome__javascript_tool
  - mcp__Claude_in_Chrome__list_connected_browsers
  - mcp__Claude_in_Chrome__select_browser
  - mcp__Claude_in_Chrome__tabs_create_mcp
  - mcp__Claude_in_Chrome__read_console_messages
  - mcp__Claude_in_Chrome__shortcuts_execute
  - mcp__Claude_in_Chrome__computer
---

# /automate — Browser Automation (Mutating)

Take actions in the browser: fill forms, click buttons, submit workflows.

## When to Run

- Filling out a form on behalf of the owner
- Automating a repetitive multi-step web workflow
- Testing form submission flows during QA
- Bulk actions across a web interface

**Note:** This skill TAKES ACTIONS. It changes state. Use /scrape for read-only data extraction.

---

## Preamble

```bash
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🤖 AUTOMATE — $(date +%Y-%m-%d)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Mode: MUTATING — browser actions will be taken"
```

---

## Phase 1 — Clarify the Automation

Ask the owner:
1. **What URL / starting point?**
2. **What exactly should be done?** (step by step if possible)
3. **What data to use?** (form values, credentials, etc.)
4. **What's the success condition?** (how do we know it worked?)

---

## Phase 2 — Preview Before Acting

Before taking any action, always:
1. Navigate to the page
2. Read the page to confirm it's what's expected
3. Show the owner what will be done: "I'll fill [field] with [value], then click [button]"
4. Wait for confirmation: "Confirm?" before executing

For **destructive actions** (deleting, publishing, submitting orders, charging cards):
- Require explicit "yes, proceed" confirmation
- Never assume confirmation from prior messages

---

## Phase 3 — Execute the Automation

```
list_connected_browsers → connect
navigate → [URL]
read_page → confirm correct page

[For each step:]
find → [element selector/text]
form_input → [fill or click]
read_page → verify state after each action
```

If a step fails: stop, explain what happened, ask how to proceed.

---

## Phase 4 — Verify Success

After the automation completes:
```
read_page → screenshot + DOM
read_console_messages → any errors?
```

Confirm the success condition is met.

```
AUTOMATION COMPLETE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Actions taken: [N]
Result: [what happened]
Success: [✅ Yes / ❌ No — what went wrong]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Edge Cases

**Page changes unexpectedly mid-automation:** Stop. Read the current page state. Report to the-owner. Ask how to proceed.

**CAPTCHA encountered:** Stop. Ask the owner to complete the CAPTCHA manually. Resume when they confirm.

**Confirmation dialog appears unexpectedly:** Read the dialog content. Do NOT click through without showing the owner what it says.

**Automation runs but has side effects:** (e.g., email sent, order placed) — always mention these to the owner in the result.
