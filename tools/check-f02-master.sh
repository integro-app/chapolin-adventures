#!/usr/bin/env bash
# Optional master art is not checked into Git. Presence is not visual approval.
set -euo pipefail
root="${1:-.}"
keys=(studio_far floor_a floor_b floor_c deck_wood deck_metal deck_hazard wall_brick support truss column ladder_unit lift_roof lift_post lift_deck carrier_deck pulley lift_control chain trolley track awning spring curtain_left curtain_right spotlight lamp cables theater_arch marquee camera projector_off reel film_stack case crate barrel chair console sound_console rack scenic_house scenic_city scenic_village screen clapper archive_shelf basement_arch basement_shelf basement_service secret_wall facade_arch studio_sign projection_sign)
missing=0
invalid=0
for key in "${keys[@]}"; do
  file="$root/assets/art/f02/master_001/$key.png"
  if [[ ! -s "$file" ]]; then
    printf 'F02_MASTER_MISSING %s\n' "$key"
    missing=$((missing+1))
  elif [[ "$(dd if="$file" bs=1 count=4 status=none)" != $'\x89PNG' ]]; then
    printf 'F02_MASTER_INVALID %s\n' "$key"
    invalid=$((invalid+1))
  fi
done
printf 'F02_MASTER: %d/%d presentes com assinatura PNG; ausentes=%d invalidos=%d\n' "$(("${#keys[@]}"-missing-invalid))" "${#keys[@]}" "$missing" "$invalid"
if (( missing+invalid > 0 )); then
  echo 'F02_MASTER: pacote incompleto; pode usar compositor alternativo. Dimensoes e decodificacao sao verificadas pelo Godot.'
else
  echo 'F02_MASTER: arquivos presentes; validar dimensoes e aparencia no Godot.'
fi
