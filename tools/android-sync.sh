#!/usr/bin/env bash
# Instalador reproduzivel para o Godot Android: sempre usa a main oficial.
# Requer Termux: pkg install git rsync tar; termux-setup-storage.
set -euo pipefail

REPO_DIR="${CHAPOLIN_REPO_DIR:-$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)}"
DEST_DIR="${CHAPOLIN_GODOT_DIR:-$HOME/storage/shared/Documents/ChapolinAdventures}"
OFFICIAL_REMOTE="https://github.com/integro-app/chapolin-adventures.git"

if [[ ! -d "$HOME/storage/shared" ]]; then
  echo "Acesso ao armazenamento nao configurado. Execute termux-setup-storage" >&2
  exit 1
fi
if [[ ! -d "$REPO_DIR/.git" ]]; then
  echo "Repositorio local nao encontrado: $REPO_DIR" >&2
  exit 1
fi
for binary in git rsync tar mktemp cmp dd; do
  if ! command -v "$binary" >/dev/null 2>&1; then
    echo "Falta o comando $binary. Execute: pkg install git rsync tar" >&2
    exit 1
  fi
done

echo "Chapolin Adventures: obtendo a branch MAIN oficial..."
# Nao depende da branch que ficou aberta no Termux e nao altera
# edicoes locais ou commits do repositorio de trabalho do usuario.
git -C "$REPO_DIR" fetch --no-tags "$OFFICIAL_REMOTE" main
REVISION="$(git -C "$REPO_DIR" rev-parse --verify FETCH_HEAD)"
SHORT_REV="${REVISION:0:12}"

TEMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TEMP_DIR"' EXIT
git -C "$REPO_DIR" archive --format=tar "$REVISION" | tar -xf - -C "$TEMP_DIR"
printf 'Chapolin Adventures | GitHub main\nCommit: %s\nProjeto Godot: %s/project.godot\n' "$REVISION" "$DEST_DIR" > "$TEMP_DIR/CHAPOLIN_VERSAO.txt"

mkdir -p "$DEST_DIR"
# --checksum evita ignorar codigo novo por timestamps identicos.
# Nunca leva .git nem apaga o user:// do Android.
# Preserva .godot, exceto se for solicitada reimportacao.
rsync -rc --delete --exclude='/.godot/' "$TEMP_DIR/" "$DEST_DIR/"
if [[ "${CHAPOLIN_REIMPORT:-0}" == "1" ]]; then
  echo "Limpando somente o cache gerado pelo Godot para reimportacao..."
  rm -rf -- "$DEST_DIR/.godot"
fi

# Checa o conteudo que foi de fato copiado para o Android.
if ! cmp -s "$TEMP_DIR/scripts/main.gd" "$DEST_DIR/scripts/main.gd"; then
  echo "ERRO: scripts/main.gd divergiu na pasta do Godot." >&2
  exit 1
fi
for asset in hud_controls.webp hud_icons.webp; do
  if [[ ! -s "$DEST_DIR/assets/hud/v3/$asset" ]]; then
    echo "ERRO: controle legado de habilidade nao copiado: $asset" >&2
    exit 1
  fi
done
for asset in hud_bar_clean.webp hud_status_icons.webp; do
  if [[ ! -s "$DEST_DIR/assets/hud/v4/$asset" ]]; then
    echo "ERRO: arte limpa da HUD v4 nao foi copiada: $asset" >&2
    exit 1
  fi
done
TRIPA_ASSET="$DEST_DIR/assets/enemies/tripa_seca/idle.webp"
if [[ ! -s "$TRIPA_ASSET" ]]; then
  echo "ERRO: assets/enemies/tripa_seca/idle.webp nao foi copiado para o projeto Godot." >&2
  exit 1
fi
TRIPA_RIFF="$(dd if="$TRIPA_ASSET" bs=1 count=4 status=none)"
TRIPA_WEBP="$(dd if="$TRIPA_ASSET" bs=1 skip=8 count=4 status=none)"
if [[ "$TRIPA_RIFF" != "RIFF" || "$TRIPA_WEBP" != "WEBP" ]]; then
  echo "ERRO: assets/enemies/tripa_seca/idle.webp existe, mas nao e um WebP valido." >&2
  exit 1
fi
echo "Tripa Seca oficial validado: WebP lossless copiado para o Android."

COMBAT_ASSET="$DEST_DIR/assets/chapolin/combat.webp"
if [[ ! -s "$COMBAT_ASSET" ]]; then
  echo "ERRO: atlas de combate do Chapolin nao foi copiado para o projeto Godot." >&2
  exit 1
fi
COMBAT_RIFF="$(dd if="$COMBAT_ASSET" bs=1 count=4 status=none)"
COMBAT_WEBP="$(dd if="$COMBAT_ASSET" bs=1 skip=8 count=4 status=none)"
if [[ "$COMBAT_RIFF" != "RIFF" || "$COMBAT_WEBP" != "WEBP" ]]; then
  echo "ERRO: assets/chapolin/combat.webp nao e um WebP valido." >&2
  exit 1
fi
echo "Combo do Chapolin validado: atlas WebP de combate copiado para o Android."

echo
echo "STATUS DE PRODUCAO DE SPRITES:"
required_optional=(
  "assets/chapolin/crouch.webp"
  "assets/chapolin/push.webp"
  "assets/chapolin/rope.webp"
  "assets/chapolin/ledge.webp"
  "assets/chapolin/ledge_climb.webp"
  "assets/chapolin/hurt.webp"
  "assets/chapolin/death.webp"
  "assets/enemies/tripa_seca/walk.webp"
  "assets/enemies/tripa_seca/alert.webp"
  "assets/enemies/tripa_seca/attack.webp"
  "assets/enemies/tripa_seca/hurt.webp"
  "assets/enemies/tripa_seca/stun.webp"
  "assets/enemies/tripa_seca/death.webp"
)
missing_count=0
for rel in "${required_optional[@]}"; do
  if [[ -s "$DEST_DIR/$rel" ]]; then
    echo "  OK       $rel"
  else
    echo "  PENDENTE $rel"
    missing_count=$((missing_count + 1))
  fi
done
if [[ "$missing_count" -gt 0 ]]; then
  echo "ANIMACOES AINDA PENDENTES: $missing_count"
else
  echo "TODAS AS ANIMACOES PRINCIPAIS ESTAO PRESENTES."
fi
# Impede que a barra v3 gravada com coracoes falsos fique no projeto instalado.
if [[ -e "$DEST_DIR/assets/hud/v3/hud_bar.webp" ]]; then
  echo "ERRO: arquivo de barra v3 antigo ainda existe no projeto Godot." >&2
  exit 1
fi

echo
echo "SINCRONIZACAO CONFIRMADA: commit $SHORT_REV"
echo "Versao registrada em: $DEST_DIR/CHAPOLIN_VERSAO.txt"
echo "IMPORTANTE: feche e reabra o editor Godot Android."
echo "Abra ESTE projeto: $DEST_DIR/project.godot"
echo "Se o editor mostrar uma copia antiga, remova-a apenas da lista de projetos"
echo "e importe o caminho acima (nao apague os arquivos)."
