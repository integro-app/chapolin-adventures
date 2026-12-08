#!/usr/bin/env bash
# CA-HERO-AUDIT-002. Read-only preflight; no artwork is generated or replaced.
set -euo pipefail
allow_missing=0
if [[ "${1:-}" == "--allow-missing" ]]; then
  allow_missing=1
  shift
fi
if [[ "$#" -gt 1 ]]; then
  echo "Usage: bash tools/check-hero-assets.sh [--allow-missing] [project-directory]" >&2
  exit 2
fi
root="${1:-$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)}"
missing=0
invalid=0
for action in idle run walk run006 jump005 start007 stop009 alert011; do
  if [[ "$action" == idle ]]; then
    rel="assets/chapolin/hero_rebuild_001/idle.png"
    expected="492131efe0207a7008faeeb037c405cd7e8778e9fb2ac748bdd7d13296e7b613"
    width=2304
    width_hex=00000900
  elif [[ "$action" == run ]]; then
    rel="assets/chapolin/hero_rebuild_003/run.png"
    expected=""
    width=2304
    width_hex=00000900
  elif [[ "$action" == walk ]]; then
    rel="assets/chapolin/hero_rebuild_004/walk.png"
    expected="61fd8d0be160ed13cfd744f01d2d85eef3b0985014b1bcefdfad488e37c40371"
    width=1536
    width_hex=00000600
  elif [[ "$action" == run006 ]]; then
    rel="assets/chapolin/hero_rebuild_006/run.png"
    expected="5a4a98eb3fef3d66bbb794b966c7317ce07d63e47c31bdae532b6aeb52d42bd4"
    width=1536
    width_hex=00000600
  elif [[ "$action" == jump005 ]]; then
    rel="assets/chapolin/hero_rebuild_005/jump.png"
    expected="c0747bcfd06f13e2d6bf9c6922a2bc13b7f0735de36900744a3a10391901aaf8"
    width=1536
    width_hex=00000600
  elif [[ "$action" == start007 ]]; then
    rel="assets/chapolin/hero_rebuild_007/run_start.png"
    expected="6468f4a4aaf267cba1e395b9b784447785777829c4ecad2b53345f9116eca315"
    width=1536
    width_hex=00000600
  elif [[ "$action" == stop009 ]]; then
    rel="assets/chapolin/hero_rebuild_009/run_stop.png"
    expected="86105b6781966f7eaf7763b5fe8b29bc1a56b4ca3b4c80916d5e7f8a123b3717"
    width=1536
    width_hex=00000600
  else
    rel="assets/chapolin/hero_rebuild_011/idle.png"
    expected="cd5c852d6aa61e76090f1fadc2f366434d0be63e05556fef102a612fe7b3f9c4"
    width=1536
    width_hex=00000600
  fi
  file="$root/$rel"
  if [[ ! -f "$file" ]]; then
    printf 'AUSENTE: %s (fallback; arte nova nao validada)\n' "$rel" >&2
    missing=$((missing+1))
    continue
  fi
  header="$(od -An -v -tx1 -N26 "$file" | tr -d '[:space:]')"
  # PNG signature + IHDR: width x 192, 8-bit RGBA (192x192 cells).
  if [[ "$header" != "89504e470d0a1a0a0000000d49484452${width_hex}000000c00806" ]]; then
    printf 'INVALIDO: %s (esperado PNG RGBA8 %sx192)\n' "$rel" "$width" >&2
    invalid=$((invalid+1))
    continue
  fi
  hash="$(sha256sum "$file")"
  hash="${hash%% *}"
  if [[ -n "$expected" && "$hash" != "$expected" ]]; then
    printf 'INVALIDO: %s (SHA-256 diferente do manifesto de arte)\n' "$rel" >&2
    invalid=$((invalid+1))
    continue
  fi
  if [[ -n "$expected" ]]; then
    printf '%s ORIGINAL CONFIRMADO: %s\n' "${action^^}" "$hash"
  else
    printf '%s CANDIDATO: cabecalho valido; SHA-256 %s (comparar com manifesto original)\n' "${action^^}" "$hash"
  fi
done
if [[ "$invalid" -gt 0 ]]; then
  echo "CA-HERO-ASSETS: INVALIDO" >&2
  exit 1
fi
if [[ "$missing" -gt 0 ]]; then
  echo "CA-HERO-ASSETS: INCOMPLETO ($missing atlas ausente(s))" >&2
  if [[ "$allow_missing" == 1 ]]; then exit 0; fi
  exit 1
fi
echo "CA-HERO-ASSETS: PRECHECK OK; decodificacao e teste visual ainda obrigatorios."
