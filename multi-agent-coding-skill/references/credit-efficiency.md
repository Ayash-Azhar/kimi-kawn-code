# Credit Efficiency Guidelines

Your Allegretto Pro plan provides generous credits, but efficient usage means faster results and longer sessions.

## Do Use Subagents For
- Exploring large or unfamiliar codebases.
- Complex cross-file refactors.
- Parallel research tasks.
- Security/performance audits.
- Planning non-trivial architecture.
- Tasks where parallel work saves time (e.g., code + tests + docs simultaneously).

## Avoid Subagents For
- Single-file edits where you already know the file.
- Running one simple shell command.
- Changing a constant or string.
- Tasks that take less context than the delegation overhead.

## Read Before Writing
- Always read the relevant file(s) before modifying.
- Use `Grep` to find references instead of reading entire directories.

## Run Targeted Tests
- Prefer running affected tests over the full suite.
- Example: `npm test -- LoginForm.test.tsx` instead of `npm test`.

## Avoid Speculation
- Use MCP tools or `Shell` to verify facts instead of guessing.
- Ask the user when a decision has real trade-offs.

## Reuse Context
- Reference `AGENTS.md` and project docs so you don't rediscover conventions.
- Keep session context clean; use `/compact` when history grows long.
