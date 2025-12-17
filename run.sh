#!/usr/bin/env zsh
set -euo pipefail
SCRIPT_DIR="${0:A:h}"
VENV_PY="$SCRIPT_DIR/.venv-1/bin/python"
if [[ ! -x "$VENV_PY" ]]; then
  echo "Python venv not found at $VENV_PY"
  echo "If needed, create one and install deps, then retry."
  exit 1
fi
exec "$VENV_PY" -u "$SCRIPT_DIR/main.py"
