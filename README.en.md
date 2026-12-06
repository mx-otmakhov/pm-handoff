# pm-handoff

[Русский](https://github.com/mx-otmakhov/pm-handoff#readme) · **English**

**Project memory for managers who run several projects with AI agents.**  
Any agent opens the project folder and picks up where you left off. Every project follows the same structure, so the agent knows where to put files and where to find them. It runs on plain Markdown files and Git, with no servers or databases.

[![Release](https://img.shields.io/github/v/release/mx-otmakhov/pm-handoff)](https://github.com/mx-otmakhov/pm-handoff/releases/latest)
![License](https://img.shields.io/badge/license-MIT-green)
![Platform](https://img.shields.io/badge/macOS-auto--sync-lightgrey)
![Standard](https://img.shields.io/badge/Agent_Skills-compatible-orange)

## What it looks like

> **You:** Hi, where did we leave off?
>
> **Agent:** Checkout mockups v2 have been with the client since Dec 3, and we're waiting on Olga's feedback. If she doesn't reply, nudge her on the 8th. Since last time there's one save from another device: your notes from the call with engineering. Next up is planning the final sprint. Start there?
>
> **You:** We looked at the funnel back in November. What did we find, and where's the report?
>
> **Agent:** The Nov 28 analysis is in `discovery/2026-11-28 Checkout funnel/report.md`. Most users drop off at the delivery-option step. Guest checkout was left as an open question then, and it's still listed under blockers.

The agent takes its answers from plain project files, so another agent (Claude, Cursor, Codex) would answer the same way. It talks to you in your language and writes project files in it too. Only the skill's own instructions are in English.

## Why it exists

Your team's tasks live in a tracker, but a manager's own work ends up scattered. Agreements stay in messengers, drafts and analyses sit in dozens of AI chats, and links get lost somewhere in your notes. A couple of weeks later it's hard to remember whether that analysis was finished, where the final version is, or why a decision was made.

`pm-handoff` keeps project memory in files next to the work. The agent updates it when you close a task, and Git keeps the history of every version.

## How it works

All projects live in one folder, and each has its own `context/`:

```text
~/Projects/
├── client-project/
│   ├── context/          ← project memory
│   │   ├── STATE.md      ← where we are, what's next, blockers (≤ 50 lines)
│   │   ├── DECISIONS.md  ← decisions you confirmed, and why they were made
│   │   └── SOURCES.md    ← links, spreadsheets, Figma, data sources
│   ├── inputs/           ← materials from the client and team
│   ├── discovery/        ← research, analysis, meetings (YYYY-MM-DD Topic)
│   ├── delivery/         ← what goes to the client (v1, v2, "v2 (sent).pdf")
│   ├── archive/          ← legacy materials from before the project started
│   └── AGENTS.md         ← entry point for any agent
├── _me/                  ← shared rules and settings for all projects
└── .secrets/             ← passwords and tokens, outside Git
```

A folder appears once there's something to put in it. The skill doesn't create empty ones.

| What you say | What the agent does |
|---|---|
| "Set up a project" or "Migrate my project" | Asks a few questions, shows the plan and folder tree, and moves materials only after your "yes". Sets up Git and, if you want, a private GitHub backup |
| "Let's continue" or "Where did we leave off?" | Reads the project state and what changed since last time, and recaps in a sentence or two |
| Task done, "Save", "That's all for today" | Updates `STATE.md`, checks for secrets and heavy files, saves a version and reports it in one line |
| "Restore the previous version of…" | Shows the save history and restores the version you need. The current one stays in the history |

<details>
<summary>Example <code>context/STATE.md</code></summary>

Machine-read keys such as `Updated:` are always in English so every agent reads them the same way. The rest is in the project's language.

```markdown
# STATE — acme-redesign
Updated: 2026-12-05

## Now
- Redesigning checkout; mockups v2 with the client for approval since 2026-12-03.
- Funnel analysis done: `discovery/2026-11-28 Checkout funnel/report.md`.

## Next
- Get Olga's feedback on v2 (nudge on 2026-12-08 if no reply).
- Agree with engineering on the Apple Pay integration estimate.
- Plan the final sprint.

## Blockers / Open Questions
- Undecided whether guest checkout ships in the first iteration.

## Tried and Ruled Out
- One-click payment via a third-party widget — fee above the client's limit (client's decision, 2026-11-25).

## Recently Done
- 2026-12-03: sent mockups v2 to the client — [Figma](https://www.figma.com/design/acme-checkout/Checkout-v2).
- 2026-11-28: finished the funnel and drop-off analysis.
```

</details>

## Installation

You'll need:
- a Mac (recommended): GitHub auto-sync and the ready-made Terminal commands are built for macOS;
- Git. macOS offers to install it the first time you run a Terminal command;
- for backup, a free GitHub account and GitHub CLI. The agent will walk you through setting them up;
- Node.js, only if you install via `npx`.

### Option 1. Claude Desktop

1. Download `pm-handoff.zip` from [Releases](https://github.com/mx-otmakhov/pm-handoff/releases/latest). The archive from "Code → Download ZIP" won't work, because Claude won't recognize it as a skill.
2. In Claude, open **Settings → Capabilities** and turn on code execution and file creation. Without it there's no Skills section.
3. Open **Customize → Skills**, click **"+" → "Create skill" → "Upload a skill"** and pick the archive.
4. Create a folder for your projects, such as `~/Projects`. Keep it out of Documents, the Desktop, iCloud and Google Drive: cloud sync can corrupt Git history.
5. In Claude Desktop, connect **the whole projects folder** to the chat ("+" → "Add folder"), not a single project folder. Then the agent can see the shared rules in `_me/`.
6. Type "Set up a new project", or "Migrate my project" if you already have materials.

The agent guides you from there. You don't need Terminal for everyday work. If you want a GitHub backup, the agent will give you 2–3 ready-made commands to paste into Terminal once.

### Option 2. Claude Code, Cursor, Codex, Antigravity

If you already uploaded the skill to your Claude account (option 1), Claude Code signed in to the same account picks it up on its own.

For other tools, install via [skills.sh](https://skills.sh) (requires Node.js):

```bash
npx skills add mx-otmakhov/pm-handoff -g
```

You can also install manually. Clone the repository into any folder **outside** your projects folder and link it to every installed tool:

```bash
git clone https://github.com/mx-otmakhov/pm-handoff.git ~/pm-handoff
bash ~/pm-handoff/scripts/link-skill.sh
```

If a tool doesn't follow symlinks, run the script with `--copy`. The agent makes its own copy of the skill in `_me/` when you set up your first project.

After installing, open the whole projects folder in your tool and type "Set up a new project".

## How it's different

- **From developer handoff skills.** Those write a note at the end of a session. Here `STATE.md` always shows where the project stands and stays under 50 lines.
- **From Notion and Obsidian.** You can connect those to AI too, but there you decide how notes are organized and where things go, and every project ends up different. Here the skill sets the order. The agent updates the memory when you close a task (one task, one save) and puts results in the right folder.
- **From built-in AI agent memory.** Agents remember details from past conversations and can search old chats, but without structure. When you ask about an earlier decision, the agent pieces together an answer from fragments and forgets parts of it, so you never have a clear plan of the project. Here everything stays in one place and isn't locked to one AI agent. If you hit a limit, switch models or lose access to an account, open the same folder in another agent and keep working.
- **One structure across all projects.** Folders follow the stages of the work: inputs in `inputs/`, research and analysis in `discovery/`, deliverables for the client in `delivery/`. Whatever existed before the start goes to `archive/`. The agent knows where to put a new file and where to look for an old one, and you find your way around any project the same way as the one next to it.
- **Only confirmed decisions.** `DECISIONS.md` holds what you decided, with the reason and the alternatives. Agent suggestions without your "yes" stay open questions.
- **A "Tried and Ruled Out" section.** A month from now, neither you nor a new agent will re-test a hypothesis you already dropped.
- **One hub for all projects.** Shared rules (`_me/global-rules.md`) and settings apply to every project at once, and secrets live apart from the repositories.

## Compatibility and limitations

| Tool | Status | Notes |
|---|---|---|
| Claude Desktop | Primary support | The skill is uploaded to your account and works in a chat with the projects folder connected |
| Claude Code | Primary support | Reads `CLAUDE.md`, and through it `AGENTS.md`, on its own |
| Cursor, Codex, Antigravity | Being tested | Open the whole projects folder |
| Web chat without file access | Doesn't work | The skill needs local files |

- Auto-sync (`autopush`) is macOS-only. The skill should work on Windows and Linux, but it hasn't been tested there. On those systems the agent pushes to GitHub itself with `git push`.
- Don't keep the projects folder in a cloud drive such as iCloud, Google Drive, Dropbox or OneDrive. On a Mac, Documents and Desktop are often synced to iCloud.

## Security

- The agent never deletes, moves or overwrites your files until you say "yes" to a specific list.
- Passwords and tokens live in `.secrets/<project>/`, outside repositories. The agent never prints them in chat or writes them into files or commits.
- `inputs/data/`, the folder for client data exports, is excluded from Git by default. Before every save the agent checks for personal data and files over 50 MB.
- GitHub repositories are created private.
- `scripts/` holds three small bash scripts, each short enough to read in full:
  - `autopush.sh` pulls changes from GitHub and pushes new saves every 10 minutes. It works only with `_me` and projects whose `AGENTS.md` has `Push: autopush`, and leaves other repositories in the folder alone, such as your team's code repos. It never force-pushes and never touches unsaved edits. If edits diverged (the project changed in two places), it merges nothing itself: it logs the divergence, and the agent resolves it with you;
  - `install-autopush-mac.sh` installs `autopush.sh` as a macOS background job, only after your consent;
  - `link-skill.sh` connects the skill to local AI tools through symlinks or copies.

## Updating and uninstalling

To update:
- in Claude Desktop, download the new `pm-handoff.zip` and upload it in Customize → Skills;
- if you installed via `npx`, run `npx skills update -g`;
- if you installed manually, run `git -C ~/pm-handoff pull`. If you linked with `--copy`, then run `bash ~/pm-handoff/scripts/link-skill.sh --copy` again.

In the next session the agent notices that the skill copy in `_me/` is out of date and offers to update it along with the auto-sync scripts.

To turn off auto-sync, run in Terminal:

```bash
launchctl bootout gui/$(id -u)/com.pm-handoff.autopush; rm ~/Library/LaunchAgents/com.pm-handoff.autopush.plist
```

To remove the skill in Claude Desktop, open Customize → Skills → "…" → Delete. If you installed via `npx`, run `npx skills remove pm-handoff -g`. If you installed manually, delete `pm-handoff` from your tools' skills folders (`~/.claude/skills`, `~/.agents/skills`, `~/.gemini/…/skills`). Your projects and their history stay where they are.

## What's in the repository

```text
pm-handoff/
├── SKILL.md       # core instructions (read every session)
├── setup.md       # setting up or migrating a project
├── recovery.md    # restoring versions and resolving divergence with GitHub
├── templates/     # AGENTS.md, STATE.md, DECISIONS.md, SOURCES.md, .gitignore templates and more
└── scripts/       # autopush.sh, install-autopush-mac.sh, link-skill.sh
```

## License

[MIT](https://github.com/mx-otmakhov/pm-handoff/blob/main/LICENSE): free for personal and commercial use. Send ideas and bug reports to [Issues](https://github.com/mx-otmakhov/pm-handoff/issues).
