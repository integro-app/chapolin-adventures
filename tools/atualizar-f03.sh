#!/usr/bin/env bash
# Run from the Termux Git checkout. No checkout/reset, deletion or save changes.
set -euo pipefail
rev=$(git rev-parse --verify "${1:-FETCH_HEAD}^{commit}")
dest="$HOME/storage/shared/Documents/ChapolinAdventures"
if [[ ! -f "$dest/project.godot" ]] || ! grep -Fq 'Chapolin Adventures' "$dest/project.godot"; then
    echo "Projeto não encontrado em $dest. Nenhuma alteração." >&2
    exit 1
fi
work=$(mktemp -d "$HOME/.f03.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
mkdir -p "$work/content"
paths=(scripts assets/art/f03 assets/chapolin assets/chapolin_idle.png assets/hud assets/art/items assets/enemies/tripa_seca assets/cast)
git archive "$rev" -- "${paths[@]}" | tar -xf - -C "$work/content"
git ls-tree -r -z --name-only "$rev" -- "${paths[@]}" > "$work/files"
# Check each source against its Git blob and protect local extras before writing.
art=0; motion=0; actions=0
while IFS= read -r -d '' rel; do
    src="$work/content/$rel"
    [[ -s "$src" && ! -L "$src" && "$(git hash-object --no-filters "$src")" == "$(git rev-parse "$rev:$rel")" ]] || { echo "Origem inválida: $rel" >&2; exit 1; }
    case "$rel" in
        assets/art/f03/ca16/*.png) actions=$((actions+1));;
        assets/art/f03/*.png) art=$((art+1));;
        assets/chapolin/hero_rebuild_00[45679]/*.png|assets/chapolin/hero_rebuild_011/*.png) motion=$((motion+1));;
    esac
done < "$work/files"
[[ $art -ge 32 && $motion -ge 6 && $actions -ge 7 ]] || { echo "Pacote incompleto. Nada alterado." >&2; exit 1; }
backup=$(mktemp -d "$HOME/Backup_F03_$(date +%Y%m%d_%H%M%S)_XXXXXX")
echo "Backup: $backup"
while IFS= read -r -d '' rel; do
    if [[ -f "$dest/$rel" ]] && ! cmp -s "$work/content/$rel" "$dest/$rel"; then
        mkdir -p "$backup/$(dirname "$rel")"
        cp "$dest/$rel" "$backup/$rel"
    fi
done < "$work/files"
if [[ -f "$dest/CHAPOLIN_VERSAO.txt" ]]; then
    cp "$dest/CHAPOLIN_VERSAO.txt" "$backup/"
fi
# Only paths in the package are touched. No rsync --delete and no import cache purge.
while IFS= read -r -d '' rel; do
    src="$work/content/$rel"
    if ! cmp -s "$src" "$dest/$rel"; then
        mkdir -p "$dest/$(dirname "$rel")"
        cp "$src" "$dest/$rel"
    fi
    cmp -s "$src" "$dest/$rel" || { echo "Falha na cópia: $rel" >&2; exit 1; }
done < "$work/files"
printf 'Chapolin Adventures | GitHub main\nCommit: %s\nProjeto Godot: %s/project.godot\nAtualização parcial F03 | scripts, cenário, herói e HUD\n' "$rev" "$(cd "$dest" && pwd -P)" > "$dest/CHAPOLIN_VERSAO.txt"
echo "F03 OK | ${rev:0:12} | ARTE $art/32 | CA16 $motion/6 | AÇÕES $actions/7"
