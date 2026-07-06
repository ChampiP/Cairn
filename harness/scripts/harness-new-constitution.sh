#!/usr/bin/env bash
# harness-new-constitution.sh — Crea harness/constitution.md y
# decisions/ADR-0000-adopcion-del-harness.md desde plantillas (si no existen).
# Lo invoca el founder (o el install.sh). No se ejecuta si ya existen.
# Uso: bash harness/scripts/harness-new-constitution.sh
set -u
HARNESS_DIR="$(cd "$(dirname "$0")/.." && pwd)"

CONSTIT="$HARNESS_DIR/constitution.md"
ADR0="$HARNESS_DIR/decisions/ADR-0000-adopcion-del-harness.md"

mkdir -p "$HARNESS_DIR/decisions"

if [ ! -f "$CONSTIT" ]; then
  cp "$HARNESS_DIR/templates/constitution.template.md" "$CONSTIT"
  echo "[OK] Creado $CONSTIT desde plantilla (con placeholders <...>)"
else
  echo "[WARN] $CONSTIT ya existe — se conserva"
fi

if [ ! -f "$ADR0" ]; then
  cp "$HARNESS_DIR/templates/adr-0000-adopcion.template.md" "$ADR0"
  today=$(date +%Y-%m-%d)
  sed -i.bak "s/<AAAA-MM-DD>/$today/g" "$ADR0" 2>/dev/null || sed "s/<AAAA-MM-DD>/$today/g" "$ADR0" > "${ADR0}.tmp" && mv "${ADR0}.tmp" "$ADR0"
  rm -f "$ADR0.bak"
  echo "[OK] Creado $ADR0 en estado \"propuesto\""
else
  echo "[WARN] $ADR0 ya existe — se conserva"
fi

echo ""
echo "Siguiente paso: el humano (asistido por el founder) rellena la"
echo "constitución; el founder promueve el ADR-0000 a \"aceptado\" al firmar."