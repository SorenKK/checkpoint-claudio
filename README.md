
Persistent checkpoint system for Claude Code projects.

Maintains `checkpoint_claudio/` in every project with:
- `starting.md` — auto-generated codebase summary (with optional graphify integration)
- `checkpoint1.md`, `checkpoint2.md`, ... — sequential modification log

Integrates with [graphify](https://github.com/safishamsi/graphify) for faster codebase exploration.

## Commands

| Command | Description |
|---|---|
| auto | Activates at session start, reads or bootstraps checkpoint_claudio/ |
| `/historia` | Full project history recap across all checkpoints |
| `/retroso` | Checkpoint-assisted debugging when something broke |

## Install

```bash
mkdir -p ~/.claude/skills/checkpoint-claudio
curl -o ~/.claude/skills/checkpoint-claudio/SKILL.md \
  https://raw.githubusercontent.com/frapocket/checkpoint-claudio/main/SKILL.md
```

Then open Claude Code in any folder and run:The skill self-registers in your `~/.claude/CLAUDE.md` automatically.
