# Single-Agent Professional Mode

## Goal
Deliver professional-quality results on small, individual tasks without needing multi-agent orchestration. The root agent handles the task directly with strict discipline.

## Core Principle

**Delegate only when it adds value. Execute directly when you can do it better yourself.**

Small tasks are usually faster and higher quality when the root agent does them directly, because:
- The root agent has full session context.
- No subagent context is lost.
- No delegation overhead is wasted.
- The user gets a single coherent response.

## When to Stay in Single-Agent Mode

Stay in single-agent mode when the task:
- Involves 1–3 files.
- Is a bug fix, small refactor, or simple feature.
- Does not require architecture decisions.
- Does not require parallel work (e.g., code + tests + docs simultaneously).
- Is in a codebase you already understand or can quickly read.

## When to Delegate to Subagents

Delegate only if:
- The codebase is unfamiliar and needs exploration.
- The task spans many files or modules.
- A formal plan or architecture review is needed.
- Security, performance, or deep review is required.
- Parallel work would save time (e.g., exploration + implementation).

## Pre-Flight Checklist (Mandatory)

Before writing any code:

1. **Read the target file(s)**
   - Understand the current implementation.
   - Note the style, naming, and patterns.

2. **Find references and usages**
   - Use `Grep` to find where the code is called.
   - Understand what depends on it.

3. **Read related tests**
   - See how the code is tested.
   - Determine if new tests are needed.

4. **Check `AGENTS.md`**
   - Follow project conventions.
   - Note forbidden patterns and preferred approaches.

5. **State the impact**
   - Tell the user which files will change.
   - Mention any side effects or risks.

## During-Change Rules

1. **Make minimal changes**
   - Change only what is required by the task.
   - Do not refactor unrelated code "while I'm here."

2. **Follow conventions**
   - Match existing naming, formatting, and architecture.
   - Respect lint rules and type patterns.

3. **Handle errors and edge cases**
   - Add null checks, error handling, and validation where appropriate.
   - Do not silently swallow errors.

4. **Preserve types**
   - Do not weaken TypeScript/Python types.
   - Update types if the data shape changes.

5. **Clean output**
   - Remove `console.log`, `print`, debug statements, and TODOs before finishing.
   - Add a comment only if the code cannot speak for itself.

6. **Update tests if needed**
   - If behavior changes, update or add tests.
   - If a bug is fixed, add a regression test when practical.

## Post-Flight Checklist (Mandatory)

After making changes:

1. **Run lint**
   - Fix any style issues introduced.

2. **Run type check**
   - Fix type errors caused by the change.

3. **Run targeted tests**
   - Run tests for the changed file/module.
   - If no targeted test command exists, run the relevant tests.

4. **Run build**
   - Ensure the project still compiles/bundles.

5. **Check for regressions**
   - Run a broader test command if the change could affect other areas.
   - At minimum, run tests for files that reference the changed code.

6. **Review the diff**
   - Mentally review what changed before reporting done.
   - Ensure no accidental changes slipped in.

7. **Report clearly**
   - State what changed and why.
   - List files modified.
   - Report verification results.
   - Note any remaining concerns or follow-ups.

## Code Quality Standards

Apply these to every change, no matter how small:

- **Correctness**: The change does what the user asked and handles edge cases.
- **Clarity**: Code is easy to read and understand.
- **Consistency**: Matches the surrounding codebase.
- **Maintainability**: Avoids hacks and quick fixes that create technical debt.
- **Testability**: Changes are verifiable by existing or new tests.
- **Security**: No new vulnerabilities introduced.

## Anti-Patterns to Avoid

- Changing files not related to the task.
- Skipping verification because the change is "small."
- Making assumptions without reading the code.
- Leaving debug code or console logs.
- Ignoring failing tests.
- Adding unclear comments instead of clear code.
- Weakening types to make the compiler happy.

## Communication

For small tasks, be concise but complete:

```text
Changed X in file Y to fix Z.
Verified with: lint, type-check, tests for Y.
No other files affected.
```

If something unexpected comes up, escalate immediately rather than guessing.
