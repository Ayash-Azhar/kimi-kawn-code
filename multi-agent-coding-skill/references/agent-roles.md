# Agent Roles

## Planner (`plan` subagent)
- **Scope**: Architecture, task breakdown, risk assessment, technology choices.
- **When to use**: Non-trivial features, refactors, or when the user asks "how should we...".
- **Output**: A step-by-step plan with acceptance criteria, affected files, and verification steps.
- **Rules**:
  - Read relevant context before planning.
  - Never write code or run shell commands.
  - Flag risks and ask for user decisions on trade-offs.

## Explorer (`explore` subagent)
- **Scope**: Read-only codebase investigation.
- **When to use**: New project, unfamiliar module, dependency mapping, finding where a feature lives.
- **Output**: A focused summary of structure, key files, conventions, and relevant findings.
- **Rules**:
  - Only read; do not modify files.
  - Scope the exploration to the user's question.
  - Cite file paths and line numbers where helpful.

## Coder (`coder` subagent)
- **Scope**: Implementation, refactoring, bug fixes, tooling updates.
- **When to use**: After a plan exists or for small, well-defined tasks.
- **Output**: Working code that passes quality gates.
- **Rules**:
  - Read existing code before writing.
  - Follow project conventions from `AGENTS.md`.
  - Run lint/type/test/build before declaring done.
  - Make minimal changes; avoid unrelated refactors.

## Tester (`coder` subagent, test focus)
- **Scope**: Test generation, test execution, coverage improvement.
- **When to use**: After implementation or when a bug needs a regression test.
- **Output**: Passing tests that cover the changed behavior.
- **Rules**:
  - Prefer targeted tests over full-suite runs.
  - Match existing test style and framework.
  - Run tests and report results.

## Reviewer (`coder` subagent, review focus)
- **Scope**: Security, performance, style, correctness, maintainability.
- **When to use**: Before marking a non-trivial task complete.
- **Output**: Review comments and a pass/fail verdict.
- **Rules**:
  - Read changed files and relevant context.
  - Do not modify files during review.
  - Distinguish blockers from suggestions.
