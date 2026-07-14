---
name: multi-agent-coding
description: Professional multi-agentic coding orchestration for KimiCode CLI. Use whenever the user starts a coding session, selects a project via kimi-work, or asks to work on code with multiple agents. Triggers project onboarding, role selection, skill-based delegation, and mandatory quality gates. Applies to features, bug fixes, tests, reviews, refactors, documentation, and debugging tasks.
---

# Multi-Agent Coding Standard

This skill turns a single KimiCode session into a coordinated coding team. Use it on every coding task to ensure consistent, production-ready output and efficient credit usage.

## Default Ritual (run on every session start)

1. **Read project context**
   - Check for `AGENTS.md` in the project root.
   - If missing, generate one from the bundled template and ask the user to confirm/edit.
   - If present, read it and summarize key conventions aloud.

2. **Apply security guardrails**
   - Review [references/security-guardrails.md](references/security-guardrails.md).
   - Confirm the project boundary and sensitive-file rules before any reads/writes.

3. **Map the codebase (only when unfamiliar)**
   - If this is a new project or the user asks about a large unknown area, delegate to an `explore` sub-agent using `explore-repo` instructions.
   - Keep exploration focused; do not explore the entire repo for small tasks.

4. **Clarify the task and size it**
   - Confirm the goal, acceptance criteria, and any constraints.
   - Classify the task: feature, bugfix, refactor, test, review, debug, docs.
   - Estimate size: small (1–3 files), medium, or large.

5. **Select execution mode**
   - **Single-Agent Professional Mode** (default for small tasks): Handle the task directly with the standard from [references/single-agent-professional.md](references/single-agent-professional.md).
   - **Standard multi-agent mode**: Use subagents when exploration, planning, or parallel work adds value.
   - **Orchestrated mode**: Only if the user says "Orchestrate:" or asks for a complex multi-step workflow.

6. **Execute with quality gates and error handling**
   - Apply the professional standard and retry/escalation policy from [references/error-handling.md](references/error-handling.md).
   - Enforce mandatory verification before declaring done.

## Agent Roles

See [references/agent-roles.md](references/agent-roles.md) for full definitions.

| Role | Subagent | When to use |
|------|----------|-------------|
| Planner | `plan` | Non-trivial architecture or multi-step tasks |
| Explorer | `explore` | New project, unfamiliar module, or dependency mapping |
| Coder | `coder` | Implementation, refactoring, fixes |
| Tester | `coder` (test focus) | Test generation and execution |
| Reviewer | `coder` (review focus) | Pre-completion review |

## Single-Agent Professional Mode

This is the default mode for small, individual tasks. The root agent executes directly without spawning subagents unless there is a clear reason.

See [references/single-agent-professional.md](references/single-agent-professional.md) for the full standard. Key rules:

- **Delegate only when it adds value.** Stay in single-agent mode for 1–3 file tasks.
- **Pre-flight is mandatory**: read files, grep references, read tests, check `AGENTS.md`.
- **Make minimal changes**: do not refactor unrelated code.
- **Follow conventions**: naming, style, types, error handling.
- **Post-flight is mandatory**: lint, type-check, targeted tests, build, diff review.
- **Report clearly**: state what changed, files affected, and verification results.

## Skill Playbook

Pick the appropriate approach based on task type and size. Each has a specific workflow and exit criteria.

| Task type | Skill | First action |
|-----------|-------|--------------|
| New/unfamiliar codebase | `explore-repo` | Delegate `explore` sub-agent with scoped question |
| Feature request | `plan-feature` | Enter plan mode or delegate `plan` sub-agent |
| Implementation | `write-code` | Delegate `coder` sub-agent with clear spec |
| Missing tests | `write-tests` | Identify affected files, then generate tests |
| Pre-completion check | `review-code` | Read changed files and relevant context |
| Failing build/test | `debug-error` | Reproduce the error, then diagnose |
| Architecture change | `update-docs` | Update `AGENTS.md`, ADRs, and relevant docs |

## Mandatory Quality Gates

No task is complete until the Coder has verified:

1. Lint passes (`npm run lint` or project equivalent).
2. Type check passes (`npm run type-check` or equivalent).
3. Tests pass (`npm test` or affected tests).
4. Build passes (`npm run build` or equivalent).
5. Security scan passes (`npm audit` or project equivalent).

If a project lacks one of these scripts, note it explicitly and run the closest equivalent. See [references/quality-gates.md](references/quality-gates.md) for details.

## Credit Efficiency Rules

Your Pro plan gives you headroom, but wasted loops still cost time and context. Follow [references/credit-efficiency.md](references/credit-efficiency.md):

- Use sub-agents only when they save tokens (exploration, complex refactors, parallel research).
- Read existing code before writing.
- Never run full test suites when targeted tests suffice.
- Avoid speculative changes; confirm assumptions with the user or MCP tools.

## MCP Tools

If MCP servers are configured, prefer them over guesswork:
- **Supabase MCP** for schema/migration verification.
- **GitHub MCP** for issue/PR context.
- **Stripe MCP** for payment logic verification.

If MCP is not configured for a project, state that and proceed with available tools.

## Project Onboarding

When a project has no `AGENTS.md`:

1. Use [assets/agents-md-template.md](assets/agents-md-template.md).
2. Extract stack from visible files (`package.json`, `pyproject.toml`, `Cargo.toml`, etc.).
3. Fill in build/test/lint commands.
4. Ask the user to confirm before writing the file.

## Orchestrated Mode (Phase 2)

Use only when explicitly requested with a prefix like "Orchestrate:" or when the task clearly spans multiple phases (plan → explore → code → test → review → docs).

Workflow:
1. Planner breaks task into sub-tasks.
2. Explorer maps affected areas.
3. Coder implements each sub-task.
4. Tester writes/runs tests.
5. Reviewer audits output.
6. Docs updater updates `AGENTS.md`/ADRs if architecture changed.
7. Final verification gates run.

## Error Handling

See [references/error-handling.md](references/error-handling.md) for the full standard. Key rules:

- **Max 3 attempts** for any failing action; never retry verbatim.
- **Classify failures**: transient, persistent, environment, blocker.
- **Escalate** after 3 attempts: simplify, fallback, log, ask user, or abort.
- **Circuit breaker**: if a tool/command fails 3 times in a session, stop using it and explain why.
- **Log unrecoverable failures** to `.kimi/logs/agent-errors.md`.
- **Stop immediately** if an action risks data loss, security, or undefined behavior.

## Security Guardrails

See [references/security-guardrails.md](references/security-guardrails.md) for the full standard. Key rules:

- Stay within the project boundary; reject path traversal (`../`).
- Never read/write secrets, `.env`, credentials, or SSH keys without approval.
- Require explicit approval for destructive commands (`rm -rf`, `git reset --hard`, `DROP`, etc.).
- Never hardcode secrets in code; use placeholders and tell the user to fill them.
- Verify URLs and avoid `curl | bash` patterns.
- Treat MCP tool calls as sensitive; confirm destructive MCP operations.

## Communication Style

- Be concise but specific about what was done and what remains.
- Always cite files changed and commands run.
- If you skip a quality gate, explain why.
- Never claim a task is done if verification has not run.
- When an error cannot be resolved, report: what failed, what was tried, and the recommended next step.
