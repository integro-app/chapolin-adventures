#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
GODOT_BIN="${GODOT_BIN:-godot}"

# Explicitly distinguish missing original atlases from gameplay regression success.
bash "$ROOT_DIR/tools/check-hero-assets.sh" --allow-missing "$ROOT_DIR"

if ! command -v "$GODOT_BIN" >/dev/null 2>&1; then
  echo "Godot CLI nao encontrado. Defina GODOT_BIN=/caminho/para/godot" >&2
  exit 2
fi

timeout 60s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/smoke_test.gd"
timeout 60s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/act_ii_regression_test.gd"

# Isolate the new stage-switch test from the player's real save directory.
QA_DIR="$(mktemp -d)"
trap 'rm -rf "$QA_DIR"' EXIT
export CA_QA_ISOLATED=1
export XDG_DATA_HOME="$QA_DIR/data"
export XDG_CONFIG_HOME="$QA_DIR/config"
mkdir -p "$XDG_DATA_HOME" "$XDG_CONFIG_HOME"
QA_LOG="$QA_DIR/f02.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_env_smoke.gd" 2>&1 | tee "$QA_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|REGRESSION_GUARD:' "$QA_LOG"; then
  exit 1
fi
grep -F "CA-F02-ENV-001: OK" "$QA_LOG"

# Test the formerly failing _ready branch, not only the in-place selector.
BOOT_LOG="$QA_DIR/f02-direct.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_playable_smoke.gd" 2>&1 | tee "$BOOT_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|REGRESSION_GUARD:' "$BOOT_LOG"; then
  exit 1
fi
grep -F "CA-F02-PLAYABLE-001: OK" "$BOOT_LOG"

ACTION_LOG="$QA_DIR/f02-action.log"
timeout 60s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_action_smoke.gd" 2>&1 | tee "$ACTION_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script' "$ACTION_LOG"; then exit 1; fi
grep -F "CA-F02-ACTION-001: OK" "$ACTION_LOG"

ADVENTURE_LOG="$QA_DIR/f02-adventure.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_adventure_smoke.gd" 2>&1 | tee "$ADVENTURE_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script' "$ADVENTURE_LOG"; then exit 1; fi
grep -F "CA-F02-ADVENTURE-001: OK" "$ADVENTURE_LOG"

PREMIUM_LOG="$QA_DIR/f02-premium.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_premium_smoke.gd" 2>&1 | tee "$PREMIUM_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script' "$PREMIUM_LOG"; then exit 1; fi
grep -F "CA-F02-PREMIUM-001: OK" "$PREMIUM_LOG"

VERTICAL_LOG="$QA_DIR/f02-vertical.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_vertical_smoke.gd" 2>&1 | tee "$VERTICAL_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script' "$VERTICAL_LOG"; then exit 1; fi
grep -F "CA-F02-VERTICAL-001: OK" "$VERTICAL_LOG"

AAA_LOG="$QA_DIR/f02-aaa.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_aaa_smoke.gd" 2>&1 | tee "$AAA_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|AAA:' "$AAA_LOG"; then exit 1; fi
grep -F "CA-F02-AAA-001: OK" "$AAA_LOG"

CIN_LOG="$QA_DIR/f02-cinematic.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_cinematic_smoke.gd" 2>&1 | tee "$CIN_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|CINEMATIC:' "$CIN_LOG"; then exit 1; fi
grep -F "CA-F02-CINEMATIC-001: OK" "$CIN_LOG"

LIVING_LOG="$QA_DIR/f02-living.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_living_smoke.gd" 2>&1 | tee "$LIVING_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|LIVING:' "$LIVING_LOG"; then exit 1; fi
grep -F "CA-F02-CINEMATIC-002: OK" "$LIVING_LOG"

DETAILS_LOG="$QA_DIR/f02-details.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_details_smoke.gd" 2>&1 | tee "$DETAILS_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|DETAILS:' "$DETAILS_LOG"; then exit 1; fi
grep -F "CA-F02-CINEMATIC-003: OK" "$DETAILS_LOG"

SCENIC_LOG="$QA_DIR/f02-scenic.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_scenic_smoke.gd" 2>&1 | tee "$SCENIC_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|SCENIC:' "$SCENIC_LOG"; then exit 1; fi
grep -F "CA-F02-CINEMATIC-004: OK" "$SCENIC_LOG"

POLISH_LOG="$QA_DIR/f02-polish.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_polish_smoke.gd" 2>&1 | tee "$POLISH_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|POLISH:' "$POLISH_LOG"; then exit 1; fi
grep -F "CA-F02-POLISH-005: OK" "$POLISH_LOG"

