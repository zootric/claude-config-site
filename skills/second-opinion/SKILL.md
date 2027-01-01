---
name: second-opinion
version: 1.0.0
description: |
  Get a second opinion on code, a plan, or a technical decision using a
  parallel sub-agent as an independent reviewer. Three modes: Review (find issues),
  Challenge (adversarial — argue why it's wrong), Consult (advice on a decision).
  Useful for catching blind spots in your own work.
  Triggers: "second opinion", "challenge this", "review this with fresh eyes", "what do you think"
triggers:
  - second opinion
  - challenge this
  - review this with fresh eyes
  - what do you think
  - independent review
  - get another opinion
  - devil's advocate
allowed-tools:
  - Read
  - Write
  - Bash
  - Glob
  - Grep
  - Agent
  - AskUserQuestion
---

# /second-opinion — Independent Review via Sub-Agent

A parallel sub-agent reads the same code or plan and gives an independent opinion.

## When to Run

- Before finalising a technical decision
- After writing a solution — "am I missing anything?"
- When you want adversarial review ("find the holes in this")
- Before presenting to a client

---

## Phase 1 — Select Mode

Ask the owner which mode:

**Mode A — REVIEW:**
> Independent review. Find bugs, gaps, and issues I might have missed.

**Mode B — CHALLENGE:**
> Argue against this. Assume it's wrong. Find every reason this approach fails. Be adversarial.

**Mode C — CONSULT:**
> I'm deciding between [options]. Give me your honest recommendation with reasoning.

---

## Phase 2 — Gather Context

Read the relevant files:
- The code or plan to review
- CLAUDE.md (project context)
- Any recent changes (git diff if relevant)

---

## Phase 3 — Spawn Independent Reviewer

Use the Agent tool to spawn a sub-agent with no knowledge of this session's work:

For REVIEW mode:
```
Agent(
  description: "Independent code/plan review",
  prompt: "
    You are an independent senior engineer reviewing code with fresh eyes.
    You have no prior context about this project — approach it cold.
    
    Review the following [code/plan] and identify:
    1. Bugs or logic errors
    2. Security vulnerabilities
    3. Missing error handling
    4. Performance issues
    5. Architectural concerns
    6. Anything the original author might have missed
    
    Be specific: file, line, issue, suggested fix.
    
    [PASTE CONTENT HERE]
  "
)
```

For CHALLENGE mode:
```
Agent(
  description: "Adversarial review",
  prompt: "
    Your job is to argue against this approach. Be adversarial.
    Assume it has problems. Find every reason it fails.
    
    Do NOT validate what's good. Only find what's wrong.
    Be specific. Be ruthless. Be constructive.
    
    [PASTE CONTENT HERE]
  "
)
```

For CONSULT mode:
```
Agent(
  description: "Technical consultation",
  prompt: "
    I need to decide between these options: [OPTIONS]
    Context: [CONTEXT]
    
    Give me your honest recommendation. Don't hedge.
    Explain your reasoning. Identify the tradeoffs.
    What would you choose and why?
  "
)
```

---

## Phase 4 — Synthesise

Present the sub-agent's findings to the owner:

```
SECOND OPINION — [MODE]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Sub-agent findings presented clearly]

My view:
[Whether I agree/disagree with the sub-agent's findings and why]

Recommended actions:
  1. [Action]
  2. [Action]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Edge Cases

**Sub-agent agrees with original:** Still valuable. "Independent confirmation that the approach is sound."

**Sub-agent finds something critical:** Fix it immediately. Don't dismiss findings from the second opinion.

**Sub-agent is too aggressive (challenge mode):** Filter for actionable criticisms. Ignore purely theoretical objections with no practical impact.
