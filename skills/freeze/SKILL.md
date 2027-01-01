---
name: freeze
version: 1.0.0
description: |
  Set an edit boundary — restrict all file edits to a specific directory.
  A PreToolUse hook will block any Edit or Write outside the frozen directory.
  Use when you want Claude to only modify files in a specific folder.
  Triggers: "freeze to", "lock edits to", "only edit", "restrict edits"
triggers:
  - freeze to
  - lock edits to
  - only edit this folder
  - restrict edits
  - freeze edits
  - lock this directory
allowed-tools:
  - Bash
  - Read
  - Write
---

# /freeze — Set Edit Boundary

Restrict all edits to a specific directory. Prevents accidental changes outside the intended scope.

## When to Run

- Before a focused refactor ("only touch the auth module")
- When working on a feature branch ("don't touch anything outside /app/dashboard")
- When pairing with the owner on a sensitive area ("lock to this component")

---

## Step 1 — Identify the Directory

If not specified by the owner, ask: "Which directory should edits be restricted to?"

Common answers:
- `app/[route]/` — specific route
- `components/[name]/` — specific component
- `lib/` — utilities only
- `app/api/` — API routes only

---

## Step 2 — Set the Freeze Boundary

```bash
STATE_DIR="${CLAUDE_PLUGIN_DATA:-$HOME/.claude}"
mkdir -p "$STATE_DIR"
echo "[DIRECTORY]" > "$STATE_DIR/freeze-dir.txt"
echo "Freeze boundary set to: [DIRECTORY]"
cat "$STATE_DIR/freeze-dir.txt"
```

Replace `[DIRECTORY]` with the resolved absolute or relative path.

---

## Step 3 — Confirm to the owner

```
🔒 FREEZE ACTIVE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Restricted to: [DIRECTORY]
Blocked:       Edit + Write outside this path
Allowed:       Read anywhere, Edit/Write inside [DIRECTORY]

To remove: /unfreeze
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

From this point:
- Any attempt to Edit or Write a file OUTSIDE `[DIRECTORY]` will be blocked
- Claude will explain the freeze is active and ask the owner to confirm or /unfreeze

---

## Edge Cases

**the owner asks to edit outside the frozen path:** Stop. Show the freeze message. Ask: "This file is outside the freeze boundary ([DIRECTORY]). Should I unfreeze to allow this edit?"

**Session ends:** The freeze state persists in `~/.claude/freeze-dir.txt` and will be active in the next session too, until /unfreeze is run.

**Wrong path set:** Run /freeze again with the correct path — it overwrites the previous boundary.
