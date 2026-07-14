# Standard Workflow

## 1. Session Start
1. Read `AGENTS.md` (root first, then any directory-specific files).
2. If missing, offer to generate from template.
3. Ask user for the task or accept their stated task.

## 2. Task Classification and Sizing
| If the user says... | Classify as |
|---------------------|-------------|
| "Build / add / implement ..." | feature |
| "Fix / bug / broken ..." | bugfix |
| "Refactor / clean up / restructure ..." | refactor |
| "Write tests for ..." | test |
| "Review / audit ..." | review |
| "Why is X failing?" | debug |
| "Update docs / document ..." | docs |

Estimate size:
- **Small**: 1–3 files, clear scope. Use Single-Agent Professional Mode.
- **Medium**: multiple files or some uncertainty. Use single-agent or light subagent delegation.
- **Large**: architecture changes, many files, or multi-step. Use orchestrated mode.

## 3. Mode Selection
- **Single-Agent Professional Mode** (default for small tasks): Handle directly with pre-flight, careful execution, and post-flight verification.
- **Standard multi-agent mode**: Delegate to subagents when exploration, planning, or parallel work genuinely helps.
- **Orchestrated mode**: Use only if user prefix is "Orchestrate:" or task clearly needs multi-phase coordination.

## 4. Small Task / Single-Agent Execution
1. **Pre-flight**:
   - Read target file(s).
   - Grep for references and usages.
   - Read related tests.
   - Check `AGENTS.md` conventions.
   - State expected impact.
2. **Execute**:
   - Make the minimal correct change.
   - Follow project conventions and quality standards.
   - Update tests if behavior changed.
3. **Error handling**:
   - If something fails, classify and retry up to 3 times.
   - Simplify, fallback, log, or escalate as needed.
4. **Post-flight**:
   - Run lint, type-check, targeted tests, build.
   - Review the diff for accidental changes.
5. Summarize results to user.

## 5. Standard Multi-Agent Execution
1. Delegate to the right subagent with a clear, scoped prompt.
2. Subagent reads context, executes, and returns.
3. **Error handling**:
   - If the subagent fails, classify the error.
   - Retry up to 3 times with a changed approach if transient.
   - Simplify or fallback if persistent.
   - Log and escalate to user if unrecoverable.
4. Apply quality gates.
5. Summarize results to user.

## 6. Orchestrated Mode Execution
1. **Planner** creates sub-task list.
2. **Explorer** maps affected areas.
3. **Coder** implements each sub-task in order.
   - Apply retry/escalation policy per sub-task.
   - If a sub-task is blocked, log it and decide whether to continue or stop.
4. **Tester** writes/runs tests.
5. **Reviewer** audits output.
6. **Docs** updater updates relevant docs if needed.
7. Run final verification gates.
8. If gates fail after 3 cycles, stop and report.
9. Summarize results to user.

## 7. Completion
- State what was done.
- List files changed.
- Report verification results.
- Note any follow-ups or blockers.
- If unrecoverable failures occurred, mention the error log at `.kimi/logs/agent-errors.md`.
