---
name: spec
version: 1.0.0
description: |
  Turn vague intent into a precise, executable specification. Five phases:
  clarify, research, structure, write, review. Produces a spec document that
  can be handed directly to a developer, a GitHub issue, or a client deliverable.
  Use when asked to "spec this out", "write a spec", "write a ticket", "turn
  this into a task", "document the requirements", or "write a feature brief".
  Triggers: "spec this out", "write a spec", "write a ticket", "turn this into
  a task", "document requirements", "feature spec", "technical spec"
triggers:
  - spec this out
  - write a spec
  - write a ticket
  - turn this into a task
  - document requirements
  - feature spec
  - technical spec
  - write up a ticket
  - write a feature brief
  - turn this into a backlog item
  - github issue
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - Grep
  - Glob
  - AskUserQuestion
---

> **Placeholders:** `YOUR_PROVIDER` stands for a product name that was
> removed. Fill it in before running any command below. A search or a check
> left unfilled will run, find nothing, and look like a pass.

# /spec — Specification Writer

Turn vague intent into a precise, executable spec.
A good spec eliminates ambiguity before a line of code is written.

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
PROJECT_DIR=$(pwd)
CLAUDE_MD="$PROJECT_DIR/CLAUDE.md"
BRAND_JSON="$PROJECT_DIR/.claude/brand.json"
SPECS_DIR="$PROJECT_DIR/.claude/specs"

echo "📅 Date: $TODAY"
echo "📁 Project: $PROJECT_DIR"
echo "📋 Stack: $(grep -A3 'Tech Stack' "$CLAUDE_MD" 2>/dev/null | tail -3 || echo "see CLAUDE.md")"

mkdir -p "$SPECS_DIR"
```

---

## Phase 1 — Clarify Intent

Start with what you know. Ask ONLY what's genuinely unclear:

Questions to ask (select those that apply):
1. **What is this feature/task in one sentence?**
2. **Who is the user doing this?** (role, context, device)
3. **What triggers this flow?** (user action, system event, schedule)
4. **What should be true AFTER it completes?** (the success state)
5. **What are the hard constraints?** (must work with X, must not affect Y)
6. **What does NOT need to be in this version?** (explicit out of scope)

Document:
```
INTENT STATEMENT:
"As a [USER], I want to [GOAL] so that [BENEFIT]."

