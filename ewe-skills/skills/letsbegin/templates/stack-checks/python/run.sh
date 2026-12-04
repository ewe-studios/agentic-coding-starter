#!/usr/bin/env bash
# Run the Python stack checks for one package.
# Usage: run.sh [package-directory]
set -euo pipefail

dir="${1:-.}"
cd "$dir"

echo "== python3 -m pytest -q"
python3 -m pytest -q

if python3 -m ruff --version >/dev/null 2>&1; then
  echo "== python3 -m ruff check ."
  python3 -m ruff check .
else
  echo "SKIP: ruff is not installed"
fi

if python3 -m mypy --version >/dev/null 2>&1; then
  echo "== python3 -m mypy ."
  python3 -m mypy .
else
  echo "SKIP: mypy is not installed"
fi
