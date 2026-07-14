# Multi-Agent Coding Setup — Usage & Setup Guide

This guide explains how the professional multi-agentic coding system works, how to set it up on a new PC, and how to use it for daily development.

---

## Quick Install

1. Ensure [Kimi Code CLI](https://moonshotai.github.io/kimi-cli/) is installed and you are logged in.
2. Clone or copy this repo to your machine.
3. Open PowerShell in the repo folder.
4. Run the installer:
   ```powershell
   .\install.ps1
   ```
5. Open a **new** PowerShell window so the profile loads.
6. Test with:
   ```powershell
   kimi-work-here
   ```

The installer:
- Copies the skill to `~/.config/agents/skills/multi-agent-coding/`
- Registers the skill directory in `~/.kimi/config.toml`
- Installs the PowerShell launcher profile
- Copies `mcp.json.example` to `~/.kimi/mcp.json` if no config exists

---

## What You Get

A permanent KimiCode configuration that turns every coding session into a coordinated team of specialized agents:

- **Project launcher**: `kimi-work` selects any project and starts KimiCode with the right context.
- **User-level skill**: `multi-agent-coding` provides standard rituals, roles, and quality gates.
- **Reusable playbooks**: skills for exploration, planning, coding, testing, review, debugging, and docs.
- **Error handling**: retry/escalation policy, circuit breaker, and failure logging.
- **Security guardrails**: project boundaries, secret handling, destructive-command approval.
- **MCP integration**: templates for Supabase, GitHub, Stripe.

---

## Quick Start

1. Open PowerShell.
2. Run:
   ```powershell
   kimi-work C:\path\to\your\project
   ```
3. KimiCode starts. The skill reads `AGENTS.md` or generates one.
4. Describe your task. The skill picks the right agent workflow.

---

## How to Set This Up on a New PC

> **Shortcut**: Run `.\install.ps1` from this repo in PowerShell. It handles steps 2–4 automatically.
>
> Manual instructions below are for reference or if you prefer to set things up by hand.

### Step 1: Install KimiCode CLI

Download and install KimiCode CLI from the official source. Ensure `kimi.exe` is available. On Windows it typically lives at:

```
%USERPROFILE%\AppData\Roaming\Antigravity IDE\User\globalStorage\moonshot-ai.kimi-code\bin\kimi\kimi.exe
```

### Step 2: Create the User Skill Directory

Create this folder structure:

```
%USERPROFILE%\.config\agents\skills\multi-agent-coding\
├── SKILL.md
├── references\
│   ├── agent-roles.md
│   ├── workflow.md
│   ├── quality-gates.md
│   ├── credit-efficiency.md
│   ├── error-handling.md
│   └── security-guardrails.md
└── assets\
    └── agents-md-template.md
```

Copy the contents from this repo's matching skill files (or from the original PC).

### Step 3: Register the Skill Directory

Edit `%USERPROFILE%\.kimi\config.toml` and add:

```toml
extra_skill_dirs = ["C:/Users/<your-username>/.config/agents/skills"]
merge_all_available_skills = true
```

Adjust the path to match your username and drive.

### Step 4: Add the PowerShell Launcher

Edit your PowerShell profile. For PowerShell 7:

```
%USERPROFILE%\Documents\PowerShell\Microsoft.PowerShell_profile.ps1
```

For Windows PowerShell:

```
%USERPROFILE%\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1
```

Add this content:

```powershell
# Ensure KimiCode CLI is on PATH
$kimiBinDir = "$env:USERPROFILE\AppData\Roaming\Antigravity IDE\User\globalStorage\moonshot-ai.kimi-code\bin\kimi"
if (Test-Path $kimiBinDir) {
    $currentPath = [Environment]::GetEnvironmentVariable("PATH", "Process")
    if ($currentPath -notlike "*$kimiBinDir*") {
        [Environment]::SetEnvironmentVariable("PATH", "$kimiBinDir;$currentPath", "Process")
    }
}

function kimi-work {
    param(
        [string]$ProjectPath,
        [switch]$Here
    )

    if ($Here) {
        $ProjectPath = Get-Location | Select-Object -ExpandProperty Path
    }

    if (-not $ProjectPath) {
        $fzf = Get-Command fzf -ErrorAction SilentlyContinue
        if ($fzf) {
            $projectsRoot = if ($env:PROJECTS_ROOT) { $env:PROJECTS_ROOT } else { "$env:USERPROFILE\Projects" }
            if (-not (Test-Path $projectsRoot)) {
                $projectsRoot = "$env:USERPROFILE"
            }
            $ProjectPath = fzf --walker=dir --walker-root=$projectsRoot
        }
        else {
            Write-Host "fzf not found. Please install fzf or provide a path: kimi-work C:\path\to\project" -ForegroundColor Yellow
            return
        }
    }

    if (-not (Test-Path $ProjectPath)) {
        Write-Error "Project path not found: $ProjectPath"
        return
    }

    $resolved = Resolve-Path $ProjectPath | Select-Object -ExpandProperty Path
    Set-Location $resolved

    Write-Host "Starting KimiCode in: $resolved" -ForegroundColor Cyan
    kimi --work-dir "$resolved"
}

function kimi-work-here {
    $here = Get-Location | Select-Object -ExpandProperty Path
    Set-Location $here
    Write-Host "Starting KimiCode in current directory: $here" -ForegroundColor Cyan
    kimi --work-dir "$here"
}

Set-Alias -Name kw -Value kimi-work
Set-Alias -Name kwh -Value kimi-work-here
```

### Step 5: Configure MCP Servers (Optional)

Edit `%USERPROFILE%\.kimi\mcp.json` and fill in credentials for the servers you need:

```json
{
  "mcpServers": {
    "supabase": {
      "command": "npx",
      "args": ["-y", "@supabase/mcp-server-supabase@latest"],
      "env": {
        "SUPABASE_ACCESS_TOKEN": "YOUR_TOKEN"
      }
    },
    "github": {
      "command": "npx",
      "args": ["-y", "@github/github-mcp-server"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "YOUR_TOKEN"
      }
    },
    "stripe": {
      "command": "npx",
      "args": ["-y", "@stripe/mcp"],
      "env": {
        "STRIPE_SECRET_KEY": "YOUR_KEY"
      }
    }
  }
}
```

Remove any servers you do not use.

### Step 6: Verify

Open a new PowerShell window and run:

```powershell
kimi-work -Here
```

KimiCode should start in the current directory with the skill active.

---

## Daily Usage

### Start in a Specific Project

```powershell
kimi-work C:\Users\ayash\Projects\my-app
```

### Start in the Current Directory

```powershell
kimi-work-here
# or
kw -Here
```

### Interactive Project Selection

If you have `fzf` installed and a `Projects` folder:

```powershell
kimi-work
```

This opens an interactive directory picker.

### Inside a Session

Once KimiCode starts:

1. The skill reads `AGENTS.md` in the project root.
2. If `AGENTS.md` is missing, it generates one from the template and asks you to confirm.
3. You describe the task.
4. The skill classifies the task and picks the right workflow.

---

## Single-Agent Professional Mode

This is the default for small tasks (1–3 files). The root agent executes directly without spawning subagents unless there is a clear reason.

### What It Does

For small tasks, the agent:
1. Reads the target file(s).
2. Uses `Grep` to find references and usages.
3. Reads related tests.
4. Checks `AGENTS.md` for conventions.
5. States the expected impact.
6. Makes the minimal correct change.
7. Runs lint, type-check, targeted tests, and build.
8. Reviews the diff before reporting done.

### Example Small Tasks

```text
Fix the login button color
```

```text
Rename this variable to match project convention
```

```text
Add validation to this input field
```

These tasks stay fast but are executed with full professional discipline.

---

## Task Types & Workflows

The skill automatically routes tasks based on type:

| Task type | Skill used | Typical flow |
|-----------|------------|--------------|
| Feature request | `plan-feature` | Plan → Code → Test → Review |
| Bug fix | `debug-error` → `write-code` | Reproduce → Fix → Test |
| Refactor | `write-code` | Explore → Refactor → Test → Review |
| Missing tests | `write-tests` | Identify coverage → Generate tests → Run |
| Code review | `review-code` | Read changes → Audit → Report |
| New project | `explore-repo` | Map structure → Generate `AGENTS.md` |
| Documentation | `update-docs` | Identify changes → Update docs |

### Orchestrated Mode

For complex multi-step tasks, prefix your request:

```text
Orchestrate: build the new checkout flow
```

This chains Planner → Explorer → Coder → Tester → Reviewer → Docs updater.

---

## Quality Gates

Before declaring a task done, the agent runs:

1. Lint
2. Type check
3. Tests (targeted when possible)
4. Build
5. Security scan

If a gate fails, the agent attempts to fix it. After 3 attempts, it logs the failure and asks you.

---

## Error Handling

If something fails:

1. The agent classifies the error (transient, persistent, environment, blocker).
2. It retries up to 3 times, changing the approach each time.
3. If still failing, it either:
   - Simplifies the task
   - Uses a fallback
   - Logs the error to `.kimi/logs/agent-errors.md`
   - Asks you for direction
   - Aborts if there is safety risk

### Circuit Breaker

If a specific command or tool fails 3 times in one session, the agent stops using it automatically and explains why.

---

## Security Guardrails

The system enforces these rules automatically:

- **Project boundary**: no reads/writes outside the selected project.
- **Path traversal**: rejects `../` and outside paths.
- **Sensitive files**: `.env`, credentials, SSH keys require approval.
- **Destructive commands**: `rm -rf`, `git reset --hard`, `DROP`, etc. require approval.
- **Secrets in code**: never hardcode secrets; use placeholders.
- **Network**: verify URLs; avoid `curl | bash`.
- **MCP**: confirm destructive MCP operations.

If a security issue is detected, the agent reports it and asks before proceeding.

---

## Customization

### Add Project-Specific Rules

Edit the project's `AGENTS.md`. The skill reads it on every session start.

### Add Domain-Specific Skills

Create additional skills under `~/.config/agents/skills/`:

```
~/.config/agents/skills/
├── multi-agent-coding/
├── web-app-coding/
└── data-pipeline-coding/
```

### Tweak Global Behavior

Edit `~/.config/agents/skills/multi-agent-coding/SKILL.md` or its reference files.

### Change the Projects Root

Set an environment variable:

```powershell
$env:PROJECTS_ROOT = "D:\Code"
```

Then `kimi-work` (without arguments) uses that root for `fzf`.

---

## Troubleshooting

### `kimi-work` not found

Open a new PowerShell window. The profile only loads when a new shell starts.

If still missing, check that the profile file exists:

```powershell
Test-Path $PROFILE
```

If `$PROFILE` points to a different location, copy the launcher there too.

### Skill not loading

Check `~/.kimi/config.toml`:

```toml
extra_skill_dirs = ["C:/Users/<username>/.config/agents/skills"]
merge_all_available_skills = true
```

Ensure the path uses forward slashes and matches your username.

### MCP servers fail to connect

Verify credentials in `~/.kimi/mcp.json`. Placeholder credentials will not work. Remove servers you do not use.

Test with:

```powershell
kimi mcp list
```

### Agents retry forever

This should not happen because the skill limits retries to 3. If it does, update `references/error-handling.md` to tighten the language.

---

## File Reference

| File | Purpose |
|------|---------|
| `~/.config/agents/skills/multi-agent-coding/SKILL.md` | Main skill orchestration |
| `~/.config/agents/skills/multi-agent-coding/references/*.md` | Detailed rules for roles, workflow, gates, errors, security, credits |
| `~/.config/agents/skills/multi-agent-coding/assets/agents-md-template.md` | Template for new project `AGENTS.md` |
| `~/.kimi/config.toml` | KimiCode user config; registers the skill directory |
| `~/.kimi/mcp.json` | MCP server configuration |
| `~/Documents/PowerShell/Microsoft.PowerShell_profile.ps1` | PowerShell 7 launcher |
| `~/Documents/WindowsPowerShell/Microsoft.PowerShell_profile.ps1` | Windows PowerShell launcher |
| `<project>/.kimi/logs/agent-errors.md` | Per-project error log |
| `<project>/AGENTS.md` | Per-project conventions |

---

## Context Usage Monitor

A terminal dashboard is included to watch your Kimi session token usage like a battery indicator.

### Run a Snapshot

```powershell
python C:\Users\ayash\OneDrive\Desktop\KIMI\scripts\kimi-context-monitor.py
```

### Live Watch Mode

```powershell
python C:\Users\ayash\OneDrive\Desktop\KIMI\scripts\kimi-context-monitor.py --watch
```

### Using the PowerShell Command

If the launcher profile is loaded:

```powershell
kimi-context
kimi-context -Watch
kctx -Watch
```

### What It Shows

```
================================================================
  🧠 Kimi Code CLI — Context Monitor
================================================================
  Session: C:\Users\ayash\.kimi\sessions\...
  Updated: 2026-07-14 10:29:13

  Context Battery: 39.1%
  [███████████░░░░░░░░░░░░░░░░░░░]
  Tokens: 102,554 / 262,144

  Token Breakdown:
    Input (other):        410
    Input cache read:     102,144
    Input cache creation: 0
    Output:               49

  Status: 🟢 Healthy
================================================================
```

### Monitor a Specific Session

```powershell
python scripts\kimi-context-monitor.py --session C:\Users\ayash\.kimi\sessions\<hash>\<session-id>
```

---

## Sharing with Friends

This repo is self-contained and shareable. To share:

1. Push it to a git repo.
2. Your friend clones it.
3. They run `.\install.ps1`.
4. They open a new PowerShell window and use `kimi-work-here`.

Sensitive files like `~/.kimi/config.toml`, `~/.kimi/mcp.json`, and `~/.kimi/credentials/` are excluded by `.gitignore`.

---

## Next Steps

1. Use `kimi-work` on a real project.
2. Fill in MCP credentials if you use Supabase/GitHub/Stripe.
3. After a few sessions, tighten the skill instructions based on what works.
4. When ready, add Phase 2 orchestration by creating a meta-orchestrator skill.
