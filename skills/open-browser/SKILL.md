---
name: open-browser
version: 1.0.0
description: |
  Open and control a browser session using Claude in Chrome MCP. Provides
  navigation, screenshots, DOM inspection, form interaction, and console log
  reading. The browser entrypoint for all web automation in your-team.
  Use when asked to "open browser", "browse to", "take a screenshot", "check the site visually".
  Also documents all available browser MCP tools for reference.
triggers:
  - open browser
  - browse to
  - take a screenshot
  - check the site visually
  - open chrome
  - launch browser
  - view the page
allowed-tools:
  - Bash
  - Read
  - AskUserQuestion
  - mcp__Claude_in_Chrome__navigate
  - mcp__Claude_in_Chrome__read_page
  - mcp__Claude_in_Chrome__get_page_text
  - mcp__Claude_in_Chrome__find
  - mcp__Claude_in_Chrome__form_input
  - mcp__Claude_in_Chrome__javascript_tool
  - mcp__Claude_in_Chrome__read_console_messages
  - mcp__Claude_in_Chrome__read_network_requests
  - mcp__Claude_in_Chrome__list_connected_browsers
  - mcp__Claude_in_Chrome__select_browser
  - mcp__Claude_in_Chrome__tabs_create_mcp
  - mcp__Claude_in_Chrome__tabs_close_mcp
  - mcp__Claude_in_Chrome__tabs_context_mcp
  - mcp__Claude_in_Chrome__resize_window
  - mcp__Claude_in_Chrome__shortcuts_execute
  - mcp__Claude_in_Chrome__gif_creator
  - mcp__Claude_in_Chrome__upload_image
  - mcp__Claude_in_Chrome__file_upload
  - mcp__Claude_in_Chrome__computer
  - mcp__Claude_in_Chrome__switch_browser
  - mcp__Claude_in_Chrome__browser_batch
---

> **Placeholders:** `YOUR_PROVIDER` stands for a product name that was
> removed. Fill it in before running any command below. A search or a check
> left unfilled will run, find nothing, and look like a pass.

# /open-browser — Browser Control via Claude in Chrome MCP

Navigate, inspect, screenshot, and automate web pages using the Claude in Chrome MCP.

## Browser MCP — Available Tools Reference

### Navigation
- `mcp__Claude_in_Chrome__navigate` — Navigate to a URL
- `mcp__Claude_in_Chrome__list_connected_browsers` — List available browser sessions
- `mcp__Claude_in_Chrome__select_browser` — Select which browser to use
- `mcp__Claude_in_Chrome__switch_browser` — Switch active browser

### Reading Pages
- `mcp__Claude_in_Chrome__read_page` — Read full page DOM (with screenshot)
- `mcp__Claude_in_Chrome__get_page_text` — Get page text content only
- `mcp__Claude_in_Chrome__find` — Find elements by selector or text

### Interactions
- `mcp__Claude_in_Chrome__form_input` — Fill form fields and submit
- `mcp__Claude_in_Chrome__javascript_tool` — Execute JavaScript in the page
- `mcp__Claude_in_Chrome__shortcuts_execute` — Execute keyboard shortcuts
- `mcp__Claude_in_Chrome__file_upload` — Upload a file via input element
- `mcp__Claude_in_Chrome__upload_image` — Upload an image
- `mcp__Claude_in_Chrome__computer` — Click/type/move mouse on page

### Tabs
- `mcp__Claude_in_Chrome__tabs_create_mcp` — Open a new tab
- `mcp__Claude_in_Chrome__tabs_close_mcp` — Close a tab
- `mcp__Claude_in_Chrome__tabs_context_mcp` — Get info about open tabs

### Debugging
- `mcp__Claude_in_Chrome__read_console_messages` — Read browser console logs
- `mcp__Claude_in_Chrome__read_network_requests` — Read network requests/responses
- `mcp__Claude_in_Chrome__resize_window` — Resize the browser window

### Capture
- `mcp__Claude_in_Chrome__browser_batch` — Run multiple browser commands in sequence
- `mcp__Claude_in_Chrome__gif_creator` — Capture a GIF of browser interactions

---

## Phase 1 — Connect to Browser

```
List connected browsers → select the correct one
```

If no browser is connected:
1. Open Chrome on your machine
2. Install the Claude in Chrome extension (if not installed)
3. Return here — the browser should now appear in `list_connected_browsers`

---

## Phase 2 — Navigate

```
Navigate to: [URL from the owner]
Read page: get DOM + screenshot
```

---

## Phase 3 — Use Case Routing

After opening the page, route to the appropriate flow:

**Visual QA / Screenshot:** Read page → describe what's visible → flag any layout issues

**Scraping / Data extraction:** Use `find` or `get_page_text` → parse the data → return structured output

**Form interaction:** Use `form_input` to fill fields → read page to verify state

**Debug / Console check:** `read_console_messages` → `read_network_requests` → identify errors

**Automation / Workflow:** Use `browser_batch` to chain multiple actions

---

## Common Patterns

### Take a screenshot and describe
```
navigate → [URL]
read_page → [take screenshot, read DOM]
→ describe what's visible
```

### Check console errors
```
navigate → [URL]
read_console_messages
read_network_requests
→ list all errors found
```

### Test a form
```
navigate → [URL]
find → [form selector]
form_input → [fill fields]
shortcuts_execute → [submit]
read_page → [verify result]
```

### Mobile viewport check
```
resize_window → width: 375, height: 812
navigate → [URL]
read_page → describe mobile layout
```

---

## Edge Cases

**Browser not connected:** Instruct user to open Chrome with Claude in Chrome extension active.

**Page requires login:** Navigate to login page, use `form_input` to log in, then navigate to target page.

**JavaScript-heavy page (SPA):** After navigation, wait a moment and call `read_page` again to get the fully-rendered DOM.

**Page behind auth (your host's deployment protection):** Log in via browser first, then navigate. Or use `setup-browser-auth` skill.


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
