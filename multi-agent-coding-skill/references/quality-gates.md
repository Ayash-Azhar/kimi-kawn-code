# Mandatory Quality Gates

Every coding task must pass these gates before completion. If a project lacks a script, state the closest equivalent you ran and why.

## 1. Lint
- **Command**: `npm run lint` (or `pnpm lint`, `yarn lint`, `ruff check .`, etc.)
- **Purpose**: Catch style issues and common mistakes.
- **On failure**:
  1. Read the lint output.
  2. Fix the reported issues.
  3. Rerun lint.
  4. If it fails 3 times, log the failure and ask the user.

## 2. Type Check
- **Command**: `npm run type-check` (or `tsc --noEmit`, `mypy`, etc.)
- **Purpose**: Catch type errors.
- **On failure**:
  1. Read the type errors.
  2. Fix root causes (do not suppress without a good reason).
  3. Rerun type check.
  4. If it fails 3 times, log the failure and ask the user.

## 3. Tests
- **Command**: `npm test` or targeted test command.
- **Purpose**: Verify behavior.
- **On failure**:
  1. Read test output and identify failing tests.
  2. Debug and fix.
  3. Rerun affected tests.
  4. If tests fail 3 times, log the failure and escalate to user.

## 4. Build
- **Command**: `npm run build` (or equivalent).
- **Purpose**: Ensure the project compiles/bundles.
- **On failure**:
  1. Read build errors.
  2. Fix build errors.
  3. Rerun build.
  4. If build fails 3 times, log the failure and ask the user.

## 5. Security Scan
- **Command**: `npm audit` (or project-specific scanner).
- **Purpose**: Catch known vulnerabilities.
- **On failure**:
  1. Evaluate whether the vulnerability is in production dependencies.
  2. Fix if possible, or document and ask user if it requires major changes.
  3. If the scan itself fails 3 times, log the failure and proceed with user guidance.

## When to Skip
Only skip a gate if:
- The project genuinely lacks the tooling (state this explicitly).
- The change is purely documentation.
- The user explicitly overrides.

Always report which gates passed and which were skipped.
