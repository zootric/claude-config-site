---
name: pair-agent
version: 1.0.0
description: |
  Pair a remote Claude session with the local browser for collaborative
  browser-assisted tasks. Generates setup instructions and a shared context
  so a sub-agent can use the browser MCP alongside the main session.
  Useful for complex multi-step web automations that need parallel processing.
  Triggers: "pair agent", "remote agent browser", "agent browser session"
triggers:
  - pair agent
  - remote agent browser
  - agent browser session
  - connect agent to browser
  - spawn browser agent
allowed-tools:
  - Read
  - Write
  - AskUserQuestion
  - Agent
  - mcp__Claude_in_Chrome__list_connected_browsers
  - mcp__Claude_in_Chrome__select_browser
  - mcp__Claude_in_Chrome__tabs_create_mcp
---

# /pair-agent — Pair a Sub-Agent with the Browser

Spawn a sub-agent that can use the browser MCP alongside the main session.

## When to Run

- Complex browser automations that benefit from a dedicated agent
- When you want a sub-agent to handle web research while the main session handles code
- Parallel processing: one agent scrapes, another processes the data

---

## Preamble

```bash
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "PAIR AGENT — $(date +%Y-%m-%d)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
```

---

## Phase 1 — Define the Task

Ask the owner:
1. **What should the browser agent do?** Describe the task
2. **What should it produce?** Options: `Structured data` | `Screenshots` | `Completed form submission` | `Report`
3. **Should it run in parallel with this session?** Options: `Yes — run now while I do other work` | `No — sequential`

---

## Phase 2 — Prepare Browser Context

```
list_connected_browsers → get current browser session info
tabs_create_mcp → optionally open a new tab for the agent's work
```

---

## Phase 3 — Spawn the Agent

Use the Agent tool to spawn a sub-agent with browser access:

```
Agent(
  subagent_type: "general-purpose",
  description: "[task description]",
  prompt: "
    You have access to Claude in Chrome MCP browser tools.

    Task: [describe the specific task]

    Start by:
    1. list_connected_browsers to find the active browser
    2. select_browser to connect
    3. navigate to [URL]
    4. [specific steps]

    Output: [what to return as the final message]
  "
)
```

---

## Phase 4 — Coordinate Results

After the sub-agent completes:
- Receive its output (the agent's final message)
- Integrate with the main session's work
- Present the combined result to the owner

---

## Edge Cases

**Sub-agent can't connect to browser:** Ensure the browser has the Claude in Chrome extension and is open. Restart the sub-agent.

**Parallel work conflicts (same tab):** Use `tabs_create_mcp` to give the sub-agent its own tab.

**Agent finishes before main session:** Store the agent's output in a `.claude/tmp/` file for use when the main session is ready.
