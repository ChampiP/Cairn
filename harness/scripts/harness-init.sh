#!/usr/bin/env bash
# harness-init.sh — Verifica la estructura del harness y crea carpetas que falten.
# Uso: bash harness/scripts/harness-init.sh
set -u

HARNESS_DIR="$(cd "$(dirname "$0")/.." && pwd)"
ROOT_DIR="$(dirname "$HARNESS_DIR")"
GREEN='\033[0;32m'; RED='\033[0;31m'; YELLOW='\033[0;33m'; NC='\033[0m'
ok()   { printf "${GREEN}[OK]${NC}    %s\n" "$1"; }
warn() { printf "${YELLOW}[WARN]${NC}  %s\n" "$1"; }
fail() { printf "${RED}[FAIL]${NC}  %s\n" "$1"; EXIT_CODE=1; }
EXIT_CODE=0

echo "── Carpetas del harness ──────────────────────────────"
for d in state specs decisions calibration agents templates scripts; do
  if [ -d "$HARNESS_DIR/$d" ]; then ok "harness/$d/"
  else mkdir -p "$HARNESS_DIR/$d" && ok "harness/$d/ (creada)"; fi
done

echo ""
echo "── Archivos requeridos (motor) ──────────────────────"
for f in README.md project-profile.md feature-list.json \
         state/current.md state/history.md \
         agents/leader.md agents/founder.md agents/spec_author.md \
         agents/planner.md agents/implementer.md agents/reviewer.md; do
  if [ -f "$HARNESS_DIR/$f" ]; then ok "harness/$f"
  else fail "Falta harness/$f"; fi
done

echo ""
echo "── Adaptadores en la raíz ────────────────────────────"
[ -f "$ROOT_DIR/AGENTS.md" ] && ok "AGENTS.md" || warn "Falta AGENTS.md (Codex/OpenCode no encontrarán el harness)"
[ -f "$ROOT_DIR/CLAUDE.md" ] && ok "CLAUDE.md" || warn "Falta CLAUDE.md (Claude Code no encontrará el harness)"

echo ""
echo "── Estado del proyecto ───────────────────────────────"
if [ -f "$HARNESS_DIR/constitution.md" ]; then
  if grep -q '<' "$HARNESS_DIR/constitution.md" 2>/dev/null; then
    warn "constitution.md tiene placeholders: el humano debe firmarla (rol founder)"
  else
    ok "constitution.md firmada"
  fi
else
  warn "Falta harness/constitution.md — el founder debe redactarla"
fi

if grep -q '<' "$HARNESS_DIR/project-profile.md" 2>/dev/null; then
  warn "project-profile.md tiene placeholders: el founder debe rellenarlo"
else
  ok "project-profile.md rellenado"
fi

if [ -f "$HARNESS_DIR/decisions/ADR-0000-adopcion-del-harness.md" ]; then
  ok "decisions/ADR-0000-*.md existe (semilla de adopción)"
else
  warn "Falta decisions/ADR-0000-*.md — el founder lo crea al fundar"
fi

echo ""
if [ $EXIT_CODE -eq 0 ]; then ok "Estructura del harness lista."
else fail "Estructura incompleta. Resuelve los [FAIL] antes de continuar."; fi
exit $EXIT_CODE