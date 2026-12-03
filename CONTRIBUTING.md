# Contributing to Federated Learning Lab

Thank you for your interest in contributing to this project! Whether you are fixing a typo, improving a visualization, or adding a new lab notebook, your help is welcome.

## Development Setup

1. Fork and clone the repository.

2. Install dependencies with `uv`:

   ```powershell
   uv sync
   ```

3. Install the Git pre-commit hooks:

   ```powershell
   just hooks-install
   ```

   *(Or `uv run pre-commit install` if you do not have `just` installed.)*

## Code & Notebook Standards

- **Python & notebook code cells:** Linted and formatted with **Ruff** (configured in `pyproject.toml`).

- **Notebook Markdown cells & `.md` files:** Formatted with **mdformat** (via `nbqa` for `.ipynb` files).

- Before committing or opening a pull request, run:

  ```powershell
  just check
  ```

  To automatically apply lint fixes and formatting:

  ```powershell
  just fix
  ```

## Notebook Guidelines

- Place lessons in the appropriate directory (`00-basic-lessons/`, `01-intermediate-lessons/`, or `02-advanced-lessons/`).
- Re-run modified notebooks top-to-bottom so outputs match the latest code.
- Keep plots and tables readable (e.g., avoid overlapping legends or clipped labels).
- Never commit API keys, tokens (`HF_TOKEN`), `local.env`, or large raw dataset caches.

## Submitting a Pull Request

1. Create a descriptive feature branch from `main` (e.g., `docs/add-lab-02` or `fix/heatmap-layout`).
2. Keep changes focused and small where possible.
3. Verify `just check` passes cleanly.
4. Open a pull request describing what changed and why.

By contributing, you agree that your contributions will be licensed under the [MIT License](LICENSE).
