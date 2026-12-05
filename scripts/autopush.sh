#!/bin/bash
# pm-handoff autopush — pulls updates from GitHub and pushes unpushed commits for _me and every project whose AGENTS.md has "Push: autopush".
# Other git repositories in the projects folder (e.g. team code repos) are never touched.
# Lives in <projects folder>/_me/bin/, log at _me/logs/autopush.log. Run by launchd every 10 minutes (com.pm-handoff.autopush).
# Manual run: bash autopush.sh --now — syncs immediately and prints one status line per project.
export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:$PATH"
# no one can type a password in the background: fail immediately on expired credentials instead of hanging
export GIT_TERMINAL_PROMPT=0
export GIT_SSH_COMMAND="ssh -o BatchMode=yes"
HERE="$(cd "$(dirname "$0")" && pwd)"
PROJECTS="$(dirname "$(dirname "$HERE")")"
LOG="$(dirname "$HERE")/logs/autopush.log"
mkdir -p "$(dirname "$LOG")"
NOW=0; [ "$1" = "--now" ] && NOW=1
say() { [ "$NOW" = 1 ] && echo "$1"; return 0; }
# avoid repeating identical FAIL/FETCH_FAIL/WAIT lines every 10 minutes
log_once() {
  local proj="$1" msg="$2" last
  last=$(grep -F " $proj " "$LOG" 2>/dev/null | tail -1 | cut -d' ' -f3-)
  [ "$last" = "$msg" ] && return 0
  echo "$(date '+%F %T') $msg" >> "$LOG"
}

# one run at a time (launchd + manual --now); lock older than 15 minutes is stale, clear it
LOCK="$(dirname "$LOG")/autopush.lock"   # same path for both launchd and Terminal
if ! mkdir "$LOCK" 2>/dev/null; then
  if [ -n "$(find "$LOCK" -maxdepth 0 -mmin +15 2>/dev/null)" ] && rmdir "$LOCK" 2>/dev/null && mkdir "$LOCK" 2>/dev/null; then :
  else say "autopush is already running — try again in a minute"; exit 0; fi
fi
trap 'rmdir "$LOCK" 2>/dev/null' EXIT
date '+%F %T' > "$(dirname "$LOG")/.last_run"   # heartbeat marker used by installer to verify launchd

for d in "$PROJECTS"/*/; do
  [ -d "$d.git" ] || continue
  name=$(basename "$d")
  # opt-in only: _me plus projects that say "Push: autopush" in AGENTS.md
  if [ "$name" != "_me" ] && ! grep -qE '^Push:[[:space:]]*autopush' "$d/AGENTS.md" 2>/dev/null; then
    say "$name: no 'Push: autopush' in AGENTS.md — skipped"; continue
  fi
  cd "$d" || continue
  git remote get-url origin >/dev/null 2>&1 || { say "$name: no GitHub remote — skipped"; continue; }
  branch=$(git symbolic-ref --short HEAD 2>/dev/null) || { say "$name: detached HEAD — skipped"; continue; }
  git rev-parse --verify -q HEAD >/dev/null || { say "$name: no commits — skipped"; continue; }

  if git rev-parse --abbrev-ref '@{u}' >/dev/null 2>&1; then
    # pull new commits from GitHub (made on another device or by a cloud agent)
    if fout=$(git fetch -q origin 2>&1); then
      behind=$(git rev-list --count 'HEAD..@{u}')
      if [ "$behind" -gt 0 ]; then
        # do not touch uncommitted edits in tracked files; untracked files are safe
        if [ -n "$(git status --porcelain --untracked-files=no)" ]; then
          ahead=$(git rev-list --count '@{u}..HEAD')
          [ "$ahead" -gt 0 ] && log_once "$name" "WAIT $name $branch +$ahead: new on GitHub (+$behind), but local unsaved edits exist — will push after save"
          say "$name: new on GitHub (+$behind), but local unsaved edits exist — will pull later"
          continue
        elif ! git merge-base --is-ancestor HEAD '@{u}'; then
          log_once "$name" "FAIL $name $branch: diverged from GitHub (edits in two places) — needs review, see recovery.md"
          say "$name FAIL: diverged from GitHub — needs review"
          continue
        elif out=$(git merge -q --ff-only '@{u}' 2>&1); then
          echo "$(date '+%F %T') PULL $name $branch +$behind" >> "$LOG"
          say "$name: pulled from GitHub +$behind"
        else
          log_once "$name" "FAIL $name $branch: failed to pull from GitHub: $(echo "$out" | tr '\n' ' ')"
          say "$name FAIL: pull failed — $(echo "$out" | head -1)"
          continue
        fi
      fi
    else
      say "$name: failed to check GitHub — $(echo "$fout" | head -1)"
      # skip noisy logs when offline; log auth/permission errors
      echo "$fout" | grep -qiE 'could not resolve|timed out|network is unreachable|failed to connect|connection refused' \
        || log_once "$name" "FETCH_FAIL $name $branch: $(echo "$fout" | tr '\n' ' ')"
      continue   # skip push without fetch: it would fail with the same error
    fi
    ahead=$(git rev-list --count '@{u}..HEAD')
  else
    ahead=$(git rev-list --count HEAD)   # first push: upstream not set yet
  fi
  if [ "$ahead" -eq 0 ]; then
    # in sync again, and last log entry for this project was an error: mark recovered so agents stop flagging it
    grep -F " $name " "$LOG" 2>/dev/null | tail -1 | grep -qE ' (FAIL|FETCH_FAIL|WAIT) ' \
      && echo "$(date '+%F %T') OK   $name $branch +0 (recovered)" >> "$LOG"
    say "$name +0"; continue
  fi

  if out=$(git push -u origin "$branch" 2>&1); then
    echo "$(date '+%F %T') OK   $name $branch +$ahead" >> "$LOG"
    say "$name +$ahead pushed"
  else
    log_once "$name" "FAIL $name $branch +$ahead: $(echo "$out" | tr '\n' ' ')"
    say "$name FAIL: $(echo "$out" | tail -1)"
  fi
done

# keep the log compact
if [ -f "$LOG" ]; then tail -n 500 "$LOG" > "$LOG.tmp" && mv "$LOG.tmp" "$LOG"; fi
exit 0
