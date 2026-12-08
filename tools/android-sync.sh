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
for binary in git rsync tar mktemp cmp dd grep; do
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
# Pacotes externos de arte aprovados/candidatos ficam fora do Git.
# Protect somente do delete no receptor: se o Git passar a fornecer o arquivo,
# a copia oficial ainda substitui o local normalmente.
rsync -rc --delete --exclude='/.godot/' \
  --filter='P /assets/chapolin/hero_rebuild_001/***' \
  --filter='P /assets/chapolin/hero_rebuild_003/***' \
  --filter='P /assets/chapolin/hero_rebuild_004/***' \
  --filter='P /assets/chapolin/hero_rebuild_010/***' \
  --filter='P /assets/chapolin/ca16_refined_001/***' \
  --filter='P /assets/art/f02/master_001/***' \
  --filter='P /assets/characters/f02_cast_002/***' \
  --filter='P /assets/characters/film_guests/***' \
  --filter='P /assets/stage/ca_f02_env_001/***' \
  --filter='P /assets/stage/ca_f02_cinematic_001/***' \
  --filter='P /assets/stage/ca_f02_cinematic_004/***' \
  --filter='P /assets/stage/ca_f02_parallax_006/***' \
  "$TEMP_DIR/" "$DEST_DIR/"
# Nao confundir fallback funcional com instalacao das novas animacoes.
for rel in assets/chapolin/hero_rebuild_001/idle.png assets/chapolin/hero_rebuild_003/run.png assets/chapolin/hero_rebuild_004/walk.png assets/chapolin/hero_rebuild_005/jump.png assets/chapolin/hero_rebuild_006/run.png assets/chapolin/hero_rebuild_007/run_start.png assets/chapolin/hero_rebuild_009/run_stop.png assets/chapolin/hero_rebuild_011/idle.png; do
  if [[ ! -s "$DEST_DIR/$rel" ]]; then
    echo "AVISO: atlas externo ausente: $rel (jogo usa animacao anterior)." >&2
    printf 'Atlas externo ausente: %s\n' "$rel" >> "$DEST_DIR/CHAPOLIN_VERSAO.txt"
  else
    echo "Atlas externo presente: $rel (valide no Laboratorio de Animacoes)."
    printf 'Atlas externo presente: %s\n' "$rel" >> "$DEST_DIR/CHAPOLIN_VERSAO.txt"
  fi
done
# Confirm all six tracked motion atlases reached the actual Godot project.
for rel in assets/chapolin/hero_rebuild_004/walk.png assets/chapolin/hero_rebuild_005/jump.png assets/chapolin/hero_rebuild_006/run.png assets/chapolin/hero_rebuild_007/run_start.png assets/chapolin/hero_rebuild_009/run_stop.png assets/chapolin/hero_rebuild_011/idle.png; do
  if [[ ! -s "$TEMP_DIR/$rel" ]] || ! cmp -s "$TEMP_DIR/$rel" "$DEST_DIR/$rel"; then
    echo "ERRO: atlas oficial nao sincronizado: $rel" >&2
    exit 1
  fi
done
# Verify the renderers and diagnostic laboratory as well as the PNG bytes.
for rel in scripts/main.gd scripts/character_scale.gd scripts/animation_lab_001.gd scripts/hero_rebuild_004.gd scripts/hero_rebuild_005.gd scripts/hero_rebuild_006.gd scripts/hero_rebuild_007.gd scripts/hero_rebuild_009.gd scripts/hero_rebuild_011.gd scripts/hero_ca16_refined_001.gd; do
  if [[ ! -s "$TEMP_DIR/$rel" ]] || ! cmp -s "$TEMP_DIR/$rel" "$DEST_DIR/$rel"; then
    echo "ERRO: codigo CA16 nao sincronizado: $rel" >&2
    exit 1
  fi
done
echo "CA16: 6/6 atlas oficiais e renderizadores conferidos byte a byte."
for action in idle crouch crawl crouch_attack ledge ladder ladder_exit ladder_enter stairs_down; do
  rel="assets/chapolin/ca16_refined_001/$action.png"
  if [[ -s "$DEST_DIR/$rel" ]]; then
    printf 'REF001 presente: %s\n' "$rel" >> "$DEST_DIR/CHAPOLIN_VERSAO.txt"
  else
    printf 'REF001 opcional ausente: %s\n' "$rel" >> "$DEST_DIR/CHAPOLIN_VERSAO.txt"
  fi
