---
name: plan-eng-review
version: 1.0.0
description: |
  Engineering manager-mode plan review. Reviews architecture decisions, data model,
  system boundaries, performance considerations, error handling, and test coverage
  plan. Produces ASCII architecture diagram, risk table, and specific change list.
  Walks through issues interactively. Saves updated plan.
  Triggers: "eng review", "engineering review", "architecture review", "tech review"
triggers:
  - eng review
  - engineering review
  - architecture review
  - tech review
  - review the architecture
  - system design review
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - Glob
  - Grep
  - AskUserQuestion
---

> **Placeholders:** `YOUR_PROVIDER` stands for a product name that was
> removed. Fill it in before running any command below. A search or a check
> left unfilled will run, find nothing, and look like a pass.

# /plan-eng-review — Engineering Plan Review

Architecture, data model, system boundaries, and what will hurt in 6 months.

## When to Run

- Before writing any architecture code
- When a plan has non-obvious technical tradeoffs
- When you want an adversarial technical review of a spec

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔧 ENG REVIEW — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
```

---

## Phase 1 — Read All Technical Docs

Read: PLAN.md, SPEC.md, ARCHITECTURE.md, CLAUDE.md, package.json, schema files.

---

## Phase 2 — Architecture Diagram

Draw the system as an ASCII diagram:

```
[Browser/Client]
      │
      ▼
[Next.js App]─────[API Routes]
      │                │
      ▼                ▼
[YOUR_PROVIDER Auth]   [YOUR_PROVIDER DB]
                       │
                       ▼
                  [Row Level Security]
```

Highlight:
- System boundaries (what's in scope vs external)
- Data flows between components
- Auth boundaries
- External service dependencies

Flag anything in the plan that the diagram reveals as unclear.

---

## Phase 3 — Data Model Review

For every entity in the system:
- Is the schema defined or implied?
- Are relationships (FK, many-to-many) explicit?
- Are indexes planned for query patterns?
- Are soft deletes / audit trails needed?
- RLS policies: are they specified?

```
DATA MODEL GAPS
─────────────────────────────
[Entity]: [missing or unclear element]
[Entity]: [missing FK / missing RLS policy]
```

---

## Phase 4 — Risk Table

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| [Architecture lock-in] | H/M/L | H/M/L | [How to avoid] |
| [N+1 query] | H/M/L | H/M/L | [How to avoid] |
| [Missing auth check] | H/M/L | H/M/L | [How to avoid] |
| [No rate limiting] | H/M/L | H/M/L | [How to avoid] |

Add any risks specific to the plan.

---

## Phase 5 — Engineering Checklist

Review the plan against each item:

**Architecture:**
- [ ] Single responsibility per component/route
- [ ] No circular dependencies in data flow
- [ ] Auth checked at API layer (not just UI)
- [ ] Environment variables not hardcoded

**Data:**
- [ ] Schema matches the query patterns described
- [ ] Migrations strategy defined
- [ ] Sensitive data encrypted at rest (if applicable)
- [ ] Backup/recovery plan exists, with a tested restore (not assumed)

**Performance:**
- [ ] N+1 queries identified and addressed
- [ ] Pagination on all list endpoints
- [ ] Images optimised / lazy loaded
- [ ] Bundle size considered

**Error Handling:**
- [ ] Every async operation has error handling
- [ ] User-facing errors are human-readable
- [ ] Server errors are logged (not swallowed)
- [ ] Graceful degradation when external services fail

**Testing:**
- [ ] Unit test plan for critical business logic
- [ ] Integration test plan for API routes
- [ ] E2E test plan for critical flows
- [ ] Test data strategy (seeding / fixtures)

**Production readiness (`/production-readiness`):**
- [ ] Triggers identified (B1 to B9) and recorded in the project CLAUDE.md
- [ ] Every applicable item has a place in the plan, or an explicit "not now" with the reason
- [ ] Function region = database region

---

## Phase 6 — Engineering Verdict

```
ENG REVIEW VERDICT
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Architecture:    [✅ Solid / 🟡 Issues / 🔴 Rethink]
Data model:      [✅ Solid / 🟡 Issues / 🔴 Rethink]
Performance:     [✅ OK / 🟡 Risks / 🔴 Blockers]
Error handling:  [✅ Planned / 🟡 Partial / 🔴 Missing]
Test coverage:   [✅ Planned / 🟡 Partial / 🔴 Missing]

Top 3 engineering risks:
  1. [Risk]
  2. [Risk]
  3. [Risk]

Must-fix before building:
  1. [Item]
  2. [Item]

Build signal: [✅ Build it / 🟡 Address risks first / 🔴 Redesign needed]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Phase 7 — Update Plan

Ask: "Should I update the plan with engineering review findings?"

If yes: apply fixes, add `## Eng Review — [DATE]` section. Save.

---

## Quality Gates

- [ ] Architecture diagram produced
- [ ] Data model gaps identified
- [ ] Risk table completed
- [ ] Engineering checklist reviewed
- [ ] Verdict with build signal produced
- [ ] Plan updated if confirmed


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
