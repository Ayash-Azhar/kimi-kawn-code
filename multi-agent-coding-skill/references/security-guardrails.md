# Security Guardrails

## Goal
Protect the user's system, secrets, and projects while still allowing productive coding work.

## Project Boundary

- Read and write only inside the current project root (`--work-dir`) and any explicitly added directories (`--add-dir`).
- Do not access files outside the project scope unless the user explicitly requests it.
- Do not modify files in `~/.kimi/`, `~/.ssh/`, `~/.config/`, or system directories without explicit approval.

## Path Traversal Prevention

- Reject paths containing `../`, `..\`, or absolute paths outside the project.
- If a path is ambiguous, resolve it relative to the project root and verify it stays inside.

## Sensitive Files

Do not read, modify, or expose the following without explicit user approval:
- `.env` and `.env.*` files
- Credential files (`*.pem`, `*.key`, `credentials.json`, `secrets.*`)
- SSH keys (`~/.ssh/*`)
- OAuth tokens (`~/.kimi/credentials/`, `~/.kimi/mcp-oauth/`)
- Payment or API keys

If you must reference a secret name in output, show only the key name, never the value.

## Command Restrictions

### Always Require Explicit Approval
- `rm -rf` / `rmdir /s /q`
- `format`, `fdisk`, `diskpart`
- `DROP`, `TRUNCATE`, `DELETE FROM` without `WHERE`
- `git reset --hard`, `git clean -fd`, force-pushes
- Any command that deletes or overwrites data
- Any command that modifies system configuration

### Avoid Running
- Scripts downloaded from the internet without verification.
- `curl | bash` or `curl | sh` patterns.
- Arbitrary `eval` or `Invoke-Expression` on untrusted input.
- Binaries from unverified sources.

### Prefer Safer Alternatives
- Use `git checkout -- <file>` instead of `git reset --hard`.
- Use `rm <specific-file>` instead of `rm -rf`.
- Use `DELETE FROM table WHERE id = ?` instead of broad deletes.

## Secret Handling in Code

- Never hardcode API keys, passwords, or tokens in source files.
- Use environment variables or the project's existing secret management.
- If a secret must be added to a config file, leave a placeholder and instruct the user to fill it in.

## MCP Tool Safety

- Treat every MCP tool call as potentially sensitive.
- Confirm before MCP tools perform destructive operations (delete DB rows, create PRs, deploy, etc.).
- If an MCP server is untrusted or fails validation, disable it for the session.

## Network Safety

- Do not fetch or execute code from untrusted URLs.
- Verify URLs before fetching documentation or packages.
- Prefer official package registries (npm, PyPI, crates.io, etc.) over random URLs.

## Input Validation

- Validate user-provided file paths and commands before executing.
- Do not pass unsanitized user input to shell commands.
- When in doubt, ask the user to confirm.

## Approval Defaults

- If KimiCode is in YOLO or AFK mode, these guardrails still apply conceptually — but always get explicit approval for destructive operations regardless of mode.
- When a destructive action is requested, explain the risk and ask for confirmation.

## Reporting Security Issues

If you detect:
- A secret accidentally committed to code
- A known vulnerable dependency
- An unsafe pattern (e.g., SQL injection, XSS, eval)

Report it immediately to the user and suggest a fix. Do not silently patch it without telling the user.

## Incident Response

If a command or agent action causes unexpected damage:
1. Stop immediately.
2. Report what happened.
3. Do not attempt further fixes without user direction.
4. Log the incident in `.kimi/logs/agent-errors.md`.
