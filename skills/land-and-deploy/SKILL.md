---
name: land-and-deploy
version: 1.0.0
description: |
  Merge a PR and verify production deployment. Handles pre-merge checks,
  merge via GitHub CLI, waits for the hosting platform deployment to complete, then
  runs a production health check. Use after a PR is approved and ready to land.
  Triggers: "land this", "merge and deploy", "land and deploy", "merge to main"
triggers:
  - land this
  - merge and deploy
  - land and deploy
  - merge to main
  - merge the pr
  - deploy to production
  - merge and ship
allowed-tools:
  - Bash
  - Read
  - Write
  - AskUserQuestion
  - mcp__Claude_in_Chrome__navigate
  - mcp__Claude_in_Chrome__read_page
  - mcp__Claude_in_Chrome__read_console_messages
  - mcp__Claude_in_Chrome__list_connected_browsers
  - mcp__Claude_in_Chrome__select_browser
---

> **Placeholders:** `YOUR_PROVIDER` stands for a product name that was
> removed. Fill it in before running any command below. A search or a check
> left unfilled will run, find nothing, and look like a pass.

# /land-and-deploy — Merge PR + Verify Production

The final step: merge the PR, wait for deploy, verify production works.

## When to Run

- PR is approved and ready to land
- After a hotfix needs to go to production immediately
- When "ship it" means "merge AND verify production"

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d")
BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "unknown")

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🛬 LAND AND DEPLOY — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Branch: $BRANCH"

# Check for open PRs
gh pr list --head "$BRANCH" 2>/dev/null | head -5
```

---

## Phase 1 — Pre-Merge Checks

Before landing anything:

```bash
# All checks passing?
gh pr checks 2>/dev/null | head -20

# TypeScript clean on this branch?
npx tsc --noEmit 2>&1 | tail -5

# Build passes?
npm run build 2>&1 | tail -5
```

If any check is failing: STOP. Fix or ask the owner to confirm before proceeding.

---

## Phase 2 — Review What's Landing

```bash
# Show the diff that's landing
gh pr diff 2>/dev/null | head -100

# Show PR details
gh pr view 2>/dev/null
```

Ask the owner: "Confirm you want to land these changes to production?"

---

## Phase 3 — Merge

```bash
gh pr merge --squash --delete-branch 2>/dev/null
```

Use squash merge by default (clean history).
If the owner prefers merge commit: `gh pr merge --merge --delete-branch`

---

## Phase 4 — Wait for Deployment

After merge, the hosting platform deployment starts automatically (if connected):

```bash
# Check deployment status via YOUR_PROVIDER CLI (if available)
YOUR_PROVIDER ls 2>/dev/null | head -10
```

Or check via the hosting platform MCP if available. Otherwise, instruct the owner:
"Deployment triggered — check your host's dashboard for status. Usually takes 1-3 minutes."

Wait 60 seconds, then proceed to production verification.

---

## Phase 5 — Production Verification

Using Claude in Chrome MCP:

```
list_connected_browsers → connect
navigate → [production URL from CLAUDE.md or ask the owner]
read_page → screenshot + DOM
read_console_messages → check for errors
```

Verify:
- [ ] Page loads (no 500, no white screen)
- [ ] No console errors
- [ ] The landed changes are visible/working
- [ ] Auth still works (if relevant)

---

## Phase 6 — Post-Land Summary

```
✅ LANDED AND DEPLOYED
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
PR:          [PR title + URL]
Merged:      [timestamp]
Branch:      Deleted
Production:  [URL]
Status:      [✅ Live and working / 🔴 Issues found]

[If issues found: list them]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Quality Gates

- [ ] All CI checks passing before merge
- [ ] Diff reviewed and confirmed by the owner
- [ ] Merge completed
- [ ] Production deployment verified
- [ ] No critical errors in production

---

## Edge Cases

**CI checks failing:** Do not land. Fix the failures or ask the owner to override with explicit confirmation.

**Merge conflict after approval:** Sync the branch with main (`git merge main`), resolve conflicts, push again.

**Production deploy fails:** Check your host's dashboard for build logs. If build breaks, hotfix immediately.

**the hosting platform framework preset not set:** Remember: on your team the hosting platform team, framework preset must be explicitly set (never null). Check Settings → Build & Development → Framework Preset before declaring deploy successful.

---

## Advanced: Finishing a Development Branch

