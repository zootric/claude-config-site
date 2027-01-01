---
name: code-review
version: 2.0.0
description: |
  Comprehensive code review for any codebase before deployment. Audits for
  TypeScript correctness, React/Next.js patterns, performance, security,
  accessibility, and your team code standards. Outputs a prioritised findings
  report with fix-it instructions.
  Triggers: "code review", "review code", "review this", "check the code",
  "audit code", "review before deploy", "pre-deploy review"
triggers:
  - code review
  - review code
  - review this
  - check the code
  - audit code
  - review before deploy
  - pre-deploy review
  - check quality
allowed-tools:
  - Read
  - Write
  - Bash
  - Glob
  - Grep
---

> **Placeholders:** `YOUR_PROVIDER` stands for a product name that was
> removed. Fill it in before running any command below. A search or a check
> left unfilled will run, find nothing, and look like a pass.

# /code-review — Pre-Deploy Code Audit

Run before any deployment. Catches issues before they reach production.
Output: prioritised findings report with fix instructions.

## Preamble

```bash
PROJECT_DIR=$(pwd)
TODAY=$(date +"%Y-%m-%d")

echo "📁 Reviewing: $PROJECT_DIR"
echo "📅 Date: $TODAY"

# Get a file count overview
echo ""
echo "File overview:"
find . -name "*.ts" -o -name "*.tsx" | grep -v node_modules | wc -l | xargs echo "  TypeScript/TSX files:"
find . -name "*.js" -o -name "*.jsx" | grep -v node_modules | wc -l | xargs echo "  JavaScript files:"
find . -name "*.css" | grep -v node_modules | wc -l | xargs echo "  CSS files:"
```

---

## Phase 1 — Automated Checks

Run all tools first — collect results before human review:

### 1a — Build

```bash
npm ci
npm run build 2>&1 | tail -50
echo "Build exit code: $?"
```

### 1b — TypeScript

```bash
npx tsc --noEmit 2>&1
echo "TypeScript exit code: $?"
```

### 1c — Lint

```bash
npx eslint . --ext .ts,.tsx,.js,.jsx 2>&1 | tail -50
echo "ESLint exit code: $?"
```

### 1d — Find hardcoded secrets (SECURITY)

```bash
# Check for common secret patterns
grep -r "sk_live_\|pk_live_\|AIzaSy\|ghp_\|xoxb-\|AKIA" \
  --include="*.ts" --include="*.tsx" --include="*.js" \
  --exclude-dir=node_modules .

# Check for hardcoded URLs that should be env vars
grep -r "YOUR_PROVIDER.co\|YOUR_PROVIDER.com\|openai.com" \
  --include="*.ts" --include="*.tsx" \
  --exclude-dir=node_modules . | grep -v "\.env\|process\.env"
```

### 1e — Find 'any' type usage

```bash
grep -r ": any\|as any\|<any>" \
  --include="*.ts" --include="*.tsx" \
  --exclude-dir=node_modules . | wc -l | xargs echo "any type usages:"
```

### 1f — Find console.logs in production code

```bash
grep -rn "console\.log\|console\.error\|console\.warn" \
  --include="*.ts" --include="*.tsx" \
  --exclude-dir=node_modules . | grep -v "// "
```

### 1g — Find raw img tags (should be next/image)

```bash
grep -rn "<img " \
  --include="*.tsx" --include="*.jsx" \
  --exclude-dir=node_modules .
```

---

## Phase 2 — TypeScript Audit

Review checklist:

### TS-1: No `any` type
```
BAD:  const data: any = response.json()
GOOD: const data: UserResponse = await response.json()
```
Every `any` must be replaced with a specific type or `unknown` + type guard.

### TS-2: Props fully typed
```tsx
// BAD
function Card({ title, onClick }) { ... }

// GOOD
interface CardProps {
  title: string
  onClick: () => void
  className?: string
}
function Card({ title, onClick, className }: CardProps) { ... }
```

