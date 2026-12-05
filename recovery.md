# pm-handoff — Rollback & Diverged GitHub

Read when the user wants to view or restore a previous version, or when the autopush log says "diverged from GitHub". All rules from `SKILL.md` apply here too; inside a VM use `git -c safe.directory='*'`.
Never run: `git reset --hard`, `git push --force`, `git checkout .`, `git clean`. Never restore or merge anything without "yes".
Always wrap paths in double quotes (they may contain spaces or parentheses). Always pass `-m "…"` or `--no-edit` to commits: an interactive editor cannot be opened in this environment.

## View or Restore a Previous Version
1. File history: `git log --format='%h %ad %s' --date=short -- "<file>"`. Show as a list: date and what was saved.
2. Preview: `git show "<commit>:<file>"`. Need a copy side by side — `git show "<commit>:<file>" > "<name> (version <date>).<ext>"`.
3. Restore a file (after "yes"): `git restore --source=<commit> -- "<file>"`, then a normal save: `git add "<file>" && git commit -m "<project>: restored <file> to <date> version"` (this also works for deleted files). The current version stays safe in git history.
4. Undo an entire save (after "yes"): `git revert --no-edit <commit>` — creates a new save without erasing anything. Do not roll back the entire project "to a week ago": restore only the specific files needed.

## "Diverged from GitHub"
This means saves were made both here and somewhere else (another device or a cloud agent), so autopush cannot combine them automatically.
1. Fetch latest from GitHub: `git fetch`. Inside a VM there is no network — give a Terminal command: `cd "<project folder>" && git fetch`, and ask the user to send the output.
2. Inspect the difference: `git log --oneline --left-right HEAD...@{u}` (`<` — local only, `>` — GitHub only) and `git diff --stat HEAD...@{u}`. Explain in plain language what changed here and what changed there.
3. After "yes": `git merge --no-edit -m "<project>: merged with GitHub" @{u}`. If edits are in different places, git combines and commits them automatically — no separate commit needed.
4. Conflict (the same spot was edited in both versions) — merge will pause. Show both versions of each conflicting spot, propose the combined result (for `STATE.md`, merge the up-to-date details from both versions), edit after "yes", then `git add "<files>"` and `git commit -m "<project>: merged with GitHub"`. Changed your mind — `git merge --abort` puts everything back.
5. Autopush will send it on the next run; to sync immediately in Terminal: `bash "<projects folder>/_me/bin/autopush.sh" --now`.
