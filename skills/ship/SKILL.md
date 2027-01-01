---
name: ship
version: 1.0.0
description: |
  Ship workflow: sync base branch, run checks, commit, push, create PR.
  Handles the full git workflow from "code is done" to "PR is open".
  Proactively use when the user says code is ready, wants to push, or wants to create a PR.
  Triggers: "ship it", "create a pr", "push to main", "deploy this", "get it deployed"
triggers:
  - ship it
  - create a pr
  - push to main
  - deploy this
  - get it deployed
  - ready to ship
  - push my changes
  - commit and push
allowed-tools:
  - Bash
  - Read
  - Write
  - Edit
  - Grep
  - Glob
  - Agent
  - AskUserQuestion
---

> **Placeholders:** `YOUR_PROVIDER` stands for a product name that was
> removed. Fill it in before running any command below. A search or a check
> left unfilled will run, find nothing, and look like a pass.

# /ship — Git Ship Workflow

From "code is done" to "PR is open" in one command.

## When to Run

- Code is complete and ready for review
- Need to push changes and create a PR
- Proactively: when user says "it's done", "ready to merge", "push it up"

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "unknown")
BASE_BRANCH=$(git symbolic-ref refs/remotes/origin/HEAD 2>/dev/null | sed 's|refs/remotes/origin/||' || echo "main")

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🚀 SHIP — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Branch: $BRANCH → $BASE_BRANCH"
echo ""
git status --short 2>/dev/null | head -20
echo ""
git log origin/$BASE_BRANCH..HEAD --oneline 2>/dev/null | head -10
```

---

## Phase 1 — Pre-flight Checks

Before touching git, verify the code is shippable:

```bash
# TypeScript clean?
npx tsc --noEmit 2>&1 | tail -5

# Build passes?
npm run build 2>&1 | tail -10

# Linting?
npm run lint 2>&1 | tail -5
```

If any check fails: STOP. Fix the issue. Do not ship broken code.

**For launches (first deploy or major release) — also check:**
- [ ] Connection pooling configured — using the database platform pooler string, not direct DB string
- [ ] Caching in place for any endpoint fetched repeatedly
- [ ] Load tested at 100 concurrent users (K6 or Artillery) — find bottlenecks before users do

---

## Phase 2 — Review the Diff

```bash
git diff --stat origin/$BASE_BRANCH..HEAD 2>/dev/null
echo ""
git diff origin/$BASE_BRANCH..HEAD -- '*.ts' '*.tsx' '*.js' 2>/dev/null | head -200
```

Ask the owner to confirm the diff looks correct before proceeding.

---

## Phase 3 — Sync with Base

```bash
git fetch origin 2>/dev/null
git merge origin/$BASE_BRANCH --no-edit 2>/dev/null || echo "Merge conflict — needs manual resolution"
```

If merge conflict: STOP. Show the conflicts. Ask the owner to resolve before continuing.

---

## Phase 4 — Commit

Stage all changes and commit:

```bash
git add -A
```

Ask the owner for the commit message, or suggest one based on the diff:
- Format: `[type]: [description]` (e.g., `feat: add user dashboard`, `fix: form validation on mobile`)
- Keep it under 72 characters
- Use present tense

```bash
git commit -m "[commit message]
Co-Authored-By: Claude Sonnet 4.6 <you@example.com>"
```

---

## Phase 5 — Push

```bash
git push origin $BRANCH 2>/dev/null || git push --set-upstream origin $BRANCH 2>/dev/null
```

---

## Phase 6 — Create PR

```bash
gh pr create \
  --title "[PR title]" \
  --body "[PR description]" \
  --base $BASE_BRANCH \
  2>/dev/null
```

PR body template:
```markdown
## What this PR does

[Brief description of the change]

## Changes

- [Change 1]
- [Change 2]

## Testing

- [ ] TypeScript clean
- [ ] Build passes
- [ ] Tested manually

🤖 Generated with [Claude Code](https://claude.com/claude-code)
```

---

## Phase 7 — Post-ship Summary

```
🚀 SHIPPED
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Branch:  [branch]
Commits: [N]
PR:      [PR URL]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

Suggest next step: `/land-and-deploy` to merge and deploy to production.

---

## Quality Gates

- [ ] TypeScript clean
- [ ] Build passes
- [ ] Diff reviewed and confirmed
- [ ] Base branch synced
- [ ] Commit message follows convention
- [ ] PR created with description

---

## Edge Cases

**On main/master branch:** Ask the owner if they really want to push directly to main. If yes, skip PR creation.

**No changes to ship:** `git status` shows clean. Nothing to commit. Tell the-owner.

**Merge conflict:** Show the conflicting files. Ask the owner to resolve. Resume after resolution.

**First push (no remote tracking):** Use `--set-upstream` on push.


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
