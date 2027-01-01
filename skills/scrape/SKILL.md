---
name: scrape
version: 1.0.0
description: |
  Pull data from a web page using Claude in Chrome MCP. First call prototypes
  the extraction and returns structured data. Use when asked to "scrape",
  "get data from", "pull from", "extract from", or "what's on" a page.
  Read-only — for mutating flows (form fills, submissions), use /automate instead.
triggers:
  - scrape this page
  - get data from
  - pull from
  - extract from
  - what is on
  - scrape the site
  - get the content from
allowed-tools:
  - Read
  - Write
  - AskUserQuestion
  - mcp__Claude_in_Chrome__navigate
  - mcp__Claude_in_Chrome__read_page
  - mcp__Claude_in_Chrome__get_page_text
  - mcp__Claude_in_Chrome__find
  - mcp__Claude_in_Chrome__javascript_tool
  - mcp__Claude_in_Chrome__list_connected_browsers
  - mcp__Claude_in_Chrome__select_browser
  - mcp__Claude_in_Chrome__tabs_create_mcp
  - mcp__Claude_in_Chrome__read_network_requests
---

> **Placeholders:** `YOUR_PROVIDER` stands for a product name that was
> removed. Fill it in before running any command below. A search or a check
> left unfilled will run, find nothing, and look like a pass.

# /scrape — Web Page Data Extraction

Navigate to a page, read its content, extract structured data.

## When to Run

- Extracting pricing, contact info, or content from a web page
- Monitoring a page for changes
- Pulling competitor data for research
- Extracting data for import into the database platform or a spreadsheet

---

## Preamble

```bash
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "SCRAPE — $(date +%Y-%m-%d)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
```

---

## Phase 1 — Clarify Intent

If not already clear, ask:
1. **What URL?** — which page to scrape
2. **What data?** — what specifically to extract (all text / specific fields / tables / links)
3. **What format?** — JSON / CSV / markdown table / plain list

---

## Phase 2 — Navigate and Read

```
list_connected_browsers → select browser
navigate → [URL]
read_page → get full DOM + screenshot
```

If the page is paginated or requires scrolling:
```
javascript_tool → window.scrollTo(0, document.body.scrollHeight)
read_page → get additional content
```

---

## Phase 3 — Extract Data

**For structured data (tables, lists, cards):**
```
find → [CSS selector for the repeating element]
javascript_tool → extract data via querySelectorAll
```

**For specific text fields:**
```
find → [selector for each field]
get_page_text → clean text extraction
```

**For network-sourced data (API responses):**
```
read_network_requests → find the API call returning the data
→ Extract from the JSON response directly (faster and cleaner than DOM scraping)
```

---

## Phase 4 — Structure the Output

Format the extracted data in the requested format:

**JSON:**
```json
{
  "source": "[URL]",
  "scraped_at": "[TIMESTAMP]",
  "data": []
}
```

**CSV/Table:**
```
| Column 1 | Column 2 | Column 3 |
|----------|----------|----------|
| [value]  | [value]  | [value]  |
```

---

## Phase 5 — Save if Requested

If the owner asks to save the data:
```bash
mkdir -p .claude/scrapes
```

Save to `.claude/scrapes/[domain]-[date].json`

---

## Quality Gates

- [ ] Page successfully loaded
- [ ] All requested data fields extracted
- [ ] Data formatted in requested format
- [ ] Pagination handled (if multi-page)
- [ ] Saved to file if requested

---

## Edge Cases

**Page requires login:** Run /setup-browser-auth first.

**JavaScript-rendered content not loading:** Use `javascript_tool` to wait: `await new Promise(r => setTimeout(r, 2000))` then re-read.

**Anti-scraping measures (CAPTCHA, rate limiting):** Note the block to the-owner. Manual intervention or a different approach needed.

**Data behind a paywall:** Cannot scrape paid content. Note this and suggest alternatives.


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
