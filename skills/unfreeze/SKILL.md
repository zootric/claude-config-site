---
name: unfreeze
version: 1.0.0
description: |
  Clear the freeze boundary set by /freeze. Restores edit access to all
  directories. Use when you want to widen edit scope after a focused session.
  Triggers: "unfreeze", "unlock edits", "remove freeze", "allow all edits"
triggers:
  - unfreeze edits
  - unlock all directories
  - remove edit restrictions
  - unfreeze
  - clear freeze
  - allow all edits
allowed-tools:
  - Bash
  - Read
---

# /unfreeze — Clear Freeze Boundary

Remove the edit restriction set by `/freeze`.

---

## Clear the Boundary

```bash
STATE_DIR="${CLAUDE_PLUGIN_DATA:-$HOME/.claude}"
if [ -f "$STATE_DIR/freeze-dir.txt" ]; then
  PREV=$(cat "$STATE_DIR/freeze-dir.txt")
  rm -f "$STATE_DIR/freeze-dir.txt"
  echo "Freeze boundary cleared (was: $PREV)"
  echo "Edits are now allowed in all directories."
else
  echo "No freeze boundary was set."
fi
```

Confirm to the owner:
```
🔓 UNFROZEN
Freeze boundary removed.
All directories are now editable.
Run /freeze to set a new boundary.
```

---

## Edge Cases

**No freeze was set:** Just confirm "No freeze was active." — don't error.

**To re-freeze a different directory:** Run `/freeze` again with the new path.