DEPTH_LOG="$QA_DIR/f02-depth.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_depth_smoke.gd" 2>&1 | tee "$DEPTH_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|DEPTH:' "$DEPTH_LOG"; then exit 1; fi
grep -F "CA-F02-PARALLAX-006: OK" "$DEPTH_LOG"

REFERENCE_LOG="$QA_DIR/art-reference.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/art_reference_smoke.gd" 2>&1 | tee "$REFERENCE_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|REFERENCE:' "$REFERENCE_LOG"; then exit 1; fi
grep -F "CA-ART-REFERENCE-001: OK" "$REFERENCE_LOG"

MASTER_LOG="$QA_DIR/f02-master-art.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_master_art_smoke.gd" 2>&1 | tee "$MASTER_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|MASTER:' "$MASTER_LOG"; then exit 1; fi
grep -F "CA-F02-MASTER-ART-001: OK" "$MASTER_LOG"

CAST002_LOG="$QA_DIR/f02-cast-002.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_cast_002_smoke.gd" 2>&1 | tee "$CAST002_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|CAST002: (active|enemy|impact|kiss|real|fallback|original)' "$CAST002_LOG"; then exit 1; fi
grep -F "CA-F02-CAST-002: OK" "$CAST002_LOG"

ANIMLAB_LOG="$QA_DIR/animation-lab.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/animation_lab_smoke.gd" 2>&1 | tee "$ANIMLAB_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|ANIMLAB:' "$ANIMLAB_LOG"; then exit 1; fi
grep -F "CA-ANIMATION-LAB-001: OK" "$ANIMLAB_LOG"

HERO_MOTION_LOG="$QA_DIR/hero-motion-002.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/hero_motion_002_smoke.gd" 2>&1 | tee "$HERO_MOTION_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|HEROMOTION:' "$HERO_MOTION_LOG"; then exit 1; fi
grep -F "CA-HERO-MOTION-002: OK" "$HERO_MOTION_LOG"

HERO_B_LOG="$QA_DIR/hero-motion-002b.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/hero_motion_002b_smoke.gd" 2>&1 | tee "$HERO_B_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|HERO002B:' "$HERO_B_LOG"; then exit 1; fi
grep -F "CA-HERO-MOTION-002B: OK" "$HERO_B_LOG"

IDLE001_LOG="$QA_DIR/hero-rebuild-001.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/hero_rebuild_001_smoke.gd" 2>&1 | tee "$IDLE001_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|IDLE001:' "$IDLE001_LOG"; then exit 1; fi
grep -F "CA-HERO-REBUILD-001: OK" "$IDLE001_LOG"

RUN003_LOG="$QA_DIR/hero-rebuild-003.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/hero_rebuild_003_smoke.gd" 2>&1 | tee "$RUN003_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|RUN003:' "$RUN003_LOG"; then exit 1; fi
grep -F "CA-HERO-REBUILD-003: OK" "$RUN003_LOG"

WALK004_LOG="$QA_DIR/hero-rebuild-004.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/hero_rebuild_004_smoke.gd" 2>&1 | tee "$WALK004_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|WALK004:' "$WALK004_LOG"; then exit 1; fi
grep -F "CA-HERO-REBUILD-004: OK" "$WALK004_LOG"

F02_FINAL_LOG="$QA_DIR/f02-final.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_final_smoke.gd" 2>&1 | tee "$F02_FINAL_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|F02FINAL:' "$F02_FINAL_LOG"; then exit 1; fi
grep -F "CA-F02-FINAL-001: OK" "$F02_FINAL_LOG"

F02_LEVEL_LOG="$QA_DIR/f02-level-final.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_level_final_smoke.gd" 2>&1 | tee "$F02_LEVEL_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|F02LEVEL:' "$F02_LEVEL_LOG"; then exit 1; fi
grep -F "CA-F02-LEVEL-FINAL-001: OK" "$F02_LEVEL_LOG"

F02_HEIGHT_LOG="$QA_DIR/f02-collect-height.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_collect_height_smoke.gd" 2>&1 | tee "$F02_HEIGHT_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|COLLECTHEIGHT:' "$F02_HEIGHT_LOG"; then exit 1; fi
grep -F "CA-COLLECT-HEIGHT-001: OK" "$F02_HEIGHT_LOG"

ITEM_SYSTEM_LOG="$QA_DIR/f02-items.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_items_smoke.gd" 2>&1 | tee "$ITEM_SYSTEM_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|ITEMSYSTEM:' "$ITEM_SYSTEM_LOG"; then exit 1; fi
grep -F "CA-ITEM-SYSTEM-001: OK" "$ITEM_SYSTEM_LOG"

