---
name: context-restore
version: 1.0.0
description: |
  Restore session context from the most recent checkpoint. Reads the latest
  .claude/checkpoints/ file and rebuilds working context: what was being worked
  on, current state, blockers, and next steps. Use at the start of a new session
  to resume without re-explaining.
  Triggers: "restore context", "load checkpoint", "resume from checkpoint", "what were we doing"
triggers:
  - restore context
  - load checkpoint
  - resume from checkpoint
  - what were we doing
  - resume session
  - load last session
  - pick up where we left off
allowed-tools:
  - Bash
  - Read
  - Glob
  - AskUserQuestion
---

# /context-restore — Restore Session Checkpoint

Resume work from where you left off without re-explaining the context.

## When to Run

- Start of a new session continuing previous work
- When context has been lost mid-session
- "What were we working on?"

---

## Preamble

```bash
PROJECT=$(basename "$(pwd)")
BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "unknown")

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📂 CONTEXT RESTORE"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Project: $PROJECT | Branch: $BRANCH"

# Find available checkpoints
echo ""
echo "Available checkpoints:"
ls -lt .claude/checkpoints/ 2>/dev/null | head -10 || echo "No checkpoints found"
```

---

## Phase 1 — Find the Right Checkpoint

```bash
# Get most recent checkpoint
LATEST=$(ls -t .claude/checkpoints/*.md 2>/dev/null | head -1)
echo "Most recent: $LATEST"
```

If multiple checkpoints exist, ask the owner: "Which checkpoint to restore? (showing most recent 5)"

If no checkpoints exist:
- Check git log for context: `git log --oneline -10`
- Check recently modified files: `git diff --name-only HEAD~5..HEAD 2>/dev/null`
- Tell the owner: "No checkpoints found. Here's what git shows was recently worked on."

---

## Phase 2 — Read and Present the Checkpoint

Read the most recent (or selected) checkpoint file.

**Read in layers, stop when you have enough:** read the `## Summary` block at the top first (newer checkpoints have
one). Open the rest of the checkpoint only if the summary does not tell you what to do next. For older history,
grep the checkpoints and memory folders for the topic and open only the matching file; never bulk-read every
checkpoint or every memory file.

Present the context clearly:

```
CONTEXT RESTORED
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
From: [checkpoint filename]
Branch: [branch]
Saved: [date/time]

WHAT WAS HAPPENING:
[Summary from checkpoint]

WHAT WAS JUST DONE:
[Last completed items]

CURRENT STATE:
[In progress work]

BLOCKERS:
[Any blockers]

NEXT STEPS:
1. [First thing to do]
2. [Second thing]
3. [Third thing]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Ready to resume. Say "continue" to start on the next step.
```

---

## Phase 3 — Verify Current State

Cross-check the checkpoint against current git state:

```bash
# Has the branch changed since checkpoint?
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
echo "Branch now: $CURRENT_BRANCH"

# What's changed since the checkpoint was saved?
CHECKPOINT_DATE=$(echo "$LATEST" | grep -oE "[0-9]{4}-[0-9]{2}-[0-9]{2}" | head -1)
git log --oneline --since="$CHECKPOINT_DATE" 2>/dev/null | head -10
```

If something significant changed since the checkpoint (new commits, branch switched): flag it.

---

## Edge Cases

**Checkpoint is from a different branch:** Note this. Ask if the owner wants to switch to the checkpoint's branch.

**Checkpoint references files that have moved:** Note which files have changed. Don't fail — just flag.

**Very old checkpoint (>7 days):** Warn the owner. Much may have changed. Recommend running `/context-save` again after reviewing the current state.

*(Adapted in part from thedotmack/claude-mem, Apache 2.0.)*