TRIGGER: [What starts this]
SUCCESS STATE: [What's true when done]
OUT OF SCOPE: [Explicit exclusions]
```

---

## Phase 2 — Research Context

Read the relevant codebase and docs:

```bash
# Find related existing code
grep -rn "[feature keyword]" . \
  --include="*.ts" --include="*.tsx" \
  --exclude-dir=node_modules | head -30

# Check existing types/interfaces
grep -rn "interface\|type " . \
  --include="*.ts" --include="*.tsx" \
  --exclude-dir=node_modules | grep -i "[feature keyword]"

# Check existing routes
find . -name "*.ts" -path "*/app/api/*" 2>/dev/null | head -20
find . -name "page.tsx" 2>/dev/null | head -20

# Check database schema
cat YOUR_PROVIDER/migrations/*.sql 2>/dev/null | tail -50
```

Document what already exists:
- Related existing components / pages
- Existing data types and interfaces
- Existing API endpoints that may be reused
- Dependencies and third-party integrations needed

---

## Phase 3 — Structure the Spec

Choose the right spec format based on what this is:

| Type | Format to use |
|---|---|
| New feature / user flow | User story + acceptance criteria + tech notes |
| API endpoint | Request/response spec + error cases |
| Database change | Schema change + migration notes |
| UI component | Component spec + props + states |
| Bug fix | Problem statement + root cause + fix approach |
| Integration | Service interface + data flow + error handling |

---

## Phase 4 — Write the Spec

Use this template (adapt to spec type):

```markdown
# SPEC: [FEATURE/TASK NAME]

**ID:**       SPEC-[YYYYMMDD]-[N]
**Project:**  [PROJECT_NAME]
**Created:**  [TODAY]
**Author:**   the owner (your team)
**Status:**   Draft
**Priority:** [High / Medium / Low]

---

## Summary

[One paragraph. What this is, why it's needed, and what success looks like.
Written for someone coming to this cold — no assumed context.]

---

## User Story

As a **[role/user type]**,
I want to **[do something specific]**,
so that **[I achieve a measurable goal]**.

---

## Acceptance Criteria

Each criterion must be:
- Testable (pass/fail, not subjective)
- Complete (covers the full behaviour)
- Specific (no vague terms like "should work well")

### Must Have (launch blockers)

- [ ] **AC-1:** [When X happens, then Y is true]
- [ ] **AC-2:** [When X, then Y]
- [ ] **AC-3:** [Error case: when X fails, then user sees Y]

### Should Have (high value, not launch blocking)

- [ ] **AC-4:** [Behaviour]
- [ ] **AC-5:** [Behaviour]

### Won't Have (explicit out of scope for this spec)

- [Feature A] — not in scope (deferred to v2)
- [Feature B] — separate spec needed

---

## Functional Requirements

### Happy Path (step-by-step)

1. [User does X]
2. [System responds with Y]
3. [User sees Z]
4. [Outcome: state S is reached]

### Error Handling

| Scenario | Expected Behaviour | User Sees |
|---|---|---|
| [Error case 1] | [System behaviour] | [UI message] |
| [Error case 2] | [System behaviour] | [UI message] |
| [Network failure] | [System behaviour] | [UI message] |

### Edge Cases

- [Edge case 1]: [How system handles it]
- [Edge case 2]: [How system handles it]

---

## Technical Spec

### Architecture

[Where does this live in the codebase?]
```
app/
  [relevant-route]/
    page.tsx       ← [what it does]
    actions.ts     ← [what it does]

components/
  [NewComponent]/
    index.tsx      ← [what it does]

lib/
  [utility].ts     ← [what it does]
```

### Data Model

[New tables, fields, or type changes:]

```typescript
// New type
interface [TypeName] {
  id: string
  [field]: [type]    // [description]
  [field]: [type]    // [description]
  created_at: string
}

// Updated existing type (add fields to UserProfile)
interface UserProfile {
  // existing...
  [new_field]: [type] | null  // [description]
}
```

[If database schema changes:]
```sql
-- Migration
ALTER TABLE [table] ADD COLUMN [column] [type] DEFAULT [default];
CREATE INDEX IF NOT EXISTS [index_name] ON [table] ([column]);
```

### API / Route Changes

[New or changed API endpoints:]

```
POST /api/[endpoint]
  Request:  { [field]: [type], [field]: [type] }
  Success:  200 { [field]: [type] }
  Errors:   400 (validation), 401 (auth), 409 (conflict)

GET /api/[endpoint]/[id]
  Params:   id: string
  Success:  200 { [fields] }
  Errors:   404 (not found), 401 (auth)
```

### State Management

[Component state and data flow:]
- What state does this component hold?
- Where is it fetched from?
- When is it refreshed?

### Performance Considerations

- [Any expensive operations? Pagination needed?]
- [Caching strategy?]
- [Lazy loading required?]

---

## UI / UX Spec

### Screens / Views

[For each new or changed screen:]

**[Screen Name]:**
- Layout: [description or reference]
- Key elements: [list]
- Mobile behaviour: [describe or "same as desktop"]

### Loading States

- Initial load: [skeleton / spinner / etc.]
- Submit action: [button disabled + spinner]
- Empty state: [what user sees with no data]

### Error States

- [Error type]: [What UI shows]

---

## Dependencies & Prerequisites

**Before this can be built:**
- [ ] [Dependency 1 — e.g., auth system must be in place]
- [ ] [Dependency 2 — e.g., YOUR_PROVIDER webhook setup]

**External services used:**
- [Service]: [What it's used for]

---

## Testing Plan

**How to verify this is working:**

1. [Step] → [Expected result]
2. [Step] → [Expected result]
3. [Error test] → [Expected error state]

**Browser/device testing:**
- [ ] Chrome desktop
- [ ] Safari iOS (375px)
- [ ] Any other device-specific concern

---

## Definition of Done

This spec is COMPLETE when:

- [ ] All Must Have acceptance criteria pass
- [ ] All error states tested and working
- [ ] Mobile tested at 375px
- [ ] TypeScript clean (`tsc --noEmit`)
- [ ] Build passes (`npm run build`)
- [ ] Code reviewed
- [ ] Deployed to staging and verified

---

## Open Questions

[Anything unresolved that needs a decision before or during build:]

| Question | Owner | Status |
|---|---|---|
| [Question] | [Who decides] | Open / Answered |
```

---

## Phase 5 — Review Checklist

Before marking spec as ready:

- [ ] Intent statement covers who, what, and why
- [ ] Every acceptance criterion is testable (pass/fail)
- [ ] "Won't have" section is explicit (prevents scope creep)
- [ ] Happy path is step-by-step (no gaps)
- [ ] Error cases documented (not just the success case)
- [ ] Technical spec is specific enough to build from
- [ ] Database/API changes fully documented
- [ ] Definition of Done is checkable
- [ ] No open questions blocking start of build

---

## Save the Spec

```bash
SPEC_ID="SPEC-$(date +%Y%m%d)-$(ls "$SPECS_DIR" 2>/dev/null | wc -l | awk '{print $1+1}')"
SPEC_FILE="$SPECS_DIR/$SPEC_ID-[feature-slug].md"
echo "✅ Spec saved: $SPEC_FILE"
```

Confirm to the owner:
```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✅ SPEC COMPLETE: [SPEC_ID]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Title:       [FEATURE NAME]
Status:      Draft
Must-have:   [N] acceptance criteria
Won't have:  [N] explicit exclusions
Est. effort: [Small / Medium / Large]

Saved:  $SPEC_FILE

⏭️  Next: Hand to web-agent to build, or push to GitHub as issue
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Quality Gates

- [ ] Every acceptance criterion is binary (testable pass/fail)
- [ ] "Won't have" section exists and is explicit
- [ ] Technical spec has enough detail to build without questions
- [ ] Error and edge cases documented
- [ ] Definition of Done includes build + TypeScript checks
- [ ] Spec saved to `.claude/specs/`

---

## Edge Cases

**Vague requirement ("make it better"):**
Ask for the specific problem it solves.
"Better" is not a spec. "Reduce form completion time from 3 minutes to under 1 minute" is a spec.

**Multiple features in one request:**
Write separate specs for each.
Reference the related specs from each one.

**Feature contradicts existing code:**
Document the contradiction in Open Questions.
Don't spec around a constraint you haven't confirmed is real.

**Urgent / no time for full spec:**
Write a Micro-Spec (just: Intent, Acceptance Criteria, Won't Have).
Better a 30-line spec than none.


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