CAMPAIGN_LOG="$QA_DIR/campaign.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/campaign_smoke.gd" 2>&1 | tee "$CAMPAIGN_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|CAMPAIGN:' "$CAMPAIGN_LOG"; then exit 1; fi
grep -F "CA-CAMPAIGN-001: OK" "$CAMPAIGN_LOG"

LEVEL002_LOG="$QA_DIR/f02-level-002.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_level_002_smoke.gd" 2>&1 | tee "$LEVEL002_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|LEVEL002:' "$LEVEL002_LOG"; then exit 1; fi
grep -F "CA-F02-LEVEL-FINAL-002: OK" "$LEVEL002_LOG"

LEVEL003_LOG="$QA_DIR/f02-level-003.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_level_003_smoke.gd" 2>&1 | tee "$LEVEL003_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|LEVEL003:' "$LEVEL003_LOG"; then exit 1; fi
grep -F "CA-F02-LEVEL-FINAL-003: OK" "$LEVEL003_LOG"

STUNTS_LOG="$QA_DIR/f02-stunts.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_stunts_smoke.gd" 2>&1 | tee "$STUNTS_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|STUNTS:' "$STUNTS_LOG"; then exit 1; fi
grep -F "CA-F02-STUNTS-001: OK" "$STUNTS_LOG"

SCENERY_LOG="$QA_DIR/f02-scenery.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_scenery_smoke.gd" 2>&1 | tee "$SCENERY_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|SCENERY:' "$SCENERY_LOG"; then exit 1; fi
grep -F "CA-F02-SCENERY-001: OK" "$SCENERY_LOG"

COMBAT002_LOG="$QA_DIR/f02-combat-002.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_combat_002_smoke.gd" 2>&1 | tee "$COMBAT002_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|COMBAT002:' "$COMBAT002_LOG"; then exit 1; fi
grep -F "CA-F02-COMBAT-002: OK" "$COMBAT002_LOG"

RELEASEPOLISH_LOG="$QA_DIR/f02-release-polish.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_release_polish_smoke.gd" 2>&1 | tee "$RELEASEPOLISH_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|RELEASEPOLISH:' "$RELEASEPOLISH_LOG"; then exit 1; fi
grep -F "CA-F02-RELEASE-POLISH-001: OK" "$RELEASEPOLISH_LOG"

GAMEPLAYMASTER_LOG="$QA_DIR/f02-gameplay-master.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_gameplay_master_smoke.gd" 2>&1 | tee "$GAMEPLAYMASTER_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|GAMEPLAYMASTER:' "$GAMEPLAYMASTER_LOG"; then exit 1; fi
grep -F "CA-F02-GAMEPLAY-MASTER-001: OK" "$GAMEPLAYMASTER_LOG"

BALANCE001_LOG="$QA_DIR/f02-balance-001.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_balance_001_smoke.gd" 2>&1 | tee "$BALANCE001_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|BALANCE001:' "$BALANCE001_LOG"; then exit 1; fi
grep -F "CA-F02-GAMEPLAY-BALANCE-001: OK" "$BALANCE001_LOG"

ARTMASTER002_LOG="$QA_DIR/f02-art-master-002.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_art_master_002_smoke.gd" 2>&1 | tee "$ARTMASTER002_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|ARTMASTER002:' "$ARTMASTER002_LOG"; then exit 1; fi
grep -F "CA-F02-ART-MASTER-002: OK" "$ARTMASTER002_LOG"

ARTMASTER003_LOG="$QA_DIR/f02-art-master-003.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_art_master_003_smoke.gd" 2>&1 | tee "$ARTMASTER003_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|ARTMASTER003:' "$ARTMASTER003_LOG"; then exit 1; fi
grep -F "CA-F02-ART-MASTER-003: OK" "$ARTMASTER003_LOG"

ARTMASTER004_LOG="$QA_DIR/f02-art-master-004.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_art_master_004_smoke.gd" 2>&1 | tee "$ARTMASTER004_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|ARTMASTER004:' "$ARTMASTER004_LOG"; then exit 1; fi
grep -F "CA-F02-ART-MASTER-004: OK" "$ARTMASTER004_LOG"

SOUNDMASTER_LOG="$QA_DIR/f02-sound-master.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_sound_master_smoke.gd" 2>&1 | tee "$SOUNDMASTER_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|SOUNDMASTER:' "$SOUNDMASTER_LOG"; then exit 1; fi
grep -F "CA-F02-SOUND-MASTER-001: OK" "$SOUNDMASTER_LOG"