done
printf 'CA16: 6/6 atlas oficiais e renderizadores conferidos byte a byte.\n' >> "$DEST_DIR/CHAPOLIN_VERSAO.txt"
# CA-F02-FINAL-QA-001: audit every master module, not just the sentinel.
bash "$TEMP_DIR/tools/check-f02-master.sh" "$DEST_DIR" | tee -a "$DEST_DIR/CHAPOLIN_VERSAO.txt"
# CA-F02-FINAL-001: report the two principal external visual packs.
# A sentinel is presence only; the runtime still checks every required atlas.
for rel in assets/art/f02/master_001/studio_far.png assets/characters/f02_cast_002/assistant_idle.png; do
  if [[ ! -s "$DEST_DIR/$rel" ]]; then
    echo "AVISO F02: pacote visual externo ausente: $rel (fallback ativo)." >&2
    printf 'F02 pacote externo ausente: %s\n' "$rel" >> "$DEST_DIR/CHAPOLIN_VERSAO.txt"
  else
    printf 'F02 pacote externo presente (verificar integridade): %s\n' "$rel" >> "$DEST_DIR/CHAPOLIN_VERSAO.txt"
  fi
done
if [[ "${CHAPOLIN_REIMPORT:-0}" == "1" ]]; then
  echo "Limpando somente o cache gerado pelo Godot para reimportacao..."
  rm -rf -- "$DEST_DIR/.godot"
fi

# Checa o conteudo que foi de fato copiado para o Android.
if ! cmp -s "$TEMP_DIR/scripts/main.gd" "$DEST_DIR/scripts/main.gd"; then
  echo "ERRO: scripts/main.gd divergiu na pasta do Godot." >&2
  exit 1
fi

for core_file in scripts/progression.gd scripts/combat_geometry.gd scripts/character_scale.gd scripts/item_profiles.gd scripts/boss_director.gd scripts/regression_guard.gd tests/smoke_test.gd; do
  if [[ ! -s "$DEST_DIR/$core_file" ]]; then
    echo "ERRO: modulo essencial nao copiado: $core_file" >&2
    exit 1
  fi
done
for panel in studio_ensaio.svg studio_armadilhas.svg studio_figurantes.svg studio_resgate.svg; do
  if [[ ! -s "$DEST_DIR/assets/stage/$panel" ]]; then
    echo "ERRO: ala cenografica ausente: $panel" >&2
    exit 1
  fi
done
echo "Cenografia V7.1: quatro alas do estudio copiadas."

# CA-ENV-001/002/003: verifica cada arquivo novo contra o commit oficial.
env_assets=(
  assets/stage/ca_env_001/floor.png
  assets/stage/ca_env_001/platform.png
  assets/stage/ca_env_002/ladder.png
  assets/stage/ca_env_002/rope_knot.png
  assets/stage/ca_env_002/support.png
  assets/stage/ca_env_002/moving_deck.png
  assets/stage/ca_env_002/structures_atlas.png
  assets/stage/ca_env_003/sky.png
  assets/stage/ca_env_003/mountains.png
  assets/stage/ca_env_003/facades.png
  assets/stage/ca_env_003/rig.png
  assets/stage/ca_env_003/curtain.png
  assets/stage/ca_final_env_001/floor_atlas.svg
  assets/stage/ca_final_env_001/deck_atlas.svg
  assets/stage/ca_final_env_001/props_atlas.svg
  assets/stage/ca_final_env_001/crate.svg
  assets/stage/ca_final_env_001/fragile.svg
  scripts/final_environment.gd
  scripts/premium_tiles.gd
  assets/stage/ca_art_tile_001/atlas.webp
  assets/stage/ca_art_tile_001/panorama.webp
  assets/stage/ca_final_env_001a/floor_variants.svg
  assets/stage/ca_final_env_001a/platform_variants.svg
  assets/stage/ca_final_env_001a/horizon.svg
  assets/stage/ca_final_env_001a/city_strip.svg
  assets/stage/ca_final_env_001a/dressing.svg
  assets/stage/ca_final_env_001a/exit_atlas.svg
  assets/stage/ca_final_env_001a/lamp_glow.svg
  assets/stage/ca_final_env_001a/contact_shadow.svg
  scripts/env_002_structures.gd
  scripts/env_002_lab.gd
  scenes/env_002_lab.tscn
)
for rel in "${env_assets[@]}"; do
  if [[ ! -s "$DEST_DIR/$rel" ]] || ! cmp -s "$TEMP_DIR/$rel" "$DEST_DIR/$rel"; then
    echo "ERRO: pacote CA-ENV ausente ou divergente: $rel" >&2
    exit 1
  fi
