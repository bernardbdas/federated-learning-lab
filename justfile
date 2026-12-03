set windows-shell := ["powershell.exe", "-NoLogo", "-Command"]

# Show available recipes
default:
    @just --list

# Run Ruff linter
lint:
    uv run ruff check .

# Run Ruff linter with auto-fixes
lint-fix:
    uv run ruff check --fix .

# Format code and notebook Markdown cells
format:
    uv run ruff format .
    uv run nbqa mdformat . --nbqa-md --number

# Preview notebook Markdown formatting diff without modifying files
format-md-diff:
    uv run nbqa mdformat . --nbqa-md --number --nbqa-diff

# Check formatting without modifying files
format-check:
    uv run ruff format --check .
    uv run nbqa mdformat . --nbqa-md --number --nbqa-diff

# Run lint and format checks (CI-style)
check: lint format-check

# Auto-fix lint issues and format all files
fix: lint-fix format

# Install git pre-commit hooks
hooks-install:
    uv run pre-commit install

# Run pre-commit hooks on all tracked files
hooks-run:
    uv run pre-commit run --all-files
