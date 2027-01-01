---
name: guard
version: 1.0.0
description: |
  Combined safe-mode + freeze. Activates both dangerous command checking
  (blocks rm -rf, force push, db drops) AND directory restriction in one command.
  The highest protection level for sensitive work.
  Triggers: "guard", "maximum protection", "safe mode and freeze", "lock everything down"
triggers:
  - guard mode
  - maximum protection
  - safe mode and freeze
  - lock everything down
  - enable guard
allowed-tools:
  - Bash
  - Read
  - Write
  - AskUserQuestion
---

# /guard — Maximum Protection Mode

Activates both safe-mode (dangerous command blocking) and freeze (directory restriction).

## When to Run

- Working on production database migrations
- Doing a sensitive security fix
- "Don't let me accidentally break anything"
- Working alongside the owner in real-time on a live system

---

## Step 1 — Ask for Scope

Ask the owner:
1. **Which directory to freeze?** (or "all directories" for no freeze, just safe-mode)
2. **Confirmation:** "Guard mode will block dangerous bash commands AND restrict edits to [DIR]. Proceed?"

---

## Step 2 — Activate Safe Mode

Set the safe-mode flag:

```bash
STATE_DIR="${CLAUDE_PLUGIN_DATA:-$HOME/.claude}"
mkdir -p "$STATE_DIR"
echo "active" > "$STATE_DIR/safe-mode.txt"
echo "Safe mode: ACTIVE"
```

From this point, Claude will refuse to run any bash command matching dangerous patterns:
- `rm -rf` on critical paths
- `git push --force` / `git push -f`
- `DROP TABLE` / `DROP DATABASE` / `TRUNCATE`
- `> /dev/null` on important files (destructive redirect)
- Any command piped into `| xargs rm`

---

## Step 3 — Activate Freeze (if directory specified)

```bash
echo "[DIRECTORY]" > "$STATE_DIR/freeze-dir.txt"
echo "Freeze boundary: [DIRECTORY]"
```

---

## Step 4 — Confirm Guard Active

```
🛡️  GUARD ACTIVE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Safe mode:  ACTIVE — dangerous commands blocked
Freeze:     [DIRECTORY / not set]

Blocked operations:
  ✗ rm -rf on non-temp paths
  ✗ git push --force
  ✗ DROP TABLE / DROP DATABASE
  ✗ Destructive pipe chains

To deactivate: /safe-mode off + /unfreeze
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Edge Cases

**Command needed that guard blocks:** Show the block reason. Ask the owner to explicitly confirm they want to run it anyway. If confirmed, run once and log the override.

**Guard is slowing things down:** Run `/safe-mode off` and `/unfreeze` to deactivate both.