> Clean branch-finish discipline before merge/deploy.
> *Adapted from [obra/superpowers](https://github.com/obra/superpowers) (MIT, © 2025 Jesse Vincent).*

### Finishing a Development Branch

#### Overview

**Core principle:** Verify tests → Detect environment → Present options → Execute choice → Clean up.

**Announce at start:** "I'm using the finishing-a-development-branch skill to complete this work."

#### Never-committed files are not yours to delete

A file that was never committed (anything `git status --porcelain` lists)
exists nowhere else: not on any branch, not in history, not recoverable. Do
not delete it yourself by any route: no `rm`, no `git clean`, no
`git stash`, no `git checkout` or `git restore`, no
`git worktree remove --force`. "Clean up", "remove the worktree" and
"delete the branch" do not cover these files. Only the person's answer
about these specific files does.

If you ask and get no answer (skipped question, non-interactive run, no
reply), the answer is **keep them**: leave the files and their worktree,
finish the rest, and end with the file list and the question.

your team note: several sessions often share one checkout, so uncommitted
files in it may be another session's live work. Stage and commit only by
explicit path, never `git add -A`, and never treat someone else's
uncommitted files as yours to clean.

#### Step 1: Verify Tests

Run the project's full test suite (`npm test` / `cargo test` / `pytest` / `go test ./...`).

**If tests fail**, report the failures and stop — the menu comes after a green suite:

```
Tests failing (<N> failures). Must fix before completing:

[Show failures]
```

**If tests pass:** continue to Step 2.

#### Step 2: Detect Environment

```bash
GIT_DIR=$(cd "$(git rev-parse --git-dir)" 2>/dev/null && pwd -P)
GIT_COMMON=$(cd "$(git rev-parse --git-common-dir)" 2>/dev/null && pwd -P)
##### Capture now, while still inside the workspace — Step 5 changes directory
##### before cleanup (Step 6) needs this value
WORKTREE_PATH=$(git rev-parse --show-toplevel)
```

This determines which menu to show and how cleanup works:

| State | Menu | Cleanup |
|-------|------|---------|
| `GIT_DIR == GIT_COMMON` (normal repo) | Standard 3 options | No worktree to clean up |
| `GIT_DIR != GIT_COMMON`, named branch | Standard 3 options | Provenance-based (see Step 6) |
| `GIT_DIR != GIT_COMMON`, detached HEAD | Reduced 2 options (no merge) | Externally managed — leave in place |

If `GIT_DIR != GIT_COMMON`, list the files that exist only in this worktree
now, before any integration:

```bash
git status --porcelain -uall
```

If it prints anything, the worktree cannot be cleaned up until the person
decides about those files (Step 6). Tests and the chosen integration can
still go ahead. Also check for plan scratch workspaces that ignore
themselves, so `git status` hides them and `git worktree remove` would
delete them silently:

```bash
find .superpowers/sdd .superpowers/brainstorm -mindepth 1 -maxdepth 1 -type d 2>/dev/null || true
```

Each directory printed (an unfinished or sibling plan's ledger) also stops
cleanup until the person decides.

If the plan executor's report listed rulings, deferred minors or parked
findings, copy them into the PR description under "Deferred items" (or, on
your team's push-to-main flow, into the final report and the commit body):
that is where they get read after the session ends.

#### Step 3: Determine Base Branch

The base branch is whatever this work forked from — usually named in the
plan, the conversation, or the branch's upstream. If it is not already
known, ask: "This branch split from <your best guess> - is that correct?"
Confirm before merging: merging into the wrong base is expensive to undo.

#### Step 4: Present Options

**Normal repo and named-branch worktree — present exactly these 3 options:**

```
Implementation complete. What would you like to do?

1. Merge back to <base-branch> locally
2. Push and create a Pull Request
3. Keep the branch as-is (I'll handle it later)

Which option?
```

**Detached HEAD — present exactly these 2 options:**

```
Implementation complete. You're on a detached HEAD (externally managed workspace).

1. Push as new branch and create a Pull Request
2. Keep as-is (I'll handle it later)

Which option?
```

Present the menu exactly as written — concise, with every option coming
from the list above. Discarding the work happens only in response to your
human partner explicitly asking for it (see "If your human partner asks to
discard the work" below). Wait for their answer; the integration decision
is theirs.

#### Step 5: Execute Choice

##### Option 1: Merge Locally

```bash
##### Get main repo root for CWD safety
MAIN_ROOT=$(git -C "$(git rev-parse --git-common-dir)/.." rev-parse --show-toplevel)
cd "$MAIN_ROOT"

##### Merge first — verify success before removing anything
git checkout <base-branch>
git pull
git merge <feature-branch>

##### Verify tests on merged result
<test command>
```

If tests fail on the merged result: stop, leave the worktree and branch in
place, and investigate — nothing has been pushed, so the merge is local
and recoverable.

Once the merged result is green: clean up the worktree (Step 6), then
delete the branch:

```bash
git branch -d <feature-branch>
```

##### Option 2: Push and Create PR

```bash
git push -u origin <feature-branch>
##### From a detached HEAD, name the new branch on the remote:
##### git push origin HEAD:refs/heads/<new-branch>
```

Then create the pull/merge request against <base-branch> with the forge's
tooling — its CLI if one is available, or the creation URL most forges
print when you push — following the repo's PR template and conventions if
present, and report the URL to your human partner.

Keep the worktree — your human partner iterates on PR feedback there.

##### Option 3: Keep As-Is

Report: "Keeping branch <name>. Worktree preserved at <path>."

##### If your human partner asks to discard the work

This path exists only as a response to an explicit request to throw the
work away. Confirm first:

```
This will permanently delete:
- Branch <name>
- All commits: <commit-list>
- Worktree at <path>

Type 'discard' to confirm.
```

Wait for that exact confirmation. When it arrives:

```bash
MAIN_ROOT=$(git -C "$(git rev-parse --git-common-dir)/.." rev-parse --show-toplevel)
cd "$MAIN_ROOT"
```

Then clean up the worktree (Step 6) and force-delete the branch:

```bash
git branch -D <feature-branch>
```

#### Step 6: Cleanup Workspace

**Runs for Option 1 and confirmed discards.** Options 2 and 3 always
preserve the worktree. Both callers have already changed directory to the
main repo root — worktree removal must run from outside the worktree —
and use the `GIT_DIR`/`GIT_COMMON`/`WORKTREE_PATH` values captured in
Step 2, from before that directory change.

**If `GIT_DIR == GIT_COMMON`:** Normal repo, no worktree to clean up. Done.

**If `WORKTREE_PATH` is under `.worktrees/` or `worktrees/`:** Superpowers
created this worktree — we own cleanup:

```bash
git worktree remove "$WORKTREE_PATH"
git worktree prune  # Self-healing: clean up any stale registrations
```

**If removal is refused** (`contains modified or untracked files`): the
worktree holds files that exist nowhere else — uncommitted plans, notes,
or scratch work. Never `--force` on your own initiative. Show your human
partner what is at stake and ask:

```bash
git -C "$WORKTREE_PATH" status --porcelain -uall
```

```
Worktree removal refused — these files were never committed:

<file list>

1. Commit them to <branch> before cleanup
2. Move them into <main repo root>
3. Delete them (unrecoverable)

Which?
```

Carry out the choice, then remove the worktree.

**Otherwise:** The host environment owns this workspace — leave it in
place. If your platform provides a workspace-exit tool, use it.

#### Quick Reference

| Option | Merge | Push | Keep Worktree | Cleanup Branch |
|--------|-------|------|---------------|----------------|
| 1. Merge locally | yes | - | - | yes |
| 2. Create PR | - | yes | yes | - |
| 3. Keep as-is | - | - | yes | - |
| Discard (explicit request only) | - | - | - | yes (force) |

#### Common Rationalizations

| Excuse | Reality |
|--------|---------|
| "Tests passed earlier this session" | Run the suite on the tree you are about to integrate. A green run only proves the tree it ran on. |
| "They obviously want it merged" | Integration is your human partner's decision. Present the menu and wait. |
| "They seem done with this feature — I'll offer to discard it" | The menu is complete as written. Discard happens only when your human partner asks for it in so many words. |
| "'Yeah, get rid of it' counts as confirmation" | Only the typed word `discard` authorizes deletion. |
| "The PR is up, so the worktree is clutter now" | PR feedback gets fixed in that worktree. It stays until the work lands. |
| "This other worktree looks stale — I'll clean it too" | Clean up only worktrees under `.worktrees/` or `worktrees/`. Everything else belongs to the host. |
| "Removal refused — `--force` is just finishing the cleanup" | The refusal means files exist only in that worktree. `--force` destroys them permanently. Show your human partner and ask. |
| "The merged-result failure is probably flaky" | A failing merged result stops everything. Branch and worktree stay put while you investigate. |
| "The base branch is obviously main" | Confirm the fork point or ask. Merging into the wrong base is expensive to undo. |
| "Nobody answered about the uncommitted files, so I'll tidy them" | No answer means keep. Leave them and end with the list and the question. |
| "The push was rejected — force-push will fix it" | A rejected push means the remote moved. Investigate; force-push only on your human partner's explicit request. |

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
