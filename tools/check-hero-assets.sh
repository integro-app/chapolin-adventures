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
for action in idle run walk; do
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
  else
    rel="assets/chapolin/hero_rebuild_004/walk.png"
    expected=""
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
    printf 'INVALIDO: %s (SHA-256 diferente da arte Idle aprovada)\n' "$rel" >&2
    invalid=$((invalid+1))
    continue
  fi
  if [[ -n "$expected" ]]; then
    printf 'IDLE ORIGINAL CONFIRMADO: %s\n' "$hash"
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
