#!/usr/bin/env bash
# Run inside the Termux checkout. Keep the local branch and game saves intact.
set -euo pipefail
rev=$(git rev-parse --verify "${1:-FETCH_HEAD}^{commit}")
dest="$HOME/storage/shared/Documents/ChapolinAdventures"
if [[ ! -f "$dest/scenes/main.tscn" ]] || ! grep -Fq 'Chapolin Adventures' "$dest/project.godot"; then
    echo "Projeto não encontrado em $dest. Nada alterado." >&2
    exit 1
fi
work=$(mktemp -d "$HOME/.f05.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
mkdir -p "$work/content"
paths=(assets/art/f05 assets/art/f04 assets/art/f03 assets/chapolin assets/chapolin_idle.png assets/hud assets/art/items assets/enemies/tripa_seca assets/cast scripts)
git archive "$rev" -- "${paths[@]}" | tar -xf - -C "$work/content"
git ls-tree -r -z "$rev" -- "${paths[@]}" > "$work/tree"
declare -a changed=() applied=()
motion=0; actions=0; art=0; twins=0; theatre=0
while IFS= read -r -d '' entry; do
    rel=${entry#*$'\t'}
    oid=${entry%%$'\t'*}
    src="$work/content/$rel"
    if [[ ! -s "$src" || -L "$src" || "$(git hash-object --no-filters "$src")" != "${oid##* }" ]]; then
        echo "Origem inválida em $rel" >&2
        exit 1
    fi
    case "$rel" in
        assets/art/f05/*.png) art=$((art+1));;
        assets/art/f04/*.png) twins=$((twins+1));;
        assets/art/f03/ca16/*.png) actions=$((actions+1));;
        assets/art/f03/*.png) theatre=$((theatre+1));;
        assets/chapolin/hero_rebuild_00[45679]/*.png|assets/chapolin/hero_rebuild_011/*.png) motion=$((motion+1));;
    esac
    if ! cmp -s "$src" "$dest/$rel"; then changed+=("$rel"); fi
done < "$work/tree"
[[ $art -eq 13 && $twins -ge 12 && $theatre -ge 32 && $motion -ge 6 && $actions -ge 7 ]] || { echo "Pacote incompleto. Nada alterado." >&2; exit 1; }
for asset in andaimes bairro casa ceu fios fundacoes interior lajes mecanismos obra paredes subsolo travessia; do
    [[ -s "$work/content/assets/art/f05/$asset.png" ]] || { echo "Imagem ausente em $asset" >&2; exit 1; }
done
for script in stage_f05 f05_construction_art main stage_selector stage_runtime; do
    [[ -s "$work/content/scripts/$script.gd" ]] || { echo "Script ausente em $script" >&2; exit 1; }
done
marker=CHAPOLIN_VERSAO.txt
printf 'Chapolin Adventures | GitHub main\nCommit: %s\nProjeto Godot: %s/project.godot\nAtualização parcial F05 | scripts, F03 a F05, herói, itens e HUD\n' "$rev" "$(cd "$dest" && pwd -P)" > "$work/content/$marker"
if ! cmp -s "$dest/$marker" "$work/content/$marker"; then changed+=("$marker"); fi
if ((${#changed[@]})); then
    backup=$(mktemp -d "$HOME/Backup_F05_$(date +%Y%m%d_%H%M%S)_XXXXXX")
    echo "Backup em $backup"
    for rel in "${changed[@]}"; do
        [[ ! -L "$dest/$rel" && ! -d "$dest/$rel" ]] || { echo "Destino inesperado em $rel" >&2; exit 1; }
        if [[ -f "$dest/$rel" ]]; then
            mkdir -p "$backup/$(dirname "$rel")"
            cp "$dest/$rel" "$backup/$rel"
            cmp "$dest/$rel" "$backup/$rel"
        fi
    done
    rollback() {
        trap - ERR INT TERM
        set +e
        for rel in "${applied[@]}"; do
            if [[ -f "$backup/$rel" ]]; then cp "$backup/$rel" "$dest/$rel"; else rm -f -- "$dest/$rel"; fi
        done
        echo "Atualização interrompida. Confira o backup em $backup." >&2
        exit 1
    }
    trap rollback ERR INT TERM
    for rel in "${changed[@]}"; do
        mkdir -p "$dest/$(dirname "$rel")"
        applied+=("$rel")
        cp "$work/content/$rel" "$dest/$rel"
        cmp "$work/content/$rel" "$dest/$rel"
    done
    trap - ERR INT TERM
fi
echo "F05 OK | ${rev:0:12} | ARTE $art/13 | CA16 $motion/6 | AÇÕES $actions/7"
echo "Abra Documents/ChapolinAdventures/project.godot e selecione Mundo 01, Fase 05."
