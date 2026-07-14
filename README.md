# KimiCode Multi-Agent Coding Setup

A professional, permanent multi-agentic coding setup for [Kimi Code CLI](https://moonshotai.github.io/kimi-cli/). Works for small single-agent tasks and large multi-agent workflows.

## What This Gives You

- **User-level skill** (`multi-agent-coding`) loaded on every Kimi session.
- **Single-Agent Professional Mode** for fast, high-quality small tasks.
- **Multi-agent orchestration** for complex features, refactors, audits.
- **Mandatory quality gates**: lint, type-check, tests, build, security scan.
- **Error handling**: retry/escalation policy, circuit breaker, failure logging.
- **Security guardrails**: project boundaries, secret handling, destructive-command approval.
- **Terminal context monitor**: battery-style progress bar for token usage.
- **PowerShell launcher**: `kimi-work`, `kimi-work-here`, `kw`, `kwh`.

## Quick Install

1. Clone or copy this repo.
2. Install [Kimi Code CLI](https://moonshotai.github.io/kimi-cli/) and log in.
3. Open PowerShell in the repo folder.
4. Run:
   ```powershell
   .\install.ps1
   ```
5. Open a new PowerShell window.
6. Run:
   ```powershell
   kimi-work-here
   ```

## Files in This Repo

| File / Folder | Purpose |
|---------------|---------|
| `multi-agent-coding-skill/` | The shareable Kimi skill package |
| `scripts/` | Terminal context monitor |
| `install.ps1` | One-click installer for the skill and PowerShell launcher |
| `powershell-profile.ps1` | PowerShell profile with `kimi-work`, `kimi-context`, etc. |
| `mcp.json.example` | Template for Supabase/GitHub/Stripe MCP servers |
| `USAGE.md` | Full usage guide |
| `AGENTS.md` | Example project conventions file |
| `.kimi/logs/agent-errors.md` | Example error log template |
| `LICENSE` | MIT License |

## How to Use

See [USAGE.md](USAGE.md) for the full guide.

Quick commands:

```powershell
# Start in a specific project
kimi-work C:\path\to\project

# Start in current directory
kimi-work-here

# Check context usage
kctx
kctx -Watch
```

## Single-Agent Professional Mode

For small tasks, the agent stays in single-agent mode and still:
- Reads context and references.
- Checks impact before changing.
- Makes minimal, correct changes.
- Runs lint, type-check, targeted tests, and build.
- Reviews the diff before reporting done.

You get speed without sacrificing quality.

## Multi-Agent Mode

For complex tasks, use:

```text
Orchestrate: build the new checkout flow
```

This chains Planner → Explorer → Coder → Tester → Reviewer → Docs updater.

## Customization

- Edit `multi-agent-coding-skill/SKILL.md` to change global behavior.
- Edit `multi-agent-coding-skill/references/*.md` to fine-tune rules.
- Edit your project's `AGENTS.md` to add project-specific conventions.
- Fill in `~/.kimi/mcp.json` (copied from `mcp.json.example`) to connect MCP servers.

## License

MIT License — see [LICENSE](LICENSE).
