#!/usr/bin/env bash
# REF001 v2: use one explicit project; select verified ZIP, verify again after sync.
set -euo pipefail
REPO_DIR="${CHAPOLIN_REPO_DIR:-$HOME/chapolin-adventures}"
DEST_DIR="${CHAPOLIN_GODOT_DIR:-$HOME/storage/shared/Documents/ChapolinAdventures}"
REMOTE="https://github.com/integro-app/chapolin-adventures.git"
if [[ ! -d "$HOME/storage/shared" ]]; then
  echo "Execute termux-setup-storage, permita o acesso e repita." >&2; exit 1
fi
WORK="$(mktemp -d)"
trap 'rm -rf -- "$WORK"' EXIT
cat > "$WORK/hashes.txt" <<'HASHES'
9c9e08b97371b40743c046c612b3164eef5ecd933b346dac0ef5f4399da4d135  idle.png
e10957b8a41981a971fa9cae0134cee607f157573b86b28531a4e60c288de7a1  crouch.png
227c6f882578ae18e642847451cd0944d54e74be9af22e0815758b8003f99eb0  crawl.png
c7eca1de2423502317e33a74a47e63497c61370d0daa870f3fe576b90377c21b  crouch_attack.png
537761cef2c9b9f8f271308fce14d708151f9e81e5475b1157d8909c662afdac  ledge.png
2ef1560cf235d9c26c2acdb6c23bf06a2e357c103a5171e7d407eb28a99c580d  ladder.png
70e4c9a99653835de6da6d2472572497fa833eddd06c37d2d3772238064e9627  ladder_exit.png
e76303ba8479df992ea9aa6e955ce4184b5c19ef347474962562d818a8288ff7  ladder_enter.png
a12aef607d91a4b489231312a91da36607a4ac4dfaee7374a80ffd0807a314af  stairs_down.png
HASHES
shopt -s nullglob
if [[ $# -gt 0 ]]; then
  candidates=("$1")
else
  candidates=("$HOME/storage/downloads"/CA16-REFINED-001-LOTE1*.zip "$HOME/storage/shared/Download"/CA16-REFINED-001-LOTE1*.zip)
fi
ZIP=""
for candidate in "${candidates[@]}"; do
  [[ -f "$candidate" ]] || continue
  mkdir -p "$WORK/candidate"
  if unzip -tq "$candidate" >/dev/null 2>&1 && unzip -oq "$candidate" 'assets/chapolin/ca16_refined_001/*' -d "$WORK/candidate" && (cd "$WORK/candidate/assets/chapolin/ca16_refined_001" && sha256sum -c "$WORK/hashes.txt" >/dev/null 2>&1); then
    ZIP="$candidate"; break
  fi
  echo "ZIP ignorado: $candidate (incompleto ou diferente da versao aprovada)"
  rm -rf -- "$WORK/candidate"
done
if [[ -z "$ZIP" ]]; then
  echo "ERRO: nenhum ZIP REF001 valido. Baixe novamente CA16-REFINED-001-LOTE1.zip." >&2; exit 1
fi
PACK="$WORK/candidate/assets/chapolin/ca16_refined_001"
echo "ZIP validado: $ZIP"
echo "PROJETO OFICIAL: $DEST_DIR"
echo "Outras pastas de projeto nao serao modificadas."
if [[ ! -d "$REPO_DIR/.git" ]]; then
  git clone "$REMOTE" "$REPO_DIR"
fi
git -C "$REPO_DIR" fetch --no-tags "$REMOTE" main
git -C "$REPO_DIR" show FETCH_HEAD:tools/android-sync.sh > "$WORK/sync.sh"
# Archive the current project, including locally installed legacy assets.
BACKUP_ROOT="$HOME/storage/shared/Documents/ChapolinBackups"
mkdir -p "$BACKUP_ROOT"
if [[ -s "$DEST_DIR/project.godot" ]]; then
  BACKUP="$BACKUP_ROOT/ChapolinAdventures-antes-ref-only-$(date +%Y%m%d-%H%M%S)-$.tar.gz"
  tar --exclude='./.godot' --exclude='./.git' -czf "$BACKUP.tmp" -C "$DEST_DIR" .
  tar -tzf "$BACKUP.tmp" >/dev/null
  mv "$BACKUP.tmp" "$BACKUP"
  echo "BACKUP LOCAL OK: $BACKUP"
fi
TARGET="$DEST_DIR/assets/chapolin/ca16_refined_001"
mkdir -p "$TARGET"
for action in idle crouch crawl crouch_attack ledge ladder ladder_exit ladder_enter stairs_down; do
  cp "$PACK/$action.png" "$TARGET/$action.png"
done
cp "$PACK/manifest.json" "$TARGET/manifest.json"
CHAPOLIN_REPO_DIR="$REPO_DIR" CHAPOLIN_GODOT_DIR="$DEST_DIR" bash "$WORK/sync.sh"
test -s "$DEST_DIR/project.godot"
grep -q 'load_png_from_buffer' "$DEST_DIR/scripts/hero_ca16_refined_001.gd"
grep -q 'hero_refined.draw_local' "$DEST_DIR/scripts/main.gd"
grep -q 'Refined001.load_atlas' "$DEST_DIR/scripts/animation_lab_001.gd"
echo "Conferindo os 9 arquivos DEPOIS da sincronizacao:"
(cd "$TARGET" && sha256sum -c "$WORK/hashes.txt")
printf 'REF ONLY\n' > "$TARGET/only.txt"
printf '\nREF ONLY: 9/9 PNGs verificados no disco; modo de teste exclusivo.\n' >> "$DEST_DIR/CHAPOLIN_VERSAO.txt"
echo "REF001: 9/9 PNGs verificados no disco."
echo "Abra EXATAMENTE: $DEST_DIR/project.godot"
echo "Na tela inicial: REF ONLY 9/9 | MENU."
echo "Estados sem atlas refinado mostram POSE FIXA; sem sprites antigos no render do heroi."
echo "Para voltar ao modo anterior, remova apenas $TARGET/only.txt e reinicie o jogo."
echo "Validacao de carregamento e aparencia depende do Godot."