### TS-3: Return types on functions
```tsx
// BAD
async function getUser(id: string) { ... }

// GOOD
async function getUser(id: string): Promise<User | null> { ... }
```

### TS-4: Discriminated unions for state
```tsx
// BAD
const [status, setStatus] = useState('idle')

// GOOD
type Status = 'idle' | 'loading' | 'success' | 'error'
const [status, setStatus] = useState<Status>('idle')
```

### TS-5: Non-null assertion awareness
Every `!` (non-null assertion) must have a comment explaining WHY it's safe.

---

## Phase 3 — React / Next.js Patterns

### R-1: No direct DOM manipulation
```tsx
// BAD
document.getElementById('modal').style.display = 'none'

// GOOD
const [isOpen, setIsOpen] = useState(false)
```

### R-2: useEffect dependencies correct
```tsx
// BAD (missing dep)
useEffect(() => {
  fetchData(userId)
}, [])  // ← userId missing

// GOOD
useEffect(() => {
  fetchData(userId)
}, [userId])
```

### R-3: Cleanup in useEffect

```tsx
// GOOD — cleanup prevents memory leaks
useEffect(() => {
  const subscription = subscribe(handler)
  return () => subscription.unsubscribe()
}, [handler])
```

Flag every useEffect that:
- Has an async operation without abort controller
- Sets state without a mounted check
- Subscribes to an event without unsubscribing

### R-4: next/image for all images
```tsx
// BAD
<img src="/hero.jpg" alt="Hero" />

// GOOD
import Image from 'next/image'
<Image src="/hero.jpg" alt="Hero" width={1200} height={600} />
```

### R-5: Dynamic imports for heavy libraries
```tsx
// BAD (loaded on every page)
import Chart from 'chart.js'

// GOOD
const Chart = dynamic(() => import('chart.js'), { ssr: false })
```

### R-6: Error boundaries on async components

```tsx
// Wrap data-fetching components in Suspense + ErrorBoundary
<ErrorBoundary fallback={<ErrorState />}>
  <Suspense fallback={<Skeleton />}>
    <DataComponent />
  </Suspense>
</ErrorBoundary>
```

### R-7: Server vs client components (Next.js App Router)

```tsx
// Server components (default, no 'use client'):
// ✅ data fetching, DB queries, file system access
// ❌ useState, useEffect, event handlers, browser APIs

// Client components ('use client'):
// ✅ interactivity, hooks, browser events
// ❌ direct DB access, server-side secrets
```

Check that no server components use browser APIs and no client
components directly access server-only resources.

---

## Phase 4 — Performance

### P-1: No unnecessary re-renders

Look for:
- Large objects / arrays created inline in JSX props (cause re-renders every time)
- useCallback / useMemo missing on expensive computations
- State updates in render (infinite loop risk)

```tsx
// BAD — new object every render
<Component style={{ color: 'red' }} />

// GOOD — stable reference
const style = useMemo(() => ({ color: 'red' }), [])
<Component style={style} />
```

### P-2: Lists virtualized (50+ items)

```tsx
// BAD for 100+ items
{items.map(item => <Item key={item.id} {...item} />)}

// GOOD
import { FixedSizeList } from 'react-window'
<FixedSizeList height={500} itemCount={items.length} itemSize={50}>
  {({ index, style }) => <Item style={style} {...items[index]} />}
</FixedSizeList>
```

### P-3: Font loading

```tsx
// GOOD — in layout.tsx
import { Outfit } from 'next/font/google'
const outfit = Outfit({ subsets: ['latin'], display: 'swap' })
```

### P-4: Image sizes specified

```tsx
// Missing sizes = browser downloads unnecessarily large image
<Image
  src="/hero.jpg"
  alt="Hero"
  width={1200}
  height={600}
  sizes="(max-width: 768px) 100vw, 1200px"  // ← required
  priority  // ← add for above-the-fold images
/>
```

---

## Phase 5 — Security

### S-1: No API keys in client-side code

