#!/usr/bin/env bash
# Gera um ZIP por skill para subir no claude.ai (Customizar > Skills > Enviar skill).
#   scripts/build-claude-zips.sh          gera dist/claude-ai/ (faça commit depois)
#   scripts/build-claude-zips.sh --check  falha se dist/claude-ai/ estiver desatualizado
#                                         ou se o bloco "Onde ficam os arquivos" divergir
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
skills="$root/plugins/chief-of-staff-learning-kit/skills"
dist="$root/dist/claude-ai"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT

# O bloco compartilhado precisa ser idêntico nas skills que o usam
# (cada ZIP do claude.ai é independente, então o texto é repetido em cada uma).
ref=""
for s in cos-friccoes cos-governanca cos-diario cos-sonhar; do
  bloco="$(awk '/^## Onde ficam os arquivos/{on=1} on&&/^## /&&!/Onde ficam/{exit} on' "$skills/$s/SKILL.md")"
  [ -n "$bloco" ] || { echo "erro: $s sem o bloco 'Onde ficam os arquivos'" >&2; exit 1; }
  if [ -z "$ref" ]; then ref="$bloco"; elif [ "$bloco" != "$ref" ]; then
    echo "erro: bloco 'Onde ficam os arquivos' divergente em $s" >&2; exit 1; fi
done

mkdir -p "$tmp/src" "$tmp/out"
cp -R "$skills"/. "$tmp/src/"
find "$tmp/src" -exec touch -t 202001010000 {} +
for dir in "$tmp/src"/*/; do
  name="$(basename "$dir")"
  (cd "$tmp/src" && TZ=UTC zip -qrX "$tmp/out/$name.zip" "$name")
done

if [ "${1:-}" = "--check" ]; then
  diff -rq "$tmp/out" "$dist" >/dev/null || { echo "erro: dist/claude-ai/ desatualizado; rode scripts/build-claude-zips.sh" >&2; exit 1; }
  echo "ok: dist/claude-ai/ em dia"
else
  rm -rf "$dist" && mkdir -p "$dist" && cp "$tmp/out"/*.zip "$dist/"
  ls "$dist" | sed 's/^/ok  dist\/claude-ai\//'
fi
