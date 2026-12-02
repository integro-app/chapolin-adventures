#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT_BIN="${GODOT_BIN:-godot}"

if ! command -v "$GODOT_BIN" >/dev/null 2>&1; then
  echo "Godot CLI nao encontrado. Defina GODOT_BIN=/caminho/para/godot" >&2
  exit 2
fi

if command -v timeout >/dev/null 2>&1; then
  timeout 60s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/asset_decode_test.gd"
  timeout 60s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/smoke_test.gd"
  timeout 30s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/hazard_render_test.gd"
  timeout 60s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/act_ii_render_test.gd"
else
  "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/smoke_test.gd"
  echo "Instale timeout para executar o teste de desenho com protecao contra travamento."
fi
