# Error Handling Standard

## Goal
Handle failures without burning credits on infinite loops. Every error is classified, retried only when sensible, and escalated when needed.

## Failure Classification

| Type | Definition | Examples | Action |
|------|------------|----------|--------|
| **Transient** | May succeed on retry | Network timeout, rate limit, file locked | Retry with backoff (max 3) |
| **Persistent** | Same cause every time | Syntax error, missing import, wrong API | Fix root cause, then retry once |
| **Environment** | Outside agent control | Missing dependency, wrong Node version, no DB | Log and ask user |
| **Blocker** | Cannot proceed safely | Unclear requirements, conflicting instructions, potential data loss | Stop and ask user immediately |

## Retry Policy

1. **Max 3 attempts** for any single failing action.
2. **Never retry verbatim.** Change something between attempts:
   - Read more context.
   - Simplify the approach.
   - Use a different tool or command.
   - Ask the user for clarification.
3. **After 3 failures**, escalate — do not try a fourth time automatically.

## Escalation Ladder

When a task fails:

1. **Analyze** the error message and classify it.
2. **Retry** if transient, up to 3 times, changing the approach each time.
3. **Simplify or fallback** if persistent:
   - Reduce scope.
   - Use a simpler implementation.
   - Skip non-essential optimizations.
4. **Log the failure** if it cannot be resolved in-session.
5. **Ask the user** with a clear summary:
   - What failed
   - What was tried
   - What is blocked
   - What you recommend
6. **Abort** if continuing risks data loss, security, or undefined behavior.

## Circuit Breaker

If a specific tool or command fails 3 times in the same session:
- Stop invoking it automatically.
- Mark it as broken for this session.
- Explain to the user why it is broken and what manual step is needed.

Examples:
- `npm test` keeps failing due to environment issues → stop running it; ask user to fix env.
- MCP server returns errors → disable it for this session and proceed without it.

## Anti-Loop Rules

- Do not run the exact same failing command twice in a row.
- Do not spawn the same subagent with the same prompt repeatedly.
- If a fix attempt fails, change strategy before retrying.
- If quality gates keep failing after 3 cycles, stop and report.

## Error Log Format

For unrecoverable failures, append an entry to `.kimi/logs/agent-errors.md`:

```markdown
## YYYY-MM-DD HH:MM

- **Task**: <brief description>
- **Agent/Role**: <e.g., Coder>
- **Severity**: transient | persistent | environment | blocker
- **Error**: <summary>
- **Attempts**: <what was tried>
- **Next step**: <ask user / fix env / abort / etc.>
- **Files involved**: <paths>
```

Create `.kimi/logs/` if it does not exist.

## Subagent Failure Handling

When a subagent returns an error or incomplete result:
1. Read its output carefully.
2. Decide if the failure is recoverable.
3. If recoverable, re-delegate with clearer instructions or more context.
4. If not recoverable, log and escalate to user.

## When to Stop Immediately

Stop and ask the user before continuing if:
- A command would delete or overwrite data.
- A test failure indicates possible data corruption.
- You are asked to bypass a security control.
- Requirements contradict each other.
- You are unsure whether a change is safe.

## Communication

When reporting a failure:
- State the error clearly.
- Say how many attempts were made.
- Explain what changed between attempts.
- Recommend a specific next step.
- Never hide repeated failures behind vague summaries.
