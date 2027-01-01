---
name: safe-mode
version: 1.0.0
description: |
  Toggle dangerous command checking on/off. When active, Claude checks every
  bash command against a pattern list of destructive operations and requires
  explicit confirmation before running them. Prevents accidental data loss.
  Triggers: "safe mode", "enable safety", "dangerous command check", "careful mode"
triggers:
  - safe mode
  - enable safety
  - dangerous command check
  - careful mode
  - check dangerous commands
  - prevent accidents
allowed-tools:
  - Bash
  - Read
  - Write
  - AskUserQuestion
---

# /safe-mode — Dangerous Command Protection

Require explicit confirmation before running potentially destructive commands.

## When to Run

- Before working on production systems
- When doing database migrations
- "Be careful with what you run"
- Automatically suggest when commands touching production or databases appear

---

## Toggle

Ask if not specified: "Enable or disable safe mode?"

**To enable:**
```bash
STATE_DIR="${CLAUDE_PLUGIN_DATA:-$HOME/.claude}"
mkdir -p "$STATE_DIR"
echo "active" > "$STATE_DIR/safe-mode.txt"
echo "Safe mode: ACTIVE"
```

**To disable:**
```bash
STATE_DIR="${CLAUDE_PLUGIN_DATA:-$HOME/.claude}"
rm -f "$STATE_DIR/safe-mode.txt"
echo "Safe mode: DISABLED"
```

---

## Dangerous Patterns (block when active)

When safe mode is active, before running any bash command, check for:

| Pattern | Risk | Action |
|---|---|---|
| `rm -rf` on non-temp path | Permanent deletion | Block + confirm |
| `git push --force` / `-f` | Overwrite remote history | Block + confirm |
| `DROP TABLE` / `DROP DATABASE` | Permanent data loss | Block + confirm |
| `TRUNCATE` | Permanent data loss | Block + confirm |
| `> [important-file]` destructive redirect | Overwrites file | Block + confirm |
| Pipe to `xargs rm` | Mass deletion | Block + confirm |
| `git reset --hard` | Loses uncommitted work | Warn + confirm |

**When a dangerous pattern is detected:**
```
⚠️  SAFE MODE BLOCK
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Command: [command]
Risk:    [what could go wrong]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
This command requires explicit confirmation.
Type "confirm" or "yes" to proceed, or explain why this is safe.
```

---

## Status Check

```bash
STATE_DIR="${CLAUDE_PLUGIN_DATA:-$HOME/.claude}"
if [ -f "$STATE_DIR/safe-mode.txt" ]; then
  echo "Safe mode: ACTIVE"
else
  echo "Safe mode: DISABLED"
fi
```

---

## Edge Cases

**the owner confirms a blocked command:** Run it once. Log the override. Safe mode remains active for subsequent commands.

**False positive (safe command blocked):** Explain why it matched. Let the owner confirm. Update the pattern list if it's genuinely a false positive.
