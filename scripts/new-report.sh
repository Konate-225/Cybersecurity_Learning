#!/usr/bin/env bash
# Usage: ./scripts/new-report.sh <numéro_du_jour>
# Crée reports/day-XX_AAAA-MM-JJ.md à partir du modèle, avec le titre du lab prérempli.
set -euo pipefail

if [[ $# -ne 1 || ! "$1" =~ ^[0-9]+$ ]]; then
  echo "Usage: $0 <numéro_du_jour (1-30)>" >&2
  exit 1
fi

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DAY="$(printf '%02d' "$((10#$1))")"
LAB_FILE="$(ls "$ROOT"/labs/day-"$DAY"-*.md 2>/dev/null | head -n1 || true)"

if [[ -z "$LAB_FILE" ]]; then
  echo "Aucun lab trouvé pour le jour $DAY." >&2
  exit 1
fi

TITLE="$(head -n1 "$LAB_FILE" | sed -E 's/^# *Jour [0-9]+ *[:–-] *//')"
DATE="$(date +%F)"
OUT="$ROOT/reports/day-${DAY}_${DATE}.md"

if [[ -e "$OUT" ]]; then
  echo "Le rapport existe déjà : $OUT" >&2
  exit 1
fi

mkdir -p "$ROOT/reports/img"
sed -e "s/{{DAY}}/$DAY/g" -e "s/{{DATE}}/$DATE/g" -e "s|{{TITLE}}|$TITLE|g" \
  "$ROOT/templates/REPORT_TEMPLATE.md" > "$OUT"

echo "Rapport créé : reports/$(basename "$OUT")"
echo "Lab associé  : labs/$(basename "$LAB_FILE")"
