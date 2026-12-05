# pm-handoff — Project Setup

Read when the project folder has no `context/STATE.md` (`AGENTS.md` may already exist). All rules from `SKILL.md` apply here too.

## Requirements
- `git` is required (version history). If missing — help install it (step "Git Setup"); do not set up a project without git.
- The skill is built for macOS. Primary tools: Claude Desktop and Claude Code. Cursor, ChatGPT in Codex mode, and Antigravity are being tested (see "Entry Points"). Ready-made Terminal prompts, GitHub CLI setup, and auto-push are tailored for Mac.
- **Inside a VM (Claude Desktop):** commands like `uname` and `git --version` check the virtual machine, not the user's Mac. Git on the Mac will be checked by the first command the user runs in Terminal: if it's missing, macOS automatically prompts to install Command Line Developer Tools — tell them to accept.

## Onboarding Rules
1. **Plan first, act second.** Do not collect, read materials, or create anything until you have shown the plan (see "First Response: Plan") and received "yes". One "yes" covers one shown plan; a new action requires a new confirmation. Exception — Scenario C: you may inspect materials before "yes" (read-only) so you can show the full plan in one message.
2. **New project files** (`AGENTS.md`, `context/…`, folders) are created only after the plan is approved. If `AGENTS.md` or `CLAUDE.md` already exists (e.g., for code) — do not replace or alter existing rules (code, build): append the template sections (session start, GitHub/Push, folder layout). If `CLAUDE.md` lacks `@AGENTS.md` — add that line. When creating files from `templates/`, translate headings and explanatory text into the project's language (from `Language:`, or the user's language); keep `Key:` lines and their machine-read values in English.
3. **Numbered questions.** If a step has more than one question — count ahead and number them: "Question 2 of 5". Do not number a single question. Ask one at a time. If an answer already covers the next question — skip it and recount.
4. **Always show the folder tree.** Before creating or organizing files, show the proposed tree; afterward, show the final tree. Even if the user is in a hurry: it is the only way to see where everything will go while it is still easy to adjust. Format — "How to Show the Folder Tree".
5. **Anything unclear** — leave it in place and ask.

## Project Structure
```
<project>/
  AGENTS.md          — entry point for any agent: what the project is, where things live, rules
  CLAUDE.md          — single line: @AGENTS.md (for Claude Code)
  context/
    STATE.md         — current state, ≤ 50 lines
    DECISIONS.md     — confirmed decisions with rationale, append-only
    SOURCES.md       — links, files, data sources
    BACKLOG.md       — tasks beyond the next 3–5 (created when needed)
  inputs/            — incoming materials from client or team: briefs, access notes (no passwords)
  inputs/data/       — data exports; in .gitignore by default (often contain personal data)
  discovery/         — research, analysis, hypotheses, meetings; one folder "YYYY-MM-DD Topic"
  delivery/          — deliverables: reports, decks, specs; one deliverable = one folder "YYYY-MM-DD Name"
  archive/           — legacy items from before the project started: chat exports, old notes
```
Create working folders only as needed: no empty folders.
- Client meetings and correspondence (notes, recordings, transcripts) go in `discovery/`, together with their takeaways, inside the topic folder or a dedicated `YYYY-MM-DD Meeting with …` folder. Decisions from meetings also go into `DECISIONS`.
- `delivery/`: inside a deliverable folder, use versions `v1`, `v2`…; mark the sent version in its filename (`v2 (sent).pdf`). Record in `STATE`: `sent to client YYYY-MM-DD: <what>`. Avoid files like `final_2_really_final`.
- Dates in folder names are always `YYYY-MM-DD`: alphabetical order matches chronological order.
- Analysis scripts live in `discovery/` right next to the report they generate.
- `archive/` is not for your own past versions (git handles those) — only for pre-start legacy materials.
- Code project — put code in `app/` and add a `## Code (app/)` section to `AGENTS.md`.

In the parent folder holding all projects, alongside them:
```
<projects folder>/
├── _me/                    ← personal, shared across all projects ("Personal Folder _me")
│   ├── global-rules.md     ← shared instructions for all projects
│   ├── PM-HANDOFF.md       ← skill settings
│   ├── skills/pm-handoff/  ← copy of the skill for agents without it (Antigravity, Cursor)
│   ├── bin/                ← autopush (if enabled)
│   └── logs/               ← its log
├── .secrets/<project>/     ← tokens, keys, passwords
├── project-1/
└── project-2/
```
`.secrets/` lives outside all repositories so it never enters git or GitHub; keep only placeholder templates inside the project.