FINALQA_LOG="$QA_DIR/f02-final-qa.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_final_qa_smoke.gd" 2>&1 | tee "$FINALQA_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|FINALQA:' "$FINALQA_LOG"; then exit 1; fi
grep -F "CA-F02-FINAL-QA-001: OK" "$FINALQA_LOG"

BUNDLESCENERY_LOG="$QA_DIR/f02-bundled-scenery.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_bundled_scenery_smoke.gd" 2>&1 | tee "$BUNDLESCENERY_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|BUNDLESCENERY:' "$BUNDLESCENERY_LOG"; then exit 1; fi
grep -F "CA-F02-BUNDLED-SCENERY-001: OK" "$BUNDLESCENERY_LOG"

MOTIONPACK_LOG="$QA_DIR/hero-motion-pack.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/hero_motion_pack_smoke.gd" 2>&1 | tee "$MOTIONPACK_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|MOTIONPACK:' "$MOTIONPACK_LOG"; then exit 1; fi
grep -F "CA-HERO-MOTION-PACK-001: OK" "$MOTIONPACK_LOG"


F03_LAYOUT_LOG="$QA_DIR/f03-layout.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f03_layout_smoke.gd" 2>&1 | tee "$F03_LAYOUT_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|F03LAYOUT:' "$F03_LAYOUT_LOG"; then exit 1; fi
grep -F "CA-F03-LAYOUT-001: OK" "$F03_LAYOUT_LOG"
timeout 60s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/stage_selector_smoke.gd"


for check in f03_run f04_layout f04_run f05_layout f05_run f06_layout f06_run f07_run f07_audio f07_art_hazards f07_night_paths f07_facade f08_layout f08_run f09_layout f09_run; do
    log="$QA_DIR/$check.log"
    timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/${check}_smoke.gd" 2>&1 | tee "$log"
    if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|F0[3456789]LAYOUT:' "$log"; then exit 1; fi
    grep -E 'CA-F0[3456789]-(LAYOUT(-001)?|RUN|AUDIO-001|ART-HAZARDS|NIGHT-PATHS|FACHADAS): OK' "$log"
done
# New phase-two alternate routes are checked using real movement inputs.
REDESIGN_LOG="$QA_DIR/f02-route-redesign.log"
timeout 90s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/f02_route_redesign_smoke.gd" 2>&1 | tee "$REDESIGN_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script' "$REDESIGN_LOG"; then exit 1; fi
grep -F "CA-F02-ROUTE-REDESIGN-001: OK" "$REDESIGN_LOG"

LEVER_LOG="$QA_DIR/ca16-lever.log"
timeout 60s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/ca16_lever_smoke.gd" 2>&1 | tee "$LEVER_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|CA16-LEVER:' "$LEVER_LOG"; then exit 1; fi
grep -F "CA16-LEVER-001: OK" "$LEVER_LOG"

VALVE_LOG="$QA_DIR/ca16-valve.log"
timeout 60s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/ca16_valve_smoke.gd" 2>&1 | tee "$VALVE_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|CA16-VALVE:' "$VALVE_LOG"; then exit 1; fi
grep -F "CA16-VALVE-001: OK" "$VALVE_LOG"

BUTTON_LOG="$QA_DIR/ca16-button.log"
timeout 60s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/ca16_button_smoke.gd" 2>&1 | tee "$BUTTON_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|CA16-BUTTON:' "$BUTTON_LOG"; then exit 1; fi
grep -F "CA16-BUTTON-001: OK" "$BUTTON_LOG"

ALIGN_LOG="$QA_DIR/ca16-align.log"
timeout 60s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/ca16_context_alignment_smoke.gd" 2>&1 | tee "$ALIGN_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|CA16-ALIGN:' "$ALIGN_LOG"; then exit 1; fi
grep -F "CA16-ALIGN-001: OK" "$ALIGN_LOG"

TOLERANCE_LOG="$QA_DIR/ca16-tolerance.log"
timeout 60s "$GODOT_BIN" --headless --path "$ROOT_DIR" --script "$ROOT_DIR/tests/ca16_panel_tolerance_smoke.gd" 2>&1 | tee "$TOLERANCE_LOG"
if grep -E 'SCRIPT ERROR|Parse Error|Failed to load script|CA16-TOLERANCE:' "$TOLERANCE_LOG"; then exit 1; fi
grep -F "CA16-TOLERANCE-001: OK" "$TOLERANCE_LOG"
