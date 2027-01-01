---
name: auto-review
version: 1.0.0
description: |
  Full automated plan review pipeline. Runs CEO → Design → Eng → DX reviews
  in sequence using parallel sub-agents. Each review mode challenges the plan
  from a different angle. Use before starting any significant build.
  Triggers: "review my plan", "check this plan", "full plan review", "autoplan"
triggers:
  - review my plan
  - full plan review
  - check this plan
  - auto review
  - autoplan
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - Glob
  - Grep
  - AskUserQuestion
  - Agent
---

# /auto-review — Full Plan Review Pipeline

Run all four review lenses on a plan before a single line of code is written.

## When to Run

- Before starting any significant feature or project
- When a spec or plan document exists and needs stress-testing
- When you want parallel adversarial review without doing it yourself

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
PROJECT=$(basename "$(pwd)")
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔍 AUTO-REVIEW — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Project: $PROJECT"
git log --oneline -5 2>/dev/null || true
```

---

## Phase 1 — Locate the Plan

Find the plan to review:

```bash
find . -name "*.md" -not -path "*/node_modules/*" -not -path "*/.git/*" | \
  xargs grep -l "## Plan\|## Spec\|## Feature\|## Roadmap\|## Architecture" 2>/dev/null | head -5
```

Ask if not obvious:
- "Which file contains the plan to review?" — provide found candidates as options

---

## Phase 2 — Run Four Reviews in Parallel

Spawn four sub-agents, each reading the plan and reviewing from a different lens:

**Agent 1 — CEO/Founder Review:**
Read the plan. Challenge it from a business lens:
- Does this solve a real user problem?
- Is scope proportional to the business value?
- What are we NOT building that we should be?
- What assumptions need to be validated before building?
- What's the minimum to prove the concept?
Output: Written CEO review with 3-5 specific challenges and a scope recommendation.

**Agent 2 — Design Review:**
Read the plan. Challenge it from a design lens:
- Is the user journey clear end-to-end?
- What flows are missing from the spec?
- Where will users get confused?
- What empty/error/loading states are not specified?
- Is this consistent with the existing design system?
Output: Written design review with 0-10 score per dimension and specific gaps.

**Agent 3 — Engineering Review:**
Read the plan. Challenge it from a technical lens:
- What architecture decisions are locked in early?
- What data model assumptions are baked in?
- Where are the performance bottlenecks?
- What's missing from the error handling plan?
- What will be painful to change in 6 months?
Output: Written eng review with architecture diagram (ASCII), risk table, and recommended changes.

**Agent 4 — DX Review (Developer Experience):**
Read the plan. Challenge it from a DX lens:
- How painful will it be to run this locally?
- What's missing from the setup/onboarding story?
- Are there confusing naming conventions?
- What debugging experience is missing?
- What would make this a joy vs a chore to work on?
Output: Written DX review with specific improvement recommendations.

---

## Phase 3 — Synthesise

After all four reviews return:

1. Identify **conflicts** between reviews (e.g., CEO wants smaller scope, Eng says the minimal version still has architectural debt)
2. Identify **consensus findings** (things multiple reviewers flagged independently)
3. Produce a **priority list** of changes to make before building:

```
REVIEW SYNTHESIS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
CONSENSUS (flagged by 2+ reviewers):
  1. [Finding]
  2. [Finding]

CEO FLAGS:
  1. [Issue] → [Recommended change]

DESIGN FLAGS:
  1. [Issue] → [Recommended change]

ENG FLAGS:
  1. [Issue] → [Recommended change]

DX FLAGS:
  1. [Issue] → [Recommended change]

PRIORITY CHANGES (do before building):
  1. [Must-do change]
  2. [Must-do change]
  3. [Should-do change]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Phase 4 — Update the Plan

Ask the owner: "Should I update the plan file with these changes now?"

If yes:
- Apply the priority changes to the plan document
- Add a `## Review Notes — [DATE]` section at the bottom
- Preserve the original plan content — only add/amend, don't delete
- Save the updated plan

---

## Quality Gates

- [ ] All four review lenses completed
- [ ] Consensus findings identified
- [ ] Priority change list produced
- [ ] Plan updated (if confirmed)
- [ ] No major unresolved conflicts between reviewers

---

## Edge Cases

**No plan document exists:**
Ask the owner to describe the plan in the conversation. Create a `PLAN.md` from the description, then review it.

**Plan is very large (50+ pages):**
Summarise by section first. Review the summary. Flag which sections need deep review.

**Reviews conflict sharply:**
Present the conflict clearly. Ask the owner to decide. Don't silently pick one side.