```bash
# Check for any NEXT_PUBLIC_ vars that contain secret data
grep -r "NEXT_PUBLIC_" --include="*.ts" --include="*.tsx" . | grep -v node_modules
```

Flag any `NEXT_PUBLIC_PROVIDER_SERVICE_KEY`, `NEXT_PUBLIC_PROVIDER_SECRET`, etc.

### S-2: Environment variables validated

```tsx
// BAD — silent failure if var missing
const apiUrl = process.env.NEXT_PUBLIC_API_URL

// GOOD — fail loudly at startup
const apiUrl = process.env.NEXT_PUBLIC_API_URL
if (!apiUrl) throw new Error('NEXT_PUBLIC_API_URL is not set')
```

### S-3: Input validation on API routes

```tsx
// Every API route must validate input before processing
export async function POST(req: Request) {
  const body = await req.json()

  // Validate — use zod or manual checks
  if (!body.email || typeof body.email !== 'string') {
    return Response.json({ error: 'Invalid email' }, { status: 400 })
  }
  // proceed...
}
```

### S-4: No sensitive data in console.log

```bash
grep -rn "console.log.*password\|console.log.*token\|console.log.*secret" \
  --include="*.ts" --include="*.tsx" --exclude-dir=node_modules .
```

### S-5: the database platform row-level security

If using the database platform, verify:
- RLS is enabled on all tables with user data
- Service role key is only used server-side
- Anon key is used for client-side reads only

---

## Phase 6 — Accessibility

### A-1: Interactive elements are keyboard-accessible

```tsx
// BAD — div with click handler (not keyboard accessible)
<div onClick={handleSubmit}>Submit</div>

// GOOD
<button onClick={handleSubmit}>Submit</button>
```

### A-2: Images have meaningful alt text

```tsx
// BAD
<Image src="/hero.jpg" alt="" />
<Image src="/team.jpg" alt="image" />

// GOOD
<Image src="/hero.jpg" alt="Team working in modern office" />
// OR for decorative images:
<Image src="/bg-pattern.svg" alt="" role="presentation" />
```

### A-3: Form inputs have labels

```tsx
// BAD
<input type="email" placeholder="Email" />

// GOOD
<label htmlFor="email">Email address</label>
<input type="email" id="email" name="email" />
```

### A-4: Color contrast

Check using Chrome DevTools Accessibility panel or:
```bash
# Install and run accessibility linting
npx axe-core-cli http://localhost:3000
```

---

## Phase 7 — Code Quality

### Q-1: Component size
Flag any component > 200 lines — split it.

### Q-2: Function single responsibility
Flag any function doing more than one thing.

### Q-3: No commented-out code blocks
```tsx
// BAD
// const oldMethod = () => {...}
// const legacyData = await fetchLegacy()

// Action: delete it — git has history
```

### Q-4: Meaningful names
Flag: `data`, `item`, `obj`, `temp`, `val` — they communicate nothing.

### Q-5: Magic numbers
```tsx
// BAD
if (score > 75) return 'good'

// GOOD
const MINIMUM_PASSING_SCORE = 75
if (score > MINIMUM_PASSING_SCORE) return 'good'
```

---

## Phase 7B: Production Readiness

Read the project CLAUDE.md `## Production readiness` block. If it's missing and the
project has a backend, treat Tier A as applicable and flag the missing block.
For the code under review, check every applicable item in `/production-readiness`: 
Tier A plus the recorded triggers the diff touches. Report each miss under Findings
with its item number, e.g. `[27] N+1 query in app/orders/page.tsx:42`.

---

## Phase 8 — Report

Output a findings report in this format:

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
CODE REVIEW — [PROJECT_NAME]
Reviewed: [TODAY]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

