# Project Agent Conventions

## Project Overview
- **Name**: KimiCode Multi-Agent Coding Setup
- **Type**: Configuration / Tooling
- **Main language(s)**: Markdown, PowerShell, TOML, JSON
- **Framework(s)**: KimiCode CLI

## Tech Stack
- CLI: KimiCode CLI
- Config: TOML (`~/.kimi/config.toml`)
- Skills: User-level skill at `~/.config/agents/skills/multi-agent-coding/`
- Launcher: PowerShell function `kimi-work`
- MCP: Supabase, GitHub, Stripe (configured in `~/.kimi/mcp.json`)

## Directory Structure
```
~
├── .config/agents/skills/multi-agent-coding/   # user-level skill
│   ├── SKILL.md
│   ├── references/
│   └── assets/
├── .kimi/
│   ├── config.toml                              # skill dir registered here
│   └── mcp.json                                 # MCP server templates
├── Documents/PowerShell/Microsoft.PowerShell_profile.ps1  # launcher
└── OneDrive/Desktop/KIMI/scripts/               # context monitor scripts
```

## Build & Development Commands
No build commands. This is a configuration project.

## Testing Standards
- Validate skill by starting KimiCode in a project and asking for a coding task.
- Verify `kimi-work` function loads in PowerShell.
- Run `kimi mcp list` after filling in credentials.

## Coding Standards
- Keep SKILL.md concise and under 500 lines.
- Use YAML frontmatter with `name` and `description`.
- Reference files live in `references/`; templates in `assets/`.
- Prefer targeted tests and exploration over full-repo scans.

## Security Rules
- Never commit real MCP credentials.
- Keep `~/.kimi/mcp.json` out of version control.
- Validate commands before running them in sub-agents.
- Do not read or modify `.env`, credential files, or SSH keys without approval.
- Require explicit approval for destructive commands (`rm -rf`, `git reset --hard`, etc.).
- Reject path traversal (`../`) in user-provided paths.

## Agent Instructions
- Read this file first.
- Follow the multi-agent-coding skill rituals.
- For small tasks, use Single-Agent Professional Mode: read context, check impact, make minimal changes, verify thoroughly.
- Apply the retry/escalation policy: max 3 attempts, then log and ask.
- Run verification gates appropriate to the project type.
- Log unrecoverable failures to `.kimi/logs/agent-errors.md`.
- Update this file when setup conventions change.