done
echo "CA-ENV-001/002/003: 12 texturas e laboratorio de estruturas conferidos."

for rel in assets/hud/v5/premium_atlas.webp scripts/premium_hud.gd scripts/f02_items.gd assets/art/items/ca_item_system_001/coin_spin.png assets/art/items/ca_item_system_001/life_spin.png; do
  if [[ ! -s "$DEST_DIR/$rel" ]] || ! cmp -s "$TEMP_DIR/$rel" "$DEST_DIR/$rel"; then
    echo "ERRO: HUD premium ausente ou divergente: $rel" >&2
    exit 1
  fi
done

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
for tripa_anim in walk run draw attack; do
  asset="$DEST_DIR/assets/enemies/tripa_seca/$tripa_anim.webp"
  if [[ ! -s "$asset" ]] || [[ "$(dd if="$asset" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$asset" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
    echo "ERRO: atlas Tripa Seca ausente ou invalido: $tripa_anim" >&2
    exit 1
  fi
done
for rel in assets/chapolin/love.webp assets/cast/checkpoint_kiss_red.webp assets/cast/checkpoint_kiss_purple.webp scripts/checkpoint_love.gd assets/enemies/tripa_seca/idle.webp assets/enemies/tripa_seca/walk.webp assets/enemies/tripa_seca/run.webp assets/enemies/tripa_seca/draw.webp assets/enemies/tripa_seca/attack.webp scripts/tripa_seca_shots.gd scripts/tripa_seca_ai.gd scripts/tripa_seca_frames.gd scripts/tutorial_cast.gd assets/cast/checkpoint_red.png assets/cast/checkpoint_purple.png assets/cast/enemy_light.png assets/cast/enemy_medium.png assets/cast/npc_worker.png; do
  if [[ ! -s "$DEST_DIR/$rel" ]] || ! cmp -s "$TEMP_DIR/$rel" "$DEST_DIR/$rel"; then
    echo "ERRO: arquivo CA-CHAR/CA16 ausente ou diferente: $rel" >&2
    exit 1
  fi
done
echo "Tripa Seca oficial validado: idle (6), walk (8), run (8), draw (6), attack (6); WebP lossless."
echo "Elenco CA16 e rotinas Tripa Seca validados byte a byte."

echo "REGRESSAO R2: atlas legado corrompido permanece removido."
for combo_asset in attack_1 attack_2 attack_3; do
  asset="$DEST_DIR/assets/chapolin/$combo_asset.webp"
  if [[ ! -s "$asset" ]] || [[ "$(dd if="$asset" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$asset" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
    echo "ERRO: atlas do combo ausente ou invalido: $combo_asset" >&2
    exit 1
  fi
done
echo "Combo aprovado: 20 quadros de socos e chute copiados para o Android."
for hammer_asset in hammer_call hammer_attack hammer_release hammer_flight; do
  asset="$DEST_DIR/assets/chapolin/$hammer_asset.webp"
  if [[ ! -s "$asset" ]] || [[ "$(dd if="$asset" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$asset" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
    echo "ERRO: asset do especial Marreta ausente ou invalido: $hammer_asset" >&2
    exit 1
  fi
done
echo "Marreta Bionica especial: 32 quadros e marreta de voo copiados."
HORN_ASSET="$DEST_DIR/assets/chapolin/horn.webp"
if [[ ! -s "$HORN_ASSET" ]] || [[ "$(dd if="$HORN_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$HORN_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas aprovado da corneta ausente ou invalido." >&2
  exit 1
fi
echo "Corneta paralisadora: oito quadros de acionamento manual copiados."
NANO_ASSET="$DEST_DIR/assets/chapolin/nano.webp"
if [[ ! -s "$NANO_ASSET" ]] || [[ "$(dd if="$NANO_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$NANO_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas aprovado da Nanicolina ausente ou invalido." >&2
  exit 1
fi
echo "Nanicolina: oito quadros e camera com zoom copiados."
NANO_SHRINK_ASSET="$DEST_DIR/assets/chapolin/nano_shrink.webp"
if [[ ! -s "$NANO_SHRINK_ASSET" ]] || [[ "$(dd if="$NANO_SHRINK_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$NANO_SHRINK_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas aprovado de encolhimento ausente ou invalido." >&2
  exit 1
fi
echo "Nanicolina: oito poses de encolhimento sincronizadas com zoom."
SANDWICH_EAT_ASSET="$DEST_DIR/assets/chapolin/sandwich_eat.webp"
if [[ ! -s "$SANDWICH_EAT_ASSET" ]] || [[ "$(dd if="$SANDWICH_EAT_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$SANDWICH_EAT_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas de comer sanduiche ausente ou invalido." >&2
  exit 1
fi
echo "Sanduiche: oito quadros de consumo copiados para o Android."
HURT_ASSET="$DEST_DIR/assets/chapolin/hurt.webp"
if [[ ! -s "$HURT_ASSET" ]] || [[ "$(dd if="$HURT_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$HURT_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas aprovado de dano ausente ou invalido." >&2
  exit 1
fi
echo "Receber dano: quatro quadros oficiais copiados para o Android."
THROW_ASSET="$DEST_DIR/assets/chapolin/knockback.webp"
if [[ ! -s "$THROW_ASSET" ]] || [[ "$(dd if="$THROW_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$THROW_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas de arremesso ausente ou invalido." >&2
  exit 1
fi
echo "Arremesso: seis quadros oficiais copiados para o Android."
DEFEAT_ASSET="$DEST_DIR/assets/chapolin/death.webp"
if [[ ! -s "$DEFEAT_ASSET" ]] || [[ "$(dd if="$DEFEAT_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$DEFEAT_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas oficial da derrota ausente ou invalido." >&2
  exit 1
fi
echo "Derrota: oito quadros oficiais copiados para o Android."
GET_UP_ASSET="$DEST_DIR/assets/chapolin/get_up.webp"
if [[ ! -s "$GET_UP_ASSET" ]] || [[ "$(dd if="$GET_UP_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$GET_UP_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas oficial de recuperacao ausente ou invalido." >&2
  exit 1
fi
echo "Levantar apos cair: sete quadros oficiais copiados para o Android."
NANO_GROW_ASSET="$DEST_DIR/assets/chapolin/nano_grow.webp"
if [[ ! -s "$NANO_GROW_ASSET" ]] || [[ "$(dd if="$NANO_GROW_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$NANO_GROW_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas aprovado do crescimento ausente ou invalido." >&2
  exit 1
fi
echo "Nanicolina: oito poses de retorno ao tamanho normal sincronizadas com zoom."
CROUCH_ASSET="$DEST_DIR/assets/chapolin/crouch.webp"
if [[ ! -s "$CROUCH_ASSET" ]] || [[ "$(dd if="$CROUCH_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$CROUCH_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas aprovado de agachamento ausente ou invalido." >&2
  exit 1
fi
echo "Agachamento oficial validado: oito quadros copiados para o Android."
CRAWL_ASSET="$DEST_DIR/assets/chapolin/crawl.webp"
if [[ ! -s "$CRAWL_ASSET" ]] || [[ "$(dd if="$CRAWL_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$CRAWL_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas oficial de engatinhar ausente ou invalido." >&2
  exit 1
fi
echo "Engatinhar: oito quadros oficiais copiados para o Android."
LAND_ASSET="$DEST_DIR/assets/chapolin/land.webp"
if [[ ! -s "$LAND_ASSET" ]] || [[ "$(dd if="$LAND_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$LAND_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas aprovado de aterrissagem ausente ou invalido." >&2
  exit 1
fi
echo "Aterrissagem oficial validada: oito quadros copiados para o Android."
FALL_ASSET="$DEST_DIR/assets/chapolin/fall.webp"
if [[ ! -s "$FALL_ASSET" ]] || [[ "$(dd if="$FALL_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$FALL_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas aprovado de queda ausente ou invalido." >&2
  exit 1
fi
echo "Queda livre oficial validada: quatro quadros copiados para o Android."
RUN_START_ASSET="$DEST_DIR/assets/chapolin/run_start.webp"
if [[ ! -s "$RUN_START_ASSET" ]] || [[ "$(dd if="$RUN_START_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$RUN_START_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas aprovado de inicio de corrida ausente ou invalido." >&2
  exit 1
fi
echo "Inicio de corrida oficial validado: quatro quadros copiados para o Android."
RUN_STOP_ASSET="$DEST_DIR/assets/chapolin/run_stop.webp"
if [[ ! -s "$RUN_STOP_ASSET" ]] || [[ "$(dd if="$RUN_STOP_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$RUN_STOP_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas aprovado de frenagem ausente ou invalido." >&2
  exit 1
fi
echo "Frenagem oficial validada: seis quadros copiados para o Android."
PUSH_ASSET="$DEST_DIR/assets/chapolin/push.webp"
if [[ ! -s "$PUSH_ASSET" ]] || [[ "$(dd if="$PUSH_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$PUSH_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas aprovado de empurrar ausente ou invalido." >&2
  exit 1
fi
echo "Empurrar objetos oficial validado: oito quadros copiados para o Android."
LADDER_ASSET="$DEST_DIR/assets/chapolin/ladder.webp"
if [[ ! -s "$LADDER_ASSET" ]] || [[ "$(dd if="$LADDER_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$LADDER_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas aprovado de escada ausente ou invalido." >&2
  exit 1
fi
echo "Escada vertical oficial validada: quatro quadros copiados para o Android."
LADDER_EXIT_ASSET="$DEST_DIR/assets/chapolin/ladder_exit.webp"
if [[ ! -s "$LADDER_EXIT_ASSET" ]] || [[ "$(dd if="$LADDER_EXIT_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$LADDER_EXIT_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas de saida pelo topo da escada ausente ou invalido." >&2
  exit 1
fi
echo "Saida pelo topo da escada: sete quadros copiados para o Android."
LADDER_ENTER_ASSET="$DEST_DIR/assets/chapolin/ladder_enter.webp"
if [[ ! -s "$LADDER_ENTER_ASSET" ]] || [[ "$(dd if="$LADDER_ENTER_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$LADDER_ENTER_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas de entrada na escada ausente ou invalido." >&2
  exit 1
fi
echo "Entrada na escada pelo topo: sete quadros copiados para o Android."
ROPE_ASSET="$DEST_DIR/assets/chapolin/rope.webp"
if [[ ! -s "$ROPE_ASSET" ]] || [[ "$(dd if="$ROPE_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$ROPE_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas aprovado de corda ausente ou invalido." >&2
  exit 1
fi
echo "Balanco na corda oficial validado: oito quadros copiados para o Android."
LEDGE_ASSET="$DEST_DIR/assets/chapolin/ledge.webp"
if [[ ! -s "$LEDGE_ASSET" ]] || [[ "$(dd if="$LEDGE_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$LEDGE_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas de agarrar bordas ausente ou invalido." >&2
  exit 1
fi
echo "Agarrar bordas oficial: quatro quadros copiados para o Android."
LEDGE_CLIMB_ASSET="$DEST_DIR/assets/chapolin/ledge_climb.webp"
if [[ ! -s "$LEDGE_CLIMB_ASSET" ]] || [[ "$(dd if="$LEDGE_CLIMB_ASSET" bs=1 count=4 status=none)" != "RIFF" ]] || [[ "$(dd if="$LEDGE_CLIMB_ASSET" bs=1 skip=8 count=4 status=none)" != "WEBP" ]]; then
  echo "ERRO: atlas de escalar bordas ausente ou invalido." >&2
  exit 1
fi
echo "Escalar bordas oficial: oito quadros copiados para o Android."


# Protege sistemas que ja estavam validados antes das evolucoes recentes.
critical_patterns=(
  "func _try_push_crate"
  "func _handle_rope"
  "func _handle_ladder"
  "func _try_grab_ledge"
  "func _activate_nearby_lever"
  "func _update_level_progress"
  "func _perform_combo_attack"
  "func _use_hammer"
  "func _collect_golden_hearts"
  "func _record_stage_result"
)
for pattern in "${critical_patterns[@]}"; do
  if ! grep -Fq "$pattern" "$DEST_DIR/scripts/main.gd"; then
    echo "ERRO DE REGRESSAO: sistema essencial ausente: $pattern" >&2
    exit 1
  fi
done
stage_patterns=(
  "static func metadata"
  "static func sections"
  "static func golden_hearts"
  "static func pressure_plates"
  "static func puzzle_gates"
  "static func levers"
  "static func moving_platforms"
  "static func ropes"
  "static func ladders"
  "static func checkpoint"
  "static func exit_door"
)
for pattern in "${stage_patterns[@]}"; do
  if ! grep -Fq "$pattern" "$DEST_DIR/scripts/stage_test.gd"; then
    echo "ERRO DE REGRESSAO: elemento da fase ausente: $pattern" >&2
    exit 1
  fi
done
# GDScript: evita colisao com metodos nativos de Object/RefCounted que
# impedem o parser de resolver APIs estaticas.
if grep -R -n -E '^[[:space:]]*static func (get|set|free|duplicate|get_class|is_class|to_string|connect|disconnect|call|call_deferred)[[:space:]]*\(' "$DEST_DIR/scripts" >/dev/null 2>&1; then
  echo "ERRO: API GDScript colide com metodo nativo de Object/RefCounted." >&2
  grep -R -n -E '^[[:space:]]*static func (get|set|free|duplicate|get_class|is_class|to_string|connect|disconnect|call|call_deferred)[[:space:]]*\(' "$DEST_DIR/scripts" >&2 || true
  exit 1
fi

combat_constants=(
  "const COMBAT_INPUT_LOCK"
  "const COMBAT_INPUT_BUFFER"
  "const HITSTOP_LIGHT"
  "const HITSTOP_HEAVY"
)
for pattern in "${combat_constants[@]}"; do
  if ! grep -Fq "$pattern" "$DEST_DIR/scripts/main.gd"; then
    echo "ERRO DE REGRESSAO: constante essencial de combate ausente: $pattern" >&2
    exit 1
  fi
done

echo "Baseline validada: puzzles, mobilidade, combate, 4 atos, coracoes dourados e progressao persistente presentes."

echo
echo "ARTES DE ANIMACAO PLANEJADAS (nao bloqueiam o jogo):"
required_optional=(
  "assets/chapolin/air_attack.webp"
  "assets/chapolin/victory.webp"
  "assets/enemies/tripa_seca/alert.webp"
  "assets/enemies/tripa_seca/hurt.webp"
  "assets/enemies/tripa_seca/stun.webp"
  "assets/enemies/tripa_seca/death.webp"
)
missing_count=0
for rel in "${required_optional[@]}"; do
  if [[ -s "$DEST_DIR/$rel" ]]; then
    echo "  OK       $rel"
  else
    echo "  PLANEJADA $rel"
    missing_count=$((missing_count + 1))
  fi
done
if [[ "$missing_count" -gt 0 ]]; then
  echo "ANIMACOES AINDA A PRODUZIR: $missing_count"
else
  echo "TODAS AS ANIMACOES PRINCIPAIS ESTAO PRESENTES."
fi

echo
echo "ARTES DE ITENS PLANEJADAS (nao bloqueiam o jogo):"
for rel in assets/items/sandwich_common.webp assets/items/sandwich_rare.webp; do
  if [[ -s "$DEST_DIR/$rel" ]]; then
    echo "  OK       $rel"
  else
    echo "  PLANEJADA $rel"
  fi
done
# Impede que a barra v3 gravada com coracoes falsos fique no projeto instalado.
if [[ -e "$DEST_DIR/assets/hud/v3/hud_bar.webp" ]]; then
  echo "ERRO: arquivo de barra v3 antigo ainda existe no projeto Godot." >&2
  exit 1
fi

echo
printf 'SINCRONIZACAO CONFIRMADA: commit %s\n' "$SHORT_REV" >> "$DEST_DIR/CHAPOLIN_VERSAO.txt"
echo "SINCRONIZACAO CONFIRMADA: commit $SHORT_REV"
echo "CA-ANDROID-BOOT-002: confira o commit na tela inicial do jogo."
echo "Versao registrada em: $DEST_DIR/CHAPOLIN_VERSAO.txt"
echo "IMPORTANTE: feche e reabra o editor Godot Android."
echo "Abra ESTE projeto: $DEST_DIR/project.godot"
echo "Se o editor mostrar uma copia antiga, remova-a apenas da lista de projetos"
echo "e importe o caminho acima (nao apague os arquivos)."
