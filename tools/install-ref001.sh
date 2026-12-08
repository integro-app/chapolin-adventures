#!/usr/bin/env bash
# Install REF001 into the same project used by the official Android sync.
set -euo pipefail
REPO_DIR="${CHAPOLIN_REPO_DIR:-$HOME/chapolin-adventures}"
DEST_DIR="${CHAPOLIN_GODOT_DIR:-$HOME/storage/shared/Documents/ChapolinAdventures}"
REMOTE="https://github.com/integro-app/chapolin-adventures.git"
if [[ ! -d "$HOME/storage/shared" ]]; then
  echo "Execute termux-setup-storage, conceda acesso e repita." >&2
  exit 1
fi
ZIP="${1:-}"
if [[ -z "$ZIP" ]]; then
  shopt -s nullglob
  for file in "$HOME/storage/downloads"/CA16-REFINED-001-LOTE1*.zip "$HOME/storage/shared/Download"/CA16-REFINED-001-LOTE1*.zip; do
    if [[ -f "$file" ]]; then ZIP="$file"; break; fi
  done
fi
if [[ ! -f "$ZIP" ]]; then
  echo "ERRO: baixe CA16-REFINED-001-LOTE1.zip na pasta Download." >&2
  exit 1
fi
WORK="$(mktemp -d)"
trap 'rm -rf -- "$WORK"' EXIT
unzip -tq "$ZIP"
unzip -oq "$ZIP" 'assets/chapolin/ca16_refined_001/*' -d "$WORK"
PACK="$WORK/assets/chapolin/ca16_refined_001"
(
  cd "$PACK"
  sha256sum -c <<'HASHES'
9c9e08b97371b40743c046c612b3164eef5ecd933b346dac0ef5f4399da4d135  idle.png
e10957b8a41981a971fa9cae0134cee607f157573b86b28531a4e60c288de7a1  crouch.png
227c6f882578ae18e642847451cd0944d54e74be9af22e0815758b8003f99eb0  crawl.png
HASHES
)
git -C "$REPO_DIR" fetch --no-tags "$REMOTE" main
git -C "$REPO_DIR" show FETCH_HEAD:tools/android-sync.sh > "$WORK/sync.sh"
CHAPOLIN_REPO_DIR="$REPO_DIR" CHAPOLIN_GODOT_DIR="$DEST_DIR" bash "$WORK/sync.sh"
TARGET="$DEST_DIR/assets/chapolin/ca16_refined_001"
mkdir -p "$TARGET"
for action in idle crouch crawl crouch_attack ledge ladder ladder_exit ladder_enter stairs_down; do
  test -s "$PACK/$action.png"
  cp "$PACK/$action.png" "$TARGET/$action.png"
  cmp -s "$PACK/$action.png" "$TARGET/$action.png"
  echo "REF001 OK: $action.png"
done
cp "$PACK/manifest.json" "$TARGET/manifest.json"
test -s "$DEST_DIR/project.godot"
grep -q 'load_png_from_buffer' "$DEST_DIR/scripts/hero_ca16_refined_001.gd"
printf '\nREF001 INSTALADO: 9/9 PNGs; 3/3 gameplay\n' >> "$DEST_DIR/CHAPOLIN_VERSAO.txt"
echo "REF001 INSTALADO: 9/9 PNGs; 3/3 gameplay"
echo "Abra EXATAMENTE: $DEST_DIR/project.godot"
echo "Feche e reabra o projeto no Godot. Indicador esperado: REF 001 3/3."
