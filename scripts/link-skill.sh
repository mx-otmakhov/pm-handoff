#!/bin/bash
# pm-handoff: links this skill to installed AI tools on this Mac via symlinks pointing to this folder (<projects folder>/_me/skills/pm-handoff).
# Usage: bash "<projects folder>/_me/skills/pm-handoff/scripts/link-skill.sh" [--copy]
# Safe to re-run anytime: installed a new tool — run it again.
# --copy — place a copy instead of a symlink (if a tool doesn't follow symlinks); re-running updates copies.
set -u
SKILL="$(cd "$(dirname "$0")/.." && pwd -P)"   # real path, even if invoked through a symlink
[ -f "$SKILL/SKILL.md" ] || { echo "SKILL.md not found nearby — run this script from inside the skill folder"; exit 1; }
COPY=0; [ "${1:-}" = "--copy" ] && COPY=1

# link <tool name> <skills dir> <install markers…>
link() {
  name="$1"; dir="$2"; shift 2
  found=0; for m in "$@"; do [ -d "$m" ] && found=1; done
  [ "$found" = 1 ] || { echo "$name — not installed, skipped"; return; }
  dst="$dir/pm-handoff"
  # script is running from the target directory itself — leave untouched
  if [ ! -L "$dst" ] && [ -d "$dst" ] && [ "$(cd "$dst" && pwd -P)" = "$(cd "$SKILL" && pwd -P)" ]; then
    echo "$name — skill already lives here"; return
  fi
  mkdir -p "$dir"
  if [ -L "$dst" ]; then
    if [ "$COPY" = 0 ] && [ "$(readlink "$dst")" = "$SKILL" ]; then echo "$name — already linked"; return; fi
    rm "$dst"
  elif [ -e "$dst" ]; then
    if grep -q '^name: pm-handoff' "$dst/SKILL.md" 2>/dev/null; then
      if [ "$COPY" = 1 ]; then rsync -a --delete --exclude='.git' --exclude='README*' --exclude='LICENSE' "$SKILL/" "$dst/" && echo "$name — copy updated" || echo "$name — failed to update copy"; return; fi
      rm -rf "$dst"
    else
      echo "$name — another skill with this name exists at $dst, leaving untouched"; return
    fi
  fi
  if [ "$COPY" = 1 ]; then mkdir -p "$dst" && rsync -a --exclude='.git' --exclude='README*' --exclude='LICENSE' "$SKILL/" "$dst/" && echo "$name — linked (copy)"
  else ln -s "$SKILL" "$dst" && echo "$name — linked"; fi
}

link "Claude Code"           "$HOME/.claude/skills"         "$HOME/.claude"
link "Cursor, Codex"         "$HOME/.agents/skills"         "$HOME/.cursor" "$HOME/.codex"
# Antigravity: 2.0 uses ~/.gemini/config/skills, older versions use ~/.gemini/antigravity/skills
AG="$HOME/.gemini/config/skills"
[ ! -d "$HOME/.gemini/config" ] && [ -d "$HOME/.gemini/antigravity" ] && AG="$HOME/.gemini/antigravity/skills"
link "Antigravity"           "$AG"                          "$HOME/.gemini"
echo "Claude Desktop loads the skill from your account — nothing to do here."
