# Federated Learning Lab

Hands-on notebooks and experiments exploring federated learning concepts, dataset partitioning, and simulation workflows using [Flower (`flwr`)](https://flower.ai/) and `flwr-datasets`.

## Repository Structure

```text
federated-learning-lab/
├── 00-basic-lessons/          # Introductory labs (datasets & partitioning)
├── 01-intermediate-lessons/   # Intermediate federated learning lessons
├── 02-advanced-lessons/       # Advanced federated learning lessons
├── example.env                # Environment variable template
├── justfile                   # Task runner recipes (lint, format, hooks)
├── pyproject.toml             # Project dependencies & Ruff configuration
└── .pre-commit-config.yaml    # Local pre-commit hooks (Ruff & mdformat)
```

## Prerequisites

- Python `>=3.15` (see `.python-version`)
- [uv](https://docs.astral.sh/uv/) for dependency and virtual environment management
- [just](https://github.com/casey/just) (optional, for shortcut commands)

## Getting Started

1. **Install dependencies:**

   ```powershell
   uv sync
   ```

2. **Configure environment variables (optional):**

   Copy `example.env` to `local.env` and set your Hugging Face token if you access gated or rate-limited datasets:

   ```powershell
   Copy-Item example.env local.env
   ```

   > `*.env` files (except `example.env`) are ignored by Git. Never commit `local.env` or secrets inside notebook outputs.

3. **Launch Jupyter in your browser:**

   ```powershell
   uv run jupyter lab
   ```

   Or for the classic Notebook interface:

   ```powershell
   uv run jupyter notebook
   ```

## Linting, Formatting & Pre-commit Hooks

This repository uses **Ruff** (Python & notebook code cells) and **nbQA + mdformat** (notebook Markdown cells & `.md` files), wired into local `pre-commit` hooks.

Install the Git pre-commit hook once:

```powershell
just hooks-install
```

Common commands:

| Command               | Action                                                        |
| :-------------------- | :------------------------------------------------------------ |
| `just`                | List all available recipes                                    |
| `just check`          | Run Ruff lint and format checks (code + notebook Markdown)    |
| `just fix`            | Auto-fix Ruff lint issues and format code & notebook Markdown |
| `just format-md-diff` | Preview notebook Markdown formatting changes                  |
| `just hooks-run`      | Run `pre-commit` across all tracked files                     |

*(Without `just`, you can run the underlying `uv run ...` commands listed in `justfile`.)*

## Contributing, Conduct & Security

- Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request.
- Participation is governed by our [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
- To report a security issue, please follow [SECURITY.md](SECURITY.md).

## License

This project is licensed under the [MIT License](LICENSE).
