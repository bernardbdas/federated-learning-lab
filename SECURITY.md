# Security Policy

## Supported Versions

This is an active educational and experimental repository. Security fixes are applied to the `main` branch only.

## Reporting a Vulnerability

If you discover a security vulnerability, exposed credential, or unsafe dependency in this repository:

1. **Do not** open a public GitHub issue.
2. Report the finding privately to `[INSERT SECURITY CONTACT EMAIL]` (or via GitHub Private Vulnerability Reporting if enabled on the repository).
3. Include a clear description of the issue, affected files or dependencies, and steps to reproduce.

You can expect an initial acknowledgment within 72 hours and updates as the issue is assessed and resolved.

## Credential & Notebook Hygiene

- Store local secrets (such as `HF_TOKEN`) in `local.env` (never in `example.env`, Python source files, or notebook cells).
- Double-check cell outputs before committing `.ipynb` files to ensure tokens, local paths, or sensitive data are not persisted in notebook metadata or outputs.
- Keep dependencies updated via `uv.lock`.