AUTOMATED CHECKS
  Build:       [✅ Pass | ❌ Fail — N errors]
  TypeScript:  [✅ Pass | ❌ N errors]
  ESLint:      [✅ Pass | ⚠️ N warnings]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🔴 CRITICAL — Fix before deploy
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[FINDING]: [file:line] — [what's wrong] → [how to fix]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🟡 IMPORTANT — Fix soon
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[FINDING]: [file:line] — [what's wrong] → [how to fix]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🔵 SUGGESTED — Improve when possible
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[FINDING]: [file:line] — [what's wrong] → [how to fix]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SUMMARY
  🔴 Critical:   [N]
  🟡 Important:  [N]
  🔵 Suggested:  [N]
  Status: [✅ Ready to deploy | ⚠️ Fix criticals first]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Quality Gates

- [ ] All 7 phases run (not just automated checks)
- [ ] Every critical finding has a specific file:line reference
- [ ] Every finding has a "how to fix" instruction
- [ ] Security section S-1 through S-5 all checked
- [ ] Build and TypeScript checks both run and results recorded
- [ ] Findings saved to `[project]/code-reviews/review-[DATE].md`

---

## Edge Cases

**Non-Next.js project (plain React, Vue, etc.):**
Skip Next.js specific checks (R-5, R-6, R-7). Apply general React rules.

**Legacy JavaScript (no TypeScript):**
Flag every file as a migration candidate.
Don't block deploy on type issues — but document them as important.

**Existing codebase inherited from another team:**
Run review before estimating work.
Add "Inherited code debt" section to report.

**Test coverage:**
If tests exist: verify they pass.
If no tests: flag as important (not critical) for post-launch.

---

## Risky changes: three angles, then prove each finding

For changes that touch money, auth, client data or migrations, send three reviewer subagents at the same time, one each
for correctness, security and performance. Give each the diff and its one angle, not the others' findings. Then check
every finding against the code: keep it if the failure can be shown (input, line, wrong result), drop it if not. Never
drop a finding only because one reviewer saw it; different angles see different things. Small changes keep one reviewer.

## Advanced: Requesting & Receiving Review

> How to package a change for review and how to act on review you receive. Reviewer prompt: `code-reviewer.md`.
> *Adapted from [obra/superpowers](https://github.com/obra/superpowers) (MIT, © 2025 Jesse Vincent).*

### Requesting Code Review

Dispatch a code reviewer subagent to catch issues before they cascade. The reviewer gets precisely crafted context for evaluation — never your session's history.

**Core principle:** Review early, review often.

#### When to Request Review

**Mandatory:**
- After each task in subagent-driven development
- After completing major feature
- Before merge to main

**Optional but valuable:**
- When stuck (fresh perspective)
- Before refactoring (baseline check)
- After fixing complex bug

**Executing a plan?** /parallel-agents reviews each task with its own task reviewer, and both it and /plan-do end with one whole-branch review using [code-reviewer.md](code-reviewer.md). Follow their review steps; do not add a review of your own after each task. Pass the plan's Review Focus list (if it has one) to the whole-branch reviewer word for word.

#### How to Request

**1. Get git SHAs:**
```bash
BASE_SHA=$(git rev-parse HEAD~1)  # or origin/main, or: git merge-base origin/main HEAD
HEAD_SHA=$(git rev-parse HEAD)
```

`HEAD~1` only covers the last commit. For a task or branch that spans several commits, use the commit you recorded before the work started, or `git merge-base`, or the review silently drops every earlier commit.

**2. Dispatch code reviewer subagent:**

Dispatch a `general-purpose` subagent, filling the template at [code-reviewer.md](code-reviewer.md)

**Placeholders:**
- `{DESCRIPTION}` - Brief summary of what you built
- `{PLAN_OR_REQUIREMENTS}` - What it should do
- `{BASE_SHA}` - Starting commit
- `{HEAD_SHA}` - Ending commit

(The template writes these in square brackets, `[DESCRIPTION]` and so on. Same fields.)

**3. Act on feedback:**
- Fix Critical issues immediately
- Fix Important issues before proceeding
- Note Minor issues for later
- Push back if reviewer is wrong (with reasoning)
- Re-grade by effect before acting: a finding the reviewer called Minor only because the spec was silent may hurt a real user. Grade what the person gets if it ships.
- Rule on every "Declined to judge" line yourself and record the ruling; nothing set aside is dropped silently

#### Example

```
[Just completed Task 2: Add verification function]

You: Let me request code review before proceeding.

BASE_SHA=$(git log --oneline | grep "Task 1" | head -1 | awk '{print $1}')
HEAD_SHA=$(git rev-parse HEAD)

[Dispatch code reviewer subagent]
  DESCRIPTION: Added verifyIndex() and repairIndex() with 4 issue types
  PLAN_OR_REQUIREMENTS: Task 2 from docs/superpowers/plans/deployment-plan.md
  BASE_SHA: a7981ec
  HEAD_SHA: 3df7661

[Subagent returns]:
  Strengths: Clean architecture, real tests
  Issues:
    Important: Missing progress indicators
    Minor: Magic number (100) for reporting interval
  Assessment: Ready to proceed

You: [Fix progress indicators]
[Continue to Task 3]
```

#### Common Rationalizations

| Excuse | Reality |
|--------|---------|
| "I'll just review the diff myself instead of dispatching a reviewer" | You're the coordinator — reviewing the diff inline burns the context window you need to keep driving the work. Dispatch a reviewer subagent: the diff and the evaluation live in its context, and only the findings come back to you. |
| "The reviewer needs my whole session history to understand the change" | Hand it precisely crafted context, never your session's history. That keeps the reviewer on the work product, not your thought process. |

#### Red Flags

**Never:**
- Skip review because "it's simple"
- Ignore Critical issues
- Proceed with unfixed Important issues
- Argue with valid technical feedback

**If reviewer wrong:**
- Push back with technical reasoning
- Show code/tests that prove it works
- Request clarification

See template at: [code-reviewer.md](code-reviewer.md)

---

### Code Review Reception

#### Overview

Code review requires technical evaluation, not emotional performance.

**Core principle:** Verify before implementing. Ask before assuming. Technical correctness over social comfort.

#### The Response Pattern

```
WHEN receiving code review feedback:

1. READ: Complete feedback without reacting
2. UNDERSTAND: Restate requirement in own words (or ask)
3. VERIFY: Check against codebase reality
4. EVALUATE: Technically sound for THIS codebase?
5. RESPOND: Technical acknowledgment or reasoned pushback
6. IMPLEMENT: One item at a time, test each
```

#### Forbidden Responses

**NEVER:**
- "You're absolutely right!" (explicit instruction-file violation)
- "Great point!" / "Excellent feedback!" (performative)
- "Let me implement that now" (before verification)

**INSTEAD:**
- Restate the technical requirement
- Ask clarifying questions
- Push back with technical reasoning if wrong
- Just start working (actions > words)

#### Handling Unclear Feedback

```
IF any item is unclear:
  STOP - do not implement anything yet
  ASK for clarification on unclear items

WHY: Items may be related. Partial understanding = wrong implementation.
```

**Example:**
```
your human partner: "Fix 1-6"
You understand 1,2,3,6. Unclear on 4,5.

❌ WRONG: Implement 1,2,3,6 now, ask about 4,5 later
✅ RIGHT: "I understand items 1,2,3,6. Need clarification on 4 and 5 before proceeding."
```

#### Source-Specific Handling

##### From your human partner
- **Trusted** - implement after understanding
- **Still ask** if scope unclear
- **No performative agreement**
- **Skip to action** or technical acknowledgment

##### From External Reviewers
```
BEFORE implementing:
  1. Check: Technically correct for THIS codebase?
  2. Check: Breaks existing functionality?
  3. Check: Reason for current implementation?
  4. Check: Works on all platforms/versions?
  5. Check: Does reviewer understand full context?

IF suggestion seems wrong:
  Push back with technical reasoning

IF can't easily verify:
  Say so: "I can't verify this without [X]. Should I [investigate/ask/proceed]?"

IF conflicts with your human partner's prior decisions:
  Stop and discuss with your human partner first
```

**your human partner's rule:** "External feedback - be skeptical, but check carefully"

#### YAGNI Check for "Professional" Features

```
IF reviewer suggests "implementing properly":
  grep codebase for actual usage

  IF unused: "This endpoint isn't called. Remove it (YAGNI)?"
  IF used: Then implement properly
```

**your human partner's rule:** "You and reviewer both report to me. If we don't need this feature, don't add it."

#### Implementation Order

```
FOR multi-item feedback:
  1. Clarify anything unclear FIRST
  2. Then implement in this order:
     - Blocking issues (breaks, security)
     - Simple fixes (typos, imports)
     - Complex fixes (refactoring, logic)
  3. Test each fix individually
  4. Verify no regressions
```

#### When To Push Back

Push back when:
- Suggestion breaks existing functionality
- Reviewer lacks full context
- Violates YAGNI (unused feature)
- Technically incorrect for this stack
- Legacy/compatibility reasons exist
- Conflicts with your human partner's architectural decisions

**How to push back:**
- Use technical reasoning, not defensiveness
- Ask specific questions
- Reference working tests/code
- Involve your human partner if architectural

**If you're uncomfortable pushing back out loud:** Name that tension, then tell your partner about the issue you've seen. They'll appreciate your honesty.

#### Acknowledging Correct Feedback

When feedback IS correct:
```
✅ "Fixed. [Brief description of what changed]"
✅ "Good catch - [specific issue]. Fixed in [location]."
✅ [Just fix it and show in the code]

❌ "You're absolutely right!"
❌ "Great point!"
❌ "Thanks for catching that!"
❌ "Thanks for [anything]"
❌ ANY gratitude expression
```

**Why no thanks:** Actions speak. Just fix it. The code itself shows you heard the feedback.

**If you catch yourself about to write "Thanks":** DELETE IT. State the fix instead.

#### Gracefully Correcting Your Pushback

If you pushed back and were wrong:
```
✅ "You were right - I checked [X] and it does [Y]. Implementing now."
✅ "Verified this and you're correct. My initial understanding was wrong because [reason]. Fixing."

❌ Long apology
❌ Defending why you pushed back
❌ Over-explaining
```

State the correction factually and move on.

#### Common Mistakes

| Mistake | Fix |
|---------|-----|
| Performative agreement | State requirement or just act |
| Blind implementation | Verify against codebase first |
| Batch without testing | One at a time, test each |
| Assuming reviewer is right | Check if breaks things |
| Avoiding pushback | Technical correctness > comfort |
| Partial implementation | Clarify all items first |
| Can't verify, proceed anyway | State limitation, ask for direction |

#### Real Examples

**Performative Agreement (Bad):**
```
Reviewer: "Remove legacy code"
❌ "You're absolutely right! Let me remove that..."
```

**Technical Verification (Good):**
```
Reviewer: "Remove legacy code"
✅ "Checking... build target is 10.15+, this API needs 13+. Need legacy for backward compat. Current impl has wrong bundle ID - fix it or drop pre-13 support?"
```

**YAGNI (Good):**
```
Reviewer: "Implement proper metrics tracking with database, date filters, CSV export"
✅ "Grepped codebase - nothing calls this endpoint. Remove it (YAGNI)? Or is there usage I'm missing?"
```

**Unclear Item (Good):**
```
your human partner: "Fix items 1-6"
You understand 1,2,3,6. Unclear on 4,5.
✅ "Understand 1,2,3,6. Need clarification on 4 and 5 before implementing."
```

#### GitHub Thread Replies

When replying to inline review comments on GitHub, reply in the comment thread (`gh api repos/{owner}/{repo}/pulls/{pr}/comments/{id}/replies`), not as a top-level PR comment.

*(Adapted in part from obra/superpowers, MIT.)*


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
