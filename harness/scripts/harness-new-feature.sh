#!/usr/bin/env bash
# harness-new-feature.sh — Crea harness/specs/NNN-<nombre>/ desde las plantillas.
# Uso: bash harness/scripts/harness-new-feature.sh <nombre-kebab-case> [--lite]
set -u
HARNESS_DIR="$(cd "$(dirname "$0")/.." && pwd)"

NAME="${1:-}"
LITE="${2:-}"
if [ -z "$NAME" ]; then
  echo "Uso: harness-new-feature.sh <nombre-kebab-case> [--lite]" >&2
  exit 1
fi
if ! echo "$NAME" | grep -Eq '^[a-z0-9][a-z0-9-]*$'; then
  echo "[FAIL] El nombre debe ser kebab-case: minúsculas, números y guiones." >&2
  exit 1
fi

# Siguiente número NNN según las carpetas existentes
LAST=$(ls -1 "$HARNESS_DIR/specs" 2>/dev/null | grep -E '^[0-9]{3}-' | sort | tail -1 | cut -c1-3)
if [ -z "$LAST" ]; then NEXT=1; else NEXT=$((10#$LAST + 1)); fi
NNN=$(printf "%03d" "$NEXT")
DIR="$HARNESS_DIR/specs/$NNN-$NAME"

if [ -d "$DIR" ]; then
  echo "[FAIL] Ya existe $DIR" >&2
  exit 1
fi
mkdir -p "$DIR"

TODAY=$(date +%Y-%m-%d)
copy_tpl() { # $1=template  $2=destino
  sed -e "s/<NNN-nombre>/$NNN-$NAME/g" -e "s/<AAAA-MM-DD>/$TODAY/g" \
    "$HARNESS_DIR/templates/$1" > "$DIR/$2"
}

copy_tpl tasks.template.md tasks.md
if [ "$LITE" != "--lite" ]; then
  copy_tpl spec.template.md spec.md
  copy_tpl plan.template.md plan.md
fi

echo "[OK] Creado $DIR"
ls -1 "$DIR" | sed 's/^/       /'
echo ""
echo "Siguiente paso: añade la feature a harness/feature-list.json con"
echo "status \"pending\" y spec \"$([ "$LITE" = "--lite" ] && echo lite || echo full)\"."
echo "El leader lanzará el spec_author y después el planner en cadena."
