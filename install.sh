#!/usr/bin/env bash
# Install these skills for Claude Code.
# Copies every skill into ~/.claude/skills/ and every agent into ~/.claude/agents/.
# A skill you already have under the same name is overwritten, so take a copy first
# if you have edited one.
set -euo pipefail
src="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$HOME/.claude/skills" "$HOME/.claude/agents"
n=0
if [ -d "$src/skills" ]; then
  for d in "$src"/skills/*/; do
    [ -f "$d/SKILL.md" ] || continue
    # Strip the trailing slash. "cp -R src/ dest/" copies the CONTENTS of src, so
    # with it every skill's SKILL.md lands at the top of ~/.claude/skills/ and
    # overwrites the last one: 46 skills in, one file out. Caught by running it.
    cp -R "${d%/}" "$HOME/.claude/skills/"
    n=$((n+1))
  done
fi
a=0
if [ -d "$src/agents" ]; then
  for f in "$src"/agents/*.md; do
    [ -f "$f" ] || continue
    cp "$f" "$HOME/.claude/agents/"
    a=$((a+1))
  done
fi
echo "Installed $n skills and $a agents."
echo "Restart Claude Code, then type / to see them."
