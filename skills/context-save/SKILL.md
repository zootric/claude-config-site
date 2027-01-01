---
name: context-save
version: 1.0.0
description: |
  Save the current session context as a checkpoint. Captures active branch,
  recent changes, current task status, blockers, and next steps. Saves to
  .claude/checkpoints/ so work can be resumed in a new session without
  re-explaining everything.
  Triggers: "save context", "save checkpoint", "save session", "checkpoint"
triggers:
  - save context
  - save checkpoint
  - save session
  - checkpoint
  - context save
  - save my place
  - save where we are
allowed-tools:
  - Bash
  - Read
  - Write
  - Glob
---

# /context-save — Save Session Checkpoint

Capture the current state so the next session can resume without re-explaining.

## When to Run

- End of a work session
- Before a context switch
- When the session is getting long and you want a clean restart
- "Save where we are"

---

## Preamble

```bash
TODAY=$(date +"%Y-%m-%d-%H%M")
PROJECT=$(basename "$(pwd)")
BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "unknown")

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "💾 CONTEXT SAVE — $TODAY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Project: $PROJECT | Branch: $BRANCH"
```

---

## Phase 1 — Gather State

```bash
# Recent commits
git log --oneline -10 2>/dev/null

# Current changes (unstaged/staged)
git status --short 2>/dev/null
git diff --stat 2>/dev/null | tail -5

# Open files (recently modified)
git diff --name-only HEAD 2>/dev/null | head -10
git diff --cached --name-only 2>/dev/null | head -10
```

---

## Phase 2 — Build the Checkpoint

Write a checkpoint file with the current state of work:

```markdown
# Checkpoint — [PROJECT] — [DATETIME]

## State
Branch:    [BRANCH]
Date/Time: [DATETIME]
Status:    [In Progress / Blocked / Review Ready / Complete]

## What Was Happening
[Summary of the current task/feature being worked on — 2-3 sentences]

## What Was Just Done
[Last 3-5 things completed this session]
- [Item]
- [Item]
- [Item]

## What's In Progress
[Current state of incomplete work]
- [File: what state it's in]
- [File: what's been changed]

## Blockers
[Any blockers or things that need the owner's input]
- [Blocker] → [What's needed to unblock]

## Next Steps (when resuming)
1. [First thing to do when resuming]
2. [Second thing]
3. [Third thing]

## Files Changed This Session
[List of files modified]

## Important Context
[Any important decisions made, reasons for choices, or things that would be lost without this checkpoint]

## Resume Command
Start the next session with: "Resume from checkpoint — [date]"
```

---

## Phase 3 — Save

```bash
mkdir -p .claude/checkpoints
```

Save to: `.claude/checkpoints/[DATETIME]-[branch].md`

### Writing rules for the checkpoint

- **Start with a five-field summary** at the top, so /context-restore can read the top alone and stop if that is
  enough (layered reading):
  ```markdown
  ## Summary
  Request:      [what the owner asked for, in one line]
  Investigated: [what was looked at and what it showed]
  Learned:      [facts discovered that were not known before]
  Completed:    [what is actually done and verified]
  Next steps:   [the first action on resume]
  ```
  Request and Next steps alone do not count as progress: at least one of Investigated, Learned or Completed must
  carry real content. Never invent progress to fill a field; write "none" instead.
- **Facts, not activity.** "The webhook handler now dedupes on event id" beats "worked on the webhook".
- **Skip noise:** empty checks, routine installs and things recorded already this session do not go in.
- **Privacy:** never write secrets, keys, tokens, passwords or anything inside `<private>...</private>` into a
  checkpoint. Name the env var instead of its value.

## Phase 3b: Promote durable facts to memory

A checkpoint is for resuming one piece of work. Anything that will still be true next month goes to memory too:
- Would it help in another project? Global layer `~/.claude/memory/`. Only this project? The per-project memory
  folder (CLAUDE.md Rule 6).
- Search first (`grep -ril "keyword" ~/.claude/memory ~/.claude/projects/*/memory`) and update an existing memory
  rather than adding a near duplicate.
- Add or update ONE index line under about 150 characters; detail goes in the topic file (/sync-memory Phase 4b).

Confirm:
```
✅ CHECKPOINT SAVED
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Saved: .claude/checkpoints/[DATETIME]-[branch].md
Branch: [BRANCH]

To resume: Start session with /context-restore
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

*(Adapted in part from thedotmack/claude-mem, Apache 2.0.)*