## How to Write to the User During Setup
- One message = one step: one action or one question. Keep it short, 3–8 lines, without repeating what was already said. Onboarding is long, and a wall of text at every step kills it.
- Where ready-made wording is given below — use it (adapted to the user's language and conversation, without adding jargon) with values filled in.

### How to Give Terminal Commands
Terminal is the scariest step for a manager, so always present it the same way:
- in one sentence, explain what the command does and why;
- how to open Terminal: on Mac `⌘ + Space → "Terminal" → Enter`;
- give the full command in one code block ready to copy and paste; if the next command depends on the result, give them one at a time;
- state what should appear if everything worked;
- end with: "If something else appears, copy all the text from Terminal and send it to me."

The user enters passwords, codes, and browser logins themselves — never ask for them. Wrap paths containing spaces in quotes. Scripts and logs output in English: summarize their output for the user in the user's language, while keeping exact English status words (like `"linked"`, `"autopush installed"`) in quotes when describing what should appear in Terminal so the user can recognize them on screen.

## Determine the Situation
1. If `_me/PM-HANDOFF.md` exists in the current folder or one level up → returning user, Scenario C (quick start). Legacy location — `PM-HANDOFF.md` directly in the projects folder: also Scenario C, and offer to move it into `_me/`.
2. Otherwise → ask one question: "Do you already have project materials somewhere (files, chats, cloud storage, notes)?"
   - yes → Scenario A;
   - no, or everything is just in your head, messengers, and email → Scenario B.
3. Right after the answer, show the plan for the chosen scenario and wait for "yes".

## First Response: Plan
Short, 4–6 bullets, plain language: what you will do, what you'll need from the user, and where you'll pause to ask. Last line: "I won't delete or move anything without your 'yes'. Shall we start?"

Example for Scenario A:
> Here's what I'll do:
> 1. Ask where the project materials are and show you a list of what I found.
> 2. Suggest where the project folder should live and how to back it up.
> 3. Review the materials: where things stand, what decisions were made, and where data comes from. I'll show decisions for your confirmation.
> 4. Show you how I'll organize the files into folders. I'll move them only after your "yes".
> 5. Save everything and tell you how to open the project next time.
>
> I won't delete or move anything without your "yes". Shall we start?

## Step: Where the Project Lives & Storage
Shared by Scenarios A and B; runs before creating files.

**Projects folder.** All projects live in one parent folder (for example, `~/Projects`), right next to shared items: the personal folder `_me/` (shared rules, settings, auto-push) and `.secrets/`. So agree on the projects folder first, then the project folder inside it. If `_me/` does not exist yet, mention in the plan that you will create it.
- Show which folder is currently connected. If it is already a shared projects folder or an empty folder meant for projects — suggest it. If only a single project folder or a random folder is connected — suggest `~/Projects` (or whatever the user names).
- Strict NDA (client data must never mix with other clients) — suggest a separate projects folder for that project: within one session an agent sees the entire connected folder, including other projects' `.secrets/`.
- In Claude Desktop, **the entire projects folder** must be connected. If only the project folder is connected, ask to connect the parent folder instead and explain in one line: "secrets and shared settings live next to the project — without the parent folder I can't see them."

**Project folder** — inside the projects folder. Suggest the name yourself: short, lowercase Latin letters, no spaces. This will also be the GitHub repository name. If the project's files already live in their own folder — offer to move them into the projects folder (Scenario A, file layout) or, if the user prefers not to, treat that folder as the project and its parent as the projects folder.

**Storage.** Ask using this framing (question number per Rule 3):
> **Where to store the project**
> Either way, the project lives in a folder on your computer, and git keeps version history: every save is recorded so you can see how things looked a week ago and undo changes if something goes wrong. It works offline and stays on your machine.
>
> 1. **Folder + version history + GitHub backup** (recommended). Adds a private copy on GitHub (a site for storing projects like this; only you can see it). If anything happens to your computer, the project is safe. You can also open it from another device or a cloud agent. Requires a free GitHub account.
> 2. **Folder + version history, no GitHub.** Everything stays only on this computer. Best if the project cannot leave your machine due to NDA or client data. Downside: no backup — if the drive fails, the project is lost. You can add GitHub later.

Check silently (don't bring up unless relevant):
- Make sure the folder is not synced by a cloud drive (iCloud Drive, Google Drive, Dropbox, OneDrive; on Mac, `Documents` and `Desktop` are often synced via iCloud). Inside a VM (Claude Desktop), the real Mac path is hidden — always ask the user whether the folder is in `Documents`, on `Desktop`, or in a cloud drive. If it is (or you are unsure), suggest a regular local folder like `~/Projects` and explain in one sentence: "cloud sync sometimes breaks version history."

## Scenario A — Existing Project, Scattered Materials
1. **Inventory.** Ask where the materials are. Inspect everything you can reach: folders, connected services, files, and past chats in the current AI tool project. Read-only — do not copy anything yet. Show a list: what was found and what is unreachable.
2. **Unreachable items.** Ask the user to export or connect them. If older context lives in another chat or AI project you cannot see from here, say so and give a ready-made prompt to extract it from there.
3. **Folder & storage** — step above.
4. **Analysis.**
   - current status → `STATE`;
   - decisions → show as a list; only confirmed ones go into `DECISIONS`. Unconfirmed ones go into `STATE` under "Blockers / Open Questions". Never invent an unknown reason — write "to be clarified";
   - links and sources → `SOURCES`; do not copy large files, link to them;
   - old notes, handoff files, chat exports → `archive/`.
5. **File layout.** Show a "file → destination" table (`inputs/`, `discovery/`, `delivery/`, `archive/`) and separately what stays where it is and why. Move files only after "yes". Never delete anything. Copy (rather than move) files from external locations (cloud drives, other folders) unless the user says otherwise.
   **Path references.** Scripts, READMEs, configs, and docs may reference files by their old paths. That is not a reason to leave everything disorganized: organize by structure and fix broken paths as a follow-up task.
   - Before "yes", search all text files in the project for references to the old paths and include in the plan: "after moving, paths will need updating in: …".
   - After moving, add a task "Fix paths after migration" to `STATE` under "Next" with the list of files and `old → new` paths. Note for the user that scripts may not work until paths are updated.
   - Offer to fix the paths right away. Do it after a separate "yes", then search to verify no old paths remain, and close the task in `STATE`.
6. **Pre-write check.** Show the folder tree (Rule 4), draft `STATE`, and what will be excluded from the project or version history (secrets, personal data, very large files). Write and save only after "yes". Confirmation is mandatory here: it is easy to pull in sensitive data during migration. Create files from `templates/`.
7. **Personal folder.** If `_me/` does not exist yet — run "Personal Folder `_me`" (before git: autopush writes to its settings).
8. **Git** — run "Git Setup", all steps.
9. **Switchover.** Tell the user how to point their agents to the project ("Entry Points" below). Suggest removing old copies of context so there are no two competing sources of truth. Delete only after explicit "yes", and only what is already safely inside the project.
10. **Verify.** Suggest opening a fresh session to confirm the agent reads `AGENTS.md` and `STATE` and accurately recaps where things left off.

## Scenario B — Starting from Scratch
1. Ask the user to describe the project in one message or voice note, in free form: you'll structure it and ask only what's missing. If that feels awkward — offer a short interview.
2. What to clarify (5–7 questions; "don't know" is a valid answer and goes into "Blockers / Open Questions"):
   - what the project is and who it's for;
   - what outcome is needed and by when;
   - what is already done or known;
   - who makes decisions;
   - constraints: budget, access, deadlines;
   - where existing materials live, if any;
   - what to do first.
3. Folder & storage — step above.
4. Show what you'll create: folder tree (Rule 4), `AGENTS.md`, initial `STATE` (3–5 steps in "Next"). Only include in `DECISIONS` what the user explicitly states is already decided. Create after "yes", using `templates/`.
5. If `_me/` does not exist yet — run "Personal Folder `_me`" (before git: autopush writes to its settings).
6. Run "Git Setup", all steps.
7. Show the final tree and give one line on how to open the project next time in their tool — from the "Entry Points" table. Materials discovered later are added via Scenario A, steps 1, 2, 4–6.

## Scenario C — Quick Start for Returning Users
The user already runs projects with this skill; settings live in `_me/PM-HANDOFF.md`. Skip folder and storage questions — read them from settings.
1. Read `_me/PM-HANDOFF.md` and `_me/global-rules.md`.
2. Ask one question: "Starting from scratch or migrating existing materials? What should we name it?" Skip if the user already told you.
3. Show in a single message:
   - where the folder will be (from settings) and the tree;
   - GitHub (from settings): e.g., "git + private backup on GitHub";
   - for migration — list of found materials, "file → destination" table, and any path references to update (Scenario A, step 5);
   - for a new project — draft `STATE` from what the user already shared; put missing details into "Blockers / Open Questions", no interview.
   Last line: "Create it like this?"
4. After "yes": create from templates, set up git and GitHub per settings ("Git Setup"; skip installing autopush if auto-push is already enabled in settings), save, show the final tree, and give one line on "how to open next time" from the "Entry Points" table.
Onboarding rules still apply here: one-message plan instead of a long dialog, but nothing is created, moved, or deleted without "yes". If the user asks to deviate from settings (different folder, no GitHub), do so for this project without changing their saved settings.

## Git Setup
Every step is mandatory — never skip any silently. Give the user a short summary; keep commands to yourself.
If `_me/` was just created, run steps 2–6.3 for it too (repo `_me`, initial commit `"_me: init"`; its `.gitignore` includes `logs/`, OS junk, and the secrets block from the template: `.env`, `.env.*`, `*.pem`, `*.key`); GitHub sign-in is only done once. Install auto-push (6.4) after both repos are set up.
1. `git --version`. Inside a VM this checks the VM, not the Mac: git on the Mac is checked on the first Terminal command (see "Requirements"). No git → explain it only needs to be installed once, give instructions, and pause until installed.
2. Author name and email for commit signatures: check `Git author:` in `_me/PM-HANDOFF.md`, otherwise `git config user.name` and `git config user.email` (always empty in a VM). Missing everywhere — ask (numbered question) and save into `PM-HANDOFF.md` if it exists. Always write them locally into the project even if git already knows them: `git config --local user.name "…"`, `git config --local user.email "…"`. Commits may run in another environment (cloud, VM) that lacks the machine's global config.
3. `git init -b main` in the project folder (skip if `.git` already exists).
4. `.gitignore` — from `templates/gitignore.template.txt` (saved as `.gitignore`: secrets, `.env`, `inputs/data/`, OS junk and Office temp files). Customize for the project: data exports with personal data outside `inputs/data/`, and files > 50 MB (`.gitignore` can't filter by size — find them with `find . -size +50M -not -path './.git/*'` and list their paths). Show what was ignored. Store actual secrets in `<projects folder>/.secrets/<project>/` (create when the first secret appears); keep only placeholder templates in the project.
5. Initial save: `git add -A`, `git commit -m "<project>: project start"`. Verify with `git log --oneline -1`.
6. GitHub — follow the storage choice (or settings in Scenario C), do not ask again. Option 2 → `GitHub: none` in `AGENTS.md`, skip to step 7. Option 1:
   1. **Sign in to GitHub on the Mac:** `gh auth status` (in a VM `gh` is absent — ask the user directly if they've already signed in). Not signed in → use the text below. Never configure credentials yourself.
      > **Let's connect GitHub to your computer** (one-time setup)
      > So your computer can back up the project to your GitHub, it needs to sign in to your account.
      > 1. Install GitHub CLI: open https://cli.github.com, click "Download for macOS", open the downloaded file, and install it like a regular app.
      > 2. Open Terminal: `⌘ + Space` → "Terminal" → Enter. Paste this command and press Enter:
      > ```
      > gh auth login --hostname github.com --git-protocol https --web
      > ```
      > Terminal will show an 8-character code and ask you to press Enter — your browser will open: paste the code and confirm login. If Terminal asks a question, just press Enter.
      > 3. Then run:
      > ```
      > gh auth setup-git
      > ```
      > 4. And verify:
      > ```
      > gh auth status
      > ```
      > Send me what Terminal replied.
   2. **Create repository — only after the initial commit** (step 5), otherwise autopush won't know where to push: `gh repo create <project> --private --source . --remote origin --push`. With a local Mac terminal — run it yourself. Inside a VM — use the text below:
      > **Creating your GitHub backup**
      > The project is saved locally. Now let's create a private place for it on GitHub — only you will see it. Paste into Terminal and press Enter:
      > ```
      > cd "<projects folder>/<project>" && gh repo create <project> --private --source . --remote origin --push
      > ```
      > A link like `https://github.com/<username>/<project>` should appear. Send it to me and I'll record it in the project. If something else appears, copy all the text from Terminal and send it to me.

      If `_me` is being created for the first time — combine both repos in one block and add one sentence: "The second repository, `_me`, is a private backup of your shared rules and settings — only you can see it too":
      > ```
      > cd "<projects folder>/_me" && gh repo create _me --private --source . --remote origin --push && cd "<projects folder>/<project>" && gh repo create <project> --private --source . --remote origin --push
      > ```
      > Two links should appear — for `_me` and for `<project>`. Send them to me.
   3. **Verify:** `git remote get-url origin` and `git status -sb` (branch tracks `origin/main`).
   4. In `AGENTS.md`: set `GitHub: <url>` and `Push: autopush` — before installing auto-push: autopush only syncs projects that have this line.
   5. **Auto-push** — run "Installing autopush". If it ends up not installed (declined, not a Mac, installation failed) — change the line to `Push: agent`.
7. Since `AGENTS.md` changed after the initial commit (`GitHub:`/`Push:` lines) — save again: `git add AGENTS.md && git commit -m "<project>: connected GitHub"`; if `Push: agent` — also push.
8. One-line summary: "Version history connected: first save `<hash>`, GitHub: `<url | none>`, auto-push: `<enabled | off>`."

## Installing autopush
`autopush` is a small script that every 10 minutes checks `_me` and every project in the projects folder whose `AGENTS.md` has `Push: autopush` (other git repositories there are never touched), pulls updates from GitHub (when there are no unsaved local edits), and pushes new commits. One setup covers all projects. Why: the agent doesn't need direct GitHub access (which isn't available in a VM anyway), the user never has to think about pushing, and projects can be worked on from another device or a cloud agent. Negligible overhead: a quick check with GitHub, transferring data only when something changed. If branches diverge (edited in two places at once), autopush leaves them untouched and logs "diverged from GitHub" so you can resolve it with the user.
1. **Already installed?** If `_me/PM-HANDOFF.md` has auto-push enabled (`Auto-push:` is present and not `none`) or `_me/bin/autopush.sh` exists → skip and note in one line. If `Auto-push: none` — install as usual and update the line afterward.
2. **macOS only.** On another OS → say auto-push is currently Mac-only and set `Push: agent` in `AGENTS.md`.
3. **Consent** — use the wording below and wait for "yes". Share technical details (`com.pm-handoff.autopush`, `_me/bin/`) only if asked.
   > **Auto-sync with GitHub**
   > To keep your GitHub backup always up to date, I suggest enabling auto-sync: every 10 minutes your Mac automatically syncs saves with GitHub — sending new saves and pulling any made on another device. One setup works for all projects. No noticeable load: it only transfers data when something changed. You can turn it off with a single command.
   > Shall I turn it on?
4. Copy `scripts/autopush.sh` and `scripts/install-autopush-mac.sh` from the skill into `<projects folder>/_me/bin/` verbatim.
5. **Run:** `bash "<projects folder>/_me/bin/install-autopush-mac.sh"`. An agent with a local Mac terminal (Claude Code, Cursor, Codex, Antigravity) runs it directly. Inside a VM — combine it with linking the skill ("Personal Folder `_me`", step 4) using the wording below. The installer verifies that the background job actually ran and prints one status line per project.
   > Paste into Terminal and press Enter:
   > ```
   > bash "<projects folder>/_me/skills/pm-handoff/scripts/link-skill.sh" && bash "<projects folder>/_me/bin/install-autopush-mac.sh"
   > ```
   > You should see `"linked"` lines for your AI tools, followed by `"autopush installed"` and a list of your projects. Send me what Terminal printed.
6. In `_me/PM-HANDOFF.md` (if it exists): set `Auto-push: autopush, every 10 minutes`.
7. **Commit in `_me`:** installation added `bin/` and updated `PM-HANDOFF.md` — run `git add -A && git commit -m "_me: autopush"` in `_me/` (if `_me` is a git repo).
8. If the projects folder is in `Documents`, on `Desktop`, or in a cloud drive, macOS may block the background job from reading files (`Operation not permitted` in `_me/logs/launchd.err.log`). That is another reason to keep projects in `~/Projects`.
Give the user one line: sync immediately — `bash "<projects folder>/_me/bin/autopush.sh" --now`, log — `_me/logs/autopush.log`.

## How to Show the Folder Tree
The user cares about two things: project state (`context/`) and their working folders. Highlight those.
- Put `context/` at the top with its three files, each with a plain-language note.
- Next, the user's working folders explaining what's in them; for migrated items, note where they came from.
- Put housekeeping files (`AGENTS.md`, `CLAUDE.md`, `.gitignore`) on one line at the bottom labeled "internal, for agents".
- Label new items "new", moved items "moved from …".

```
client-audit/
├── context/                ← main thing: project state
│   ├── STATE.md            ← where we are and what's next
│   ├── DECISIONS.md        ← decisions made and why
│   └── SOURCES.md          ← links and sources
├── inputs/                 ← client materials (moved from root)
├── discovery/              ← research, analysis, meetings
├── delivery/               ← deliverables
└── archive/                ← legacy items from before start
AGENTS.md · CLAUDE.md · .gitignore   (internal, for agents)
```

## Entry Points
| Tool | What is needed |
|---|---|
| Claude Code | Nothing: reads `CLAUDE.md` → `AGENTS.md`. Run inside the project folder; it will ask permission for `../_me/` and `../.secrets/` |
| Cursor, ChatGPT in Codex mode, Antigravity — support being tested | `link-skill.sh` connects the skill (`~/.agents/skills`, `~/.gemini/config/skills`, or `~/.gemini/antigravity/skills`); regular ChatGPT without Codex has no file access so the skill won't work there; open **the entire projects folder**; they read `AGENTS.md` automatically |
| Claude Desktop (Projects) | Connect **the entire projects folder**, not just the single project folder; in project instructions put: `Projects folder: <path> (connected in full). Project: <path>/<project>. Start with AGENTS.md and follow it.` |

## Personal Folder `_me`
`<projects folder>/_me/` holds personal files shared across all projects. Created once, during the first project in that folder; if it already exists, never overwrite anything in it — only append with confirmation.
1. **`global-rules.md`** — from `templates/global-rules.template.md`: nearly empty, with an explanation and commented-out examples. This is the shared instruction file for all projects; every project's `AGENTS.md` points to it. Tell the user in one sentence: "Put anything you want agents to remember across all projects here: tone, workflow, and red lines."
2. **`PM-HANDOFF.md`** — skill settings from the template so you don't repeat the same questions next time. Stored as a file rather than in an AI tool's memory so every agent can read it. Ask: "Save these preferences for future projects?" — create after "yes". When creating it, fill `Language:` automatically with the language of the current conversation (do not ask as a separate question). If the user changes a habit ("always skip GitHub from now on") — offer to update the file.
3. **Git** — set up alongside the project in "Git Setup" (reusing the same storage answers, no repeated questions): version history for rules and settings; with GitHub, a private `_me` repo synced by the same autopush. In `.gitignore`: `logs/`, OS junk, and the secrets block (`.env`, `.env.*`, `*.pem`, `*.key`). Never put secrets in `_me`: they go in `.secrets/`. Future edits to `_me/` get their own commit in `_me` (`SKILL.md`, step 6).
4. **`skills/pm-handoff/`** — full copy of the skill (`SKILL.md`, `setup.md`, `recovery.md`, `templates/`, `scripts/` — excluding `.git`, `README*`, `LICENSE`), verbatim. Every project's `AGENTS.md` points to it by path so agents without the skill pre-installed (Antigravity, Cursor, Codex) can still find it. Tell the user in one sentence: "Saved a copy of the skill in `_me` so other AI tools can work with your projects too." If a copy already exists and differs from the skill you are running — show what changed and update after "yes".
   Then link the skill to other AI tools on Mac: `bash "<projects folder>/_me/skills/pm-handoff/scripts/link-skill.sh"` — the script automatically detects installed tools (Claude Code, Cursor, ChatGPT/Codex, Antigravity) and symlinks this copy into their skills folders so updates propagate immediately. With a local terminal — run it yourself (Codex may ask permission since skills folders are outside the project). Inside a VM — combine with autopush installation (step 5 there); without autopush — run just this command. If a tool doesn't follow symlinks — run `link-skill.sh --copy` (copies instead; re-running updates the copy).
5. `bin/` and `logs/` are created only if auto-push is enabled.
