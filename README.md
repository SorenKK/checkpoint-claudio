# checkpoint-claudio

Persistent checkpoint system for Claude Code projects.

Automatically maintains a `checkpoint_claudio/` folder in every project with:

- `starting.md` — auto-generated codebase summary, built on first session and updated incrementally
- `checkpoint1.md`, `checkpoint2.md`, ... — append-only modification log, rotated every 200 lines

Integrates with [graphify](https://github.com/safishamsi/graphify) for faster and deeper codebase exploration.

---

## Commands

| Command | Trigger | Description |
|---|---|---|
| auto | session start | Reads or bootstraps `checkpoint_claudio/` before anything else |
| `/historia` | manual | Full project history recap across all checkpoints |
| `/retroso` | manual | Checkpoint-assisted debugging when something broke |
| `/checkpoint-claudio install` | once | Self-installs everything (CLAUDE.md, hook, settings.json) |

---

## Install

### 1. Clone the skill

```bash
git clone https://github.com/SorenKK/checkpoint-claudio \
  ~/.claude/skills/checkpoint-claudio
```

### 2. Register with Claude Code

Open Claude Code in any folder and run:

```
/checkpoint-claudio install
```

The install command does three things automatically:
- Adds the skill trigger to `~/.claude/CLAUDE.md`
- Copies `hooks/checkpoint-reminder.sh` to `~/.claude/hooks/`
- Injects a `UserPromptSubmit` hook into `~/.claude/settings.json`

Restart Claude Code after install.

---

## How it works

### First session on a project

The skill detects no `checkpoint_claudio/` folder and asks whether to use
graphify or read the codebase manually. It then writes `starting.md` with
project description, tech stack, folder structure, entry point, and key
dependencies. Creates `checkpoint1.md` ready to receive entries.

If the directory is empty (no project files yet), it creates
`checkpoint_claudio/` silently and waits for the first interaction before
writing `starting.md`.

### Every subsequent session

Reads `starting.md` first, checks for incomplete sections (`[TBD...]`),
then reads the latest checkpoint file. Reports a 2-3 line summary of the
last session and confirms it is ready.

### After every modification

A `UserPromptSubmit` hook injects a mandatory reminder before every Claude
response. Every file modification is logged immediately in the active
checkpoint file:

```
## [YYYY-MM-DD HH:MM] - short title
- What: what was done
- Files: affected files
- Why: reason / problem solved
```

When a checkpoint file exceeds 200 lines, it rotates to the next one
(`checkpoint2.md`, `checkpoint3.md`, ...).

---

## /historia

Reads `starting.md` and all checkpoint files in order. Produces a
chronological timeline with one line per entry and a summary of key
milestones and current project state.

---

## /retroso

Checkpoint-assisted debugging. Accepts optional context:

```
/retroso
/retroso "the API returns 500 since yesterday"
/retroso "worked before checkpoint3, auth module is broken"
```

Scans checkpoints in the relevant time window, builds a suspect list ordered
by likelihood, investigates the actual files, and produces a structured debug
report with recommended next steps.

---

## graphify integration

On bootstrap and when filling incomplete sections, the skill asks whether to
use [graphify](https://github.com/safishamsi/graphify) for codebase analysis.

- If `graphify-out/graph.json` already exists: queries it directly at zero
  extra cost
- If not: asks whether to build the graph first or fall back to manual reading

During the session, structural updates to `starting.md` prefer
`graphify query` over reading files directly.

---

## Repository structure

```
checkpoint-claudio/
├── SKILL.md                        # skill definition
├── README.md                       # this file
└── hooks/
    └── checkpoint-reminder.sh      # UserPromptSubmit hook
```
