#!/bin/sh
# Link AGENTS.md as the global instructions file for Claude Code and Codex.
# An existing file at a target is moved to <target>.bak.<timestamp> first.
set -eu

src="$(cd "$(dirname "$0")" && pwd)/AGENTS.md"
[ -f "$src" ] || { echo "error: $src not found" >&2; exit 1; }

link() {
  target="$1"
  if [ -L "$target" ] && [ "$(readlink "$target")" = "$src" ]; then
    echo "ok       $target"
    return
  fi
  mkdir -p "$(dirname "$target")"
  if [ -e "$target" ] || [ -L "$target" ]; then
    backup="$target.bak.$(date +%Y%m%d%H%M%S)"
    mv "$target" "$backup"
    echo "backup   $target -> $backup"
  fi
  ln -s "$src" "$target"
  echo "linked   $target -> $src"
}

link "$HOME/.claude/CLAUDE.md"
link "$HOME/.codex/AGENTS.md"
