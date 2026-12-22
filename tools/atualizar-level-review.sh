#!/usr/bin/env bash
# Instala a revisão de gameplay F02–F09 e dependências no Godot Android, preservando saves, versões locais de áudio e histórico Git.
set -euo pipefail

fail() { printf '%s\n' "$*" >&2; exit 1; }
[[ $# -eq 1 && $1 =~ ^[a-f0-9]{40}$ ]] || fail "Informe o SHA completo da versão de teste da revisão de percursos."
rev=$(git rev-parse --verify "${1}^{commit}") || fail "Versão da revisão ausente. Rode o git fetch antes de atualizar."
[[ $rev == "$1" ]] || fail "A revisão informada não corresponde ao commit esperado."
dest="$HOME/storage/shared/Documents/ChapolinAdventures"

# O próprio ~/storage/shared é um link padrão do Termux. A pasta do projeto e
# os caminhos que serão escritos dentro dela não podem ser redirecionados.
[[ ! -L "$dest" && ! -L "$dest/scenes" && ! -L "$dest/scenes/main.tscn" && ! -L "$dest/project.godot" && -f "$dest/scenes/main.tscn" && -f "$dest/project.godot" ]] &&
    grep -Fq 'Chapolin Adventures' "$dest/project.godot" ||
    fail "Projeto Chapolin Adventures não encontrado na pasta padrão do Godot. Nada foi alterado."

paths=(
    scripts/main.gd scripts/animation_catalog.gd scripts/animation_lab_001.gd scripts/hero_recovered_actions.gd
    assets/chapolin/ca16_recovered/fall.png assets/chapolin/ca16_recovered/landing.png assets/chapolin/ca16_recovered/swim.png assets/chapolin/ca16_recovered/checkpoint_love.png
    assets/chapolin/ca16_interactions/lever_pull.png assets/chapolin/ca16_interactions/lever_push.png assets/chapolin/ca16_interactions/valve_turn.png assets/chapolin/ca16_interactions/button_press.png
    scripts/stage_test.gd
    scripts/stage_runtime.gd scripts/stage_selector.gd scripts/f01_audio.gd scripts/combat_profiles.gd
    scripts/stage_f02.gd scripts/f02_polish.gd scripts/f02_route_redesign.gd
    scripts/stage_f03.gd scripts/f03_theatre_art.gd
    scripts/stage_f04.gd scripts/f04_twins_art.gd
    scripts/stage_f05.gd scripts/f05_construction_art.gd
    scripts/stage_f06.gd scripts/f06_workshop_art.gd scripts/f06_workshop_hazards.gd
    scripts/stage_f07.gd scripts/f07_blockout_art.gd scripts/f07_setpieces.gd
    scripts/stage_f08.gd scripts/f08_bairro_art.gd scripts/f08_bairro_hazards.gd
    scripts/stage_f09.gd scripts/f09_goteiras.gd
)
# As fases 03–05 usam seus próprios PNGs originais versionados.
# A lista fixa é verificada antes da primeira alteração no projeto.
stage035=(
    assets/art/f03/arch.png
    assets/art/f03/bench.png
    assets/art/f03/brick.png
    assets/art/f03/ca16/crawl.png
    assets/art/f03/ca16/crouch.png
    assets/art/f03/ca16/crouch_attack.png
    assets/art/f03/ca16/ladder.png
    assets/art/f03/ca16/ladder_enter.png
    assets/art/f03/ca16/ladder_exit.png
    assets/art/f03/ca16/ledge.png
    assets/art/f03/cases.png
    assets/art/f03/coil.png
    assets/art/f03/crate.png
    assets/art/f03/curtain.png
    assets/art/f03/deck.png
    assets/art/f03/door.png
    assets/art/f03/dress_door.png
    assets/art/f03/far.png
    assets/art/f03/grate.png
    assets/art/f03/ladder.png
    assets/art/f03/lamp.png
    assets/art/f03/lift.png
    assets/art/f03/masks.png
    assets/art/f03/mic.png
    assets/art/f03/mid.png
    assets/art/f03/moon.png
    assets/art/f03/near.png
    assets/art/f03/plaster.png
    assets/art/f03/pulley.png
    assets/art/f03/rail.png
    assets/art/f03/railing.png
    assets/art/f03/sconce.png
    assets/art/f03/shelves.png
    assets/art/f03/spot.png
    assets/art/f03/stone.png
    assets/art/f03/tickets.png
    assets/art/f03/vanity.png
    assets/art/f03/wardrobe.png
    assets/art/f03/wood.png
    assets/art/f04/aderecos.png
    assets/art/f04/camarins.png
    assets/art/f04/camarotes.png
    assets/art/f04/cortinas.png
    assets/art/f04/mecanismos.png
    assets/art/f04/oficina.png
    assets/art/f04/paineis.png
    assets/art/f04/palco.png
    assets/art/f04/passarela.png
    assets/art/f04/plataformas.png
    assets/art/f04/plateia.png
    assets/art/f04/sotao.png
    assets/art/f05/andaimes.png
    assets/art/f05/bairro.png
    assets/art/f05/casa.png
    assets/art/f05/ceu.png
    assets/art/f05/fios.png
    assets/art/f05/fundacoes.png
    assets/art/f05/interior.png
    assets/art/f05/lajes.png
    assets/art/f05/mecanismos.png
    assets/art/f05/obra.png
    assets/art/f05/paredes.png
    assets/art/f05/subsolo.png
    assets/art/f05/travessia.png
)
paths+=("${stage035[@]}")
art=(ceu rua oficina fosso lajes andaimes paredes oficina_props)
for name in "${art[@]}"; do paths+=("assets/art/f06/$name.png"); done
stage_art=(ceu_noite bairro_noite casa_noite porao_noite pisos telhados objetos bebe)
for name in "${stage_art[@]}"; do paths+=("assets/art/f07/$name.png"); done
# Do not require, copy, or overwrite a separately licensed local Baddy master.
tracks=(suspense_noite resgate_noite perseguicao_noite fuga_noite)
for name in "${tracks[@]}"; do paths+=("assets/audio/ca_f07_audio_001/$name.wav"); done

# Assets nativos e obrigatórios; arquivo ausente aborta antes de tocar o projeto.
stage08=(
    backgrounds/far/sky.png
    backgrounds/mid/skyline.png
    backgrounds/near/facade_row.png
    backgrounds/near/facade_square.png
    backgrounds/near/facade_station.png
    backgrounds/near/facade_tower.png
    fx/windowglow.png
    props/bench.png
    props/cistern.png
    props/fountain.png
    props/gate.png
    props/mailbox.png
    props/pendant.png
    props/pipe.png
    props/planter.png
    props/streetlamp.png
    props/tree.png
    props/valve.png
    tiles/asphalt.png
    tiles/catwalk.png
    tiles/masonry.png
    tiles/roof.png
    tiles/sidewalk.png
    tiles/water.png
)
for name in "${stage08[@]}"; do paths+=("assets/art/f08/$name"); done

stage09=(
    backgrounds/far/sky.png
    backgrounds/mid/skyline.png
    backgrounds/near/cellar.png
    backgrounds/near/facade.png
    backgrounds/near/kitchen.png
    backgrounds/near/roof_house.png
    backgrounds/near/service.png
    fx/windowglow.png
    props/bucket.png
    props/cabinet.png
    props/chimney.png
    props/drain.png
    props/pendant.png
    props/pipe.png
    props/shutter.png
    props/trapdoor.png
    props/valve.png
    tiles/brick.png
    tiles/iron.png
    tiles/slate.png
    tiles/stone.png
    tiles/wood.png
)
for name in "${stage09[@]}"; do paths+=("assets/art/f09/$name"); done

work=$(mktemp -d "$HOME/.levelreview.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
declare -a changed=() applied=() created_dirs=()
index="$work/source"
git ls-tree -r "$rev" -- "${paths[@]}" > "$index"

# Verifica toda a lista antes de copiar qualquer coisa ao projeto.
for rel in "${paths[@]}"; do
    entry=$(awk -F '\t' -v path="$rel" '$2 == path {print $1}' "$index")
    [[ $entry =~ ^100(644|755)\ blob\ ([a-f0-9]{40})$ ]] || fail "Arquivo da revisão ausente ou inválido: $rel"
    oid="${BASH_REMATCH[2]}"
    src="$work/content/$rel"
    mkdir -p "$(dirname "$src")"
    git cat-file blob "$oid" > "$src"
    [[ -s "$src" && $(git hash-object --no-filters "$src") == "$oid" ]] || fail "Falha na conferência da origem: $rel"
    parent=$(dirname "$rel")
    while [[ $parent != . ]]; do
        [[ ! -L "$dest/$parent" && ( ! -e "$dest/$parent" || -d "$dest/$parent" ) ]] || fail "Pasta de destino inválida: $parent"
        parent=$(dirname "$parent")
    done
    [[ ! -L "$dest/$rel" && ( ! -e "$dest/$rel" || -f "$dest/$rel" ) ]] || fail "Arquivo de destino inválido: $rel"
    cmp -s "$src" "$dest/$rel" || changed+=("$rel")
done

if ((${#changed[@]} > 0)); then
    backup=$(mktemp -d "$HOME/Backup_LevelReview_$(date +%Y%m%d_%H%M%S)_XXXXXX")
    for rel in "${changed[@]}"; do
        if [[ -f "$dest/$rel" ]]; then
            mkdir -p "$(dirname "$backup/$rel")"
            cp -- "$dest/$rel" "$backup/$rel"
            cmp -- "$dest/$rel" "$backup/$rel"
        fi
    done
    echo "Backup dos arquivos que serão substituídos: $backup"
    pending=''
    replace_file() {
        local src=$1 dst=$2
        pending=$(mktemp "$(dirname "$dst")/.f09-copy.XXXXXXXX") || return 1
        cp -- "$src" "$pending" && cmp -- "$src" "$pending" && mv -fT -- "$pending" "$dst" || return 1
        pending=''
    }
    rollback() {
        local i rel
        local restored=true
        trap - ERR INT TERM
        set +e
        if [[ -n "$pending" ]]; then
            rm -f -- "$pending" || restored=false
            pending=''
        fi
        for ((i=${#applied[@]}-1; i>=0; i--)); do
            rel=${applied[i]}
            if [[ -f "$backup/$rel" ]]; then
                if ! replace_file "$backup/$rel" "$dest/$rel"; then
                    restored=false
                    [[ -z "$pending" ]] || rm -f -- "$pending"
                    pending=''
                fi
            else
                rm -f -- "$dest/$rel" || restored=false
            fi
        done
        for ((i=${#created_dirs[@]}-1; i>=0; i--)); do
            rmdir -- "${created_dirs[i]}" 2>/dev/null || restored=false
        done
        if $restored; then
            echo "Atualização interrompida; arquivos anteriores restaurados." >&2
        else
            echo "Atualização interrompida e restauração incompleta. Backup: $backup" >&2
        fi
        exit 1
    }
    ensure_destination_dir() {
        local dir=$1
        [[ ! -L "$dir" ]] || return 1
        [[ ! -d "$dir" ]] || return 0
        ensure_destination_dir "$(dirname "$dir")"
        mkdir -- "$dir"
        created_dirs+=("$dir")
    }
    trap rollback ERR INT TERM
    set -E
    for rel in "${changed[@]}"; do
        ensure_destination_dir "$(dirname "$dest/$rel")"
        applied+=("$rel")
        replace_file "$work/content/$rel" "$dest/$rel"
        cmp -- "$work/content/$rel" "$dest/$rel"
    done
    trap - ERR INT TERM
    set +E
fi

printf 'CA16 MOVIMENTAÇÕES RECUPERADAS OK | %s\n' "${rev:0:12}"
echo 'No Godot, abra ChapolinAdventures e entre em Selecionar fase → Mundo 01 (02–08) ou Mundo 02 (09).'
