---
name: plan-ceo-review
version: 1.0.0
description: |
  CEO/founder-mode plan review. Four scope modes: SCOPE EXPANSION (find what's
  missing), SELECTIVE EXPANSION (deepen one area), HOLD SCOPE (validate current),
  SCOPE REDUCTION (cut to MVP). Challenges premises, checks business fundamentals,
  asks the questions investors would ask. Saves updated plan.
  Triggers: "ceo review", "founder review", "business review of plan", "review scope"
triggers:
  - ceo review
  - founder review
  - business review of plan
  - review scope
  - challenge this plan
  - is this the right thing to build
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - Glob
  - Grep
  - AskUserQuestion
  - WebSearch
---

# /plan-ceo-review — CEO/Founder Plan Review

Is this the right thing to build? Is this the right scope? Are we solving a real problem?

## When to Run

- Before committing to a spec or architecture
- When scope feels off (too big or too small)
- When you want a business-first sanity check on a technical plan

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "👔 CEO REVIEW — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
```

---

## Phase 1 — Read the Plan

Read every relevant document:
- PLAN.md / SPEC.md / CLAUDE.md
- Any brief or PRD in the project

Build a mental model of:
- What is being built
- Who it's for
- What problem it solves
- What the scope is

---

## Phase 2 — Choose Review Mode

Ask the owner which mode:

**Option A — SCOPE EXPANSION:**
> Find what's missing. What should be in the plan that isn't? What would make this 10x more valuable?

**Option B — SELECTIVE EXPANSION:**
> One area needs more depth. Which section? Expand that section with more detail, edge cases, and requirements.

**Option C — HOLD SCOPE:**
> Validate what's here. Is this scope the right size? Is every item justified? What's the confidence level on each assumption?

**Option D — SCOPE REDUCTION:**
> Cut to the minimum. What's the single core thing that must work? Everything else is a phase 2. What's the MVP?

---

## Phase 3 — CEO Forcing Questions

Regardless of mode, ask these questions about the plan:

1. **Demand reality:** "Do we have evidence that real users want this? Or are we assuming?"
2. **Status quo:** "What are these users doing today without this? Is that so bad they'll switch?"
3. **Desperate specificity:** "Who specifically is the first user? Name them. What does their day look like?"
4. **Narrowest wedge:** "What's the one capability that, if it worked perfectly, would make this worth building?"
5. **Observation:** "Have we watched a real user try to do this thing? What happened?"
6. **Future-fit:** "In 2 years, is this still relevant? What changes if [AI / market / regulation] shifts?"

For each question, either find the answer in the plan or flag it as a gap.

---

## Phase 4 — Business Fundamentals Check

```
BUSINESS FUNDAMENTALS
━━━━━━━━━━━━━━━━━━━━━
User problem:         [clearly defined? Y/N]
Evidence of demand:   [validated? Y/N — source?]
Who pays:             [identified? Y/N]
Why now:              [timing justified? Y/N]
Competitive moat:     [exists? Y/N — what is it?]
Success metric:       [defined? Y/N — what's the number?]
Phase 2 path:         [clear? Y/N]
```

Flag any N as a risk.

---

## Phase 5 — Scope Assessment

For HOLD mode:
```
SCOPE ASSESSMENT
━━━━━━━━━━━━━━━━━━━━━
Total items:  [N]
Justified:    [N] — directly serve the core problem
Nice-to-have: [N] — valuable but not essential
Scope creep:  [N] — shouldn't be in this version
```

For REDUCTION mode:
Identify the single irreducible core.
Everything else gets moved to a "Phase 2" section in the plan.

For EXPANSION mode:
List what's missing with priority:
1. [Missing item] — [why it matters]

---

## Phase 6 — CEO Verdict

```
CEO VERDICT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Mode:        [EXPANSION / SELECTIVE / HOLD / REDUCTION]
Confidence:  [High / Medium / Low] in current plan

Top 3 risks:
  1. [Risk]
  2. [Risk]
  3. [Risk]

Recommended before building:
  1. [Action]
  2. [Action]

Build signal: [✅ Build it / 🟡 Build it after addressing risks / 🔴 Rethink first]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Phase 7 — Update Plan (if confirmed)

Ask: "Should I update the plan with the CEO review findings?"

If yes: add a `## CEO Review — [DATE]` section. Apply scope changes if REDUCTION mode. Save.

---

## Quality Gates

- [ ] All 6 forcing questions answered or flagged
- [ ] Business fundamentals table completed
- [ ] Scope assessment done (in relevant mode)
- [ ] CEO verdict produced with build signal
- [ ] Plan updated if confirmed
