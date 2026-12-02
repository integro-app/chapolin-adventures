#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT_BIN="${GODOT_BIN:-godot}"

if ! command -v "$GODOT_BIN" >/dev/null 2>&1; then
  echo "Godot CLI nao encontrado. Defina GODOT_BIN=/caminho/para/godot" >&2
  exit 2
fi

timeout 60s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/smoke_test.gd"
timeout 60s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/act_ii_regression_test.gd"
