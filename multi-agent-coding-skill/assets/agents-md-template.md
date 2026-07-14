# Project Agent Conventions

## Project Overview
- **Name**: 
- **Type**: (e.g., Next.js web app, Python API, mobile app)
- **Main language(s)**: 
- **Framework(s)**: 

## Tech Stack
- Frontend:
- Backend:
- Database:
- Auth:
- Styling:
- Testing:
- Build tool:

## Directory Structure
```
<add high-level structure>
```

## Build & Development Commands
```bash
# Install dependencies
npm install

# Run dev server
npm run dev

# Lint
npm run lint

# Type check
npm run type-check

# Run tests
npm test

# Build for production
npm run build
```

## Testing Standards
- Test framework:
- Minimum coverage expectations:
- Where to place tests:
- Mocking conventions:

## Coding Standards
- Naming conventions:
- File organization:
- Forbidden patterns:
- Preferred patterns:

## Security Rules
- No hardcoded secrets; use environment variables or the project's secret manager.
- No unparameterized SQL; use ORM/query builder.
- Validate all user inputs.
- Use principle of least privilege for API routes.
- Reject path traversal (`../`) in user-provided paths.
- Require explicit approval for destructive commands (`rm -rf`, `git reset --hard`, `DROP`, etc.).
- Do not read or modify `.env`, credential files, or SSH keys without approval.
- Verify URLs before fetching code or data from the internet.

## Performance Rules
- Avoid unnecessary re-renders.
- Prefer server-side data fetching where appropriate.
- Lazy load heavy components.

## Environment & Secrets
- Required env vars:
- How to obtain `.env`:

## Deployment
- Hosting platform:
- CI/CD pipeline:
- Branching strategy:

## Common Patterns
- Authentication flow:
- Error handling:
- Logging:

## Architecture Decisions
- See `docs/decisions/` for ADRs.

## Agent Instructions
- Always read this file first.
- For small tasks, use Single-Agent Professional Mode: read context, check impact, make minimal changes, verify thoroughly.
- Run lint, type-check, tests, and build before declaring done.
- Prefer targeted tests over full suite when possible.
- Update this file if architectural conventions change.
