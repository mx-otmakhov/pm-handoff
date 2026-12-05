# <Project>
<1–2 lines: what this project is, who it's for, what outcome is expected>
GitHub: <url | none>
<!-- Include the Push line only if GitHub is enabled -->
Push: <autopush | agent>

## Session Start
- Shared rules — `../_me/global-rules.md`, read at the start of every session.
- State — `context/STATE.md`, read at the start of every session.
- Decisions — `context/DECISIONS.md`, sources — `context/SOURCES.md`, backlog — `context/BACKLOG.md` (as needed).
- Saving — `pm-handoff` skill (`../_me/skills/pm-handoff/SKILL.md`).
- Secrets — `../.secrets/<project>/` (outside the repository; if any).

## Folder Layout
- `<folder>` — <what lives here>
- Dates in folder names — `YYYY-MM-DD`.
- `inputs/data/` (when present) — data exports; in `.gitignore` by default (remove that line if exports should be tracked in git).
- `delivery/` (when present) — one deliverable = one folder `YYYY-MM-DD Name`, with `v1`, `v2`… inside; mark the sent version in its filename (`v2 (sent).pdf`), and record in `STATE`: `sent to client YYYY-MM-DD: <what>`.

## Project Rules
- <specifics: what not to do, who approves what, deliverable format>
