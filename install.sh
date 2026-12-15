#!/usr/bin/env bash
# Links this repo into ~/.claude so Claude Code picks it up.
# Safe to re-run: never overwrites a real file; backs it up instead.
set -euo pipefail
REPO="$(cd "$(dirname "$0")" && pwd)"
CLAUDE="$HOME/.claude"
mkdir -p "$CLAUDE/skills" "$CLAUDE/agents"

link() { # link <source> <target>
  local src="$1" dst="$2"
  if [ -L "$dst" ]; then rm "$dst"
  elif [ -e "$dst" ]; then mv "$dst" "$dst.backup.$(date +%s)"; echo "backed up $dst"; fi
  ln -s "$src" "$dst"; echo "linked $dst -> $src"
}

link "$REPO/CLAUDE.md" "$CLAUDE/CLAUDE.md"
for d in "$REPO"/skills/*/; do link "${d%/}" "$CLAUDE/skills/$(basename "$d")"; done
for f in "$REPO"/agents/*.md; do [ -e "$f" ] && link "$f" "$CLAUDE/agents/$(basename "$f")"; done
echo "done"
