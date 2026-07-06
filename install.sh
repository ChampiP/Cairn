#!/usr/bin/env bash
# install.sh — Instala o actualiza Cairn (harness SDD) en el proyecto actual.
#
# Uso:
#   curl -fsSL https://raw.githubusercontent.com/ChampiP/Cairn/main/install.sh | bash
#   bash install.sh --local /ruta/al/repo/cairn
#   bash install.sh --repo usuario/repo [--ref main]
#   bash install.sh --update [--local ... | --repo ...]
#
# Requiere: bash, git, tar. Para --repo (descarga remota) además: curl.
set -euo pipefail

DEFAULT_REPO="ChampiP/Cairn"
DEFAULT_REF="main"

TARGET_DIR="$(pwd)"
MODE="install"
SOURCE_LOCAL=""
SOURCE_REPO=""
SOURCE_REF=""

while [ $# -gt 0 ]; do
  case "$1" in
    --local) SOURCE_LOCAL="$2"; shift 2 ;;
    --repo) SOURCE_REPO="$2"; shift 2 ;;
    --ref) SOURCE_REF="$2"; shift 2 ;;
    --dir) TARGET_DIR="$2"; shift 2 ;;
    --update) MODE="update"; shift ;;
    *) echo "Argumento desconocido: $1" >&2; exit 1 ;;
  esac
done
[ -z "$SOURCE_REPO" ] && [ -z "$SOURCE_LOCAL" ] && SOURCE_REPO="$DEFAULT_REPO"
[ -z "$SOURCE_REF" ] && SOURCE_REF="$DEFAULT_REF"

BOLD='\033[1m'; DIM='\033[2m'; GREEN='\033[0;32m'; YELLOW='\033[0;33m'
RED='\033[0;31m'; CYAN='\033[0;36m'; NC='\033[0m'

step()  { printf "${BOLD}→ %s${NC}\n" "$1"; }
ok()    { printf "  ${GREEN}✓${NC} %s\n" "$1"; }
warn()  { printf "  ${YELLOW}!${NC} %s\n" "$1"; }
fail()  { printf "  ${RED}✗${NC} %s\n" "$1" >&2; exit 1; }

cat <<'BANNER'

  ____      _
 / ___|__ _(_)_ __ _ __
| |   / _` | | '__| '_ \
| |__| (_| | | |  | | | |
 \____\__,_|_|_|  |_| |_|

BANNER
printf "  ${DIM}El harness SDD que recuerda — sdd multi-agente, multi-herramienta${NC}\n\n"

# ── 1. Prerequisitos ──
step "Verificando prerequisitos"
command -v bash >/dev/null 2>&1 && ok "bash $(bash --version | head -1 | grep -oE '[0-9]+\.[0-9]+(\.[0-9]+)?' | head -1)" || fail "bash no disponible"
if command -v git >/dev/null 2>&1; then
  ok "git $(git --version | grep -oE '[0-9]+\.[0-9]+(\.[0-9]+)?' | head -1) — lo usan los agentes para git diff/log"
else
  warn "git no encontrado en PATH — instálalo antes de usar el harness (los agentes lo necesitan)"
fi
if [ -n "$SOURCE_REPO" ]; then
  command -v curl >/dev/null 2>&1 || fail "curl no disponible (necesario para --repo)"
  command -v tar  >/dev/null 2>&1 || fail "tar no disponible"
  ok "curl y tar disponibles para la descarga remota"
fi
echo ""

# ── 2. Resolver el origen ──
WORKDIR=""
cleanup() { [ -n "$WORKDIR" ] && rm -rf "$WORKDIR"; true; }
trap cleanup EXIT

if [ -n "$SOURCE_LOCAL" ]; then
  step "Usando copia local: $SOURCE_LOCAL"
  SRC="$SOURCE_LOCAL"
  [ -d "$SRC/harness" ] || fail "No se encontró harness/ en $SRC"
  ok "Origen válido"
else
  step "Descargando ${SOURCE_REPO}@${SOURCE_REF}"
  WORKDIR="$(mktemp -d)"
  URL="https://codeload.github.com/${SOURCE_REPO}/tar.gz/refs/heads/${SOURCE_REF}"
  curl -fsSL "$URL" -o "$WORKDIR/src.tar.gz" || fail "No se pudo descargar $URL (¿existe el repo/rama?)"
  tar -xzf "$WORKDIR/src.tar.gz" -C "$WORKDIR"
  SRC="$(find "$WORKDIR" -mindepth 1 -maxdepth 1 -type d | head -1)"
  [ -d "$SRC/harness" ] || fail "El tarball descargado no contiene harness/"
  ok "Descarga completa"
fi
echo ""

# ── 3. Rutas del MOTOR (se copian siempre / se sobrescriben en --update) ──
# NOTA: harness/constitution.md NO está aquí — es DATOS (se instala desde
# templates/constitution.template.md si no existe). Lo mismo con
# harness/decisions/ (carpeta) — los ADRs del proyecto son del usuario.
ENGINE_PATHS=(
  "harness/README.md"
  "harness/agents"
  "harness/templates"
  "harness/scripts"
  ".claude/agents"
  ".opencode"
  ".codex"
  "CLAUDE.md"
  "AGENTS.md"
)

# ── 4. Rutas de DATOS (solo se crean si faltan; NUNCA se pisan) ──
# Estas son plantillas de memoria del proyecto: si el usuario ya las
# rellenó o firmó, una --update no las destruye.
DATA_PATHS=(
  "harness/project-profile.md"
  "harness/feature-list.json"
  "harness/state/current.md"
  "harness/state/history.md"
)

ROOT_WRAPPERS=("CLAUDE.md" "AGENTS.md")
ENGINE_COUNT=0
DATA_COUNT=0

copy_path() {
  local rel="$1"
  local from="$SRC/$rel"
  local to="$TARGET_DIR/$rel"
  [ -e "$from" ] || { warn "No existe en el origen: $rel (se omite)"; return; }
  mkdir -p "$(dirname "$to")"
  rm -rf "$to"
  cp -r "$from" "$to"
}

step "Instalando motor (agentes, templates, scripts, adaptadores)"
for p in "${ENGINE_PATHS[@]}"; do copy_path "$p"; ENGINE_COUNT=$((ENGINE_COUNT + 1)); done
ok "$ENGINE_COUNT rutas de motor sincronizadas"

for w in "${ROOT_WRAPPERS[@]}"; do
  from="$SRC/$w"; to="$TARGET_DIR/$w"
  if [ ! -f "$to" ]; then
    cp "$from" "$to"; ok "$w creado"
  elif grep -q "harness/constitution.md" "$to" 2>/dev/null; then
    cp "$from" "$to"; ok "$w actualizado"
  else
    cp "$from" "$to.harness-suggested"
    warn "$w ya existe y no es de Cairn — propuesta en $w.harness-suggested (fusiona a mano)"
  fi
done
echo ""

if [ "$MODE" = "install" ]; then
  step "Inicializando datos del proyecto (solo lo que falte)"
  for p in "${DATA_PATHS[@]}"; do
    to="$TARGET_DIR/$p"
    if [ -e "$to" ]; then
      warn "$p ya existe, se conserva"
    else
      copy_path "$p"; DATA_COUNT=$((DATA_COUNT + 1))
    fi
  done
  ok "$DATA_COUNT archivos de datos inicializados"

  # ── 5. Semillas especiales (constitution + ADR-0000) ──
  step "Inicializando constitución y ADR-0000 semilla (si no existen)"

  # constitution.md — solo se crea si NO existe, copiando la plantilla
  CONSTIT_TARGET="$TARGET_DIR/harness/constitution.md"
  if [ ! -f "$CONSTIT_TARGET" ]; then
    mkdir -p "$(dirname "$CONSTIT_TARGET")"
    cp "$SRC/harness/templates/constitution.template.md" "$CONSTIT_TARGET"
    ok "harness/constitution.md creado desde template (con placeholders <...>)"
  else
    warn "harness/constitution.md ya existe — se conserva (firmar a mano con /sdd-found implícito)"
  fi

  # decisions/ — carpeta vacía + ADR-0000 semilla genérica (no el de Cairn)
  DECISIONS_DIR="$TARGET_DIR/harness/decisions"
  mkdir -p "$DECISIONS_DIR"
  ADR0_TARGET="$DECISIONS_DIR/ADR-0000-adopcion-del-harness.md"
  if [ ! -f "$ADR0_TARGET" ]; then
    cp "$SRC/harness/templates/adr-0000-adopcion.template.md" "$ADR0_TARGET"
    ok "decisions/ADR-0000-adopcion-del-harness.md creado en estado 'propuesto'"
  else
    warn "$ADR0_TARGET ya existe — se conserva"
  fi

  # specs/ y calibration/ — carpetas vacías
  mkdir -p "$TARGET_DIR/harness/specs"
  ok "harness/specs/ creada (vacía)"
  mkdir -p "$TARGET_DIR/harness/calibration"
  ok "harness/calibration/ creada (vacía — el leader la rellenará con puerta humana)"

  # .gitkeep para que las carpetas vacías sobrevivan en git
  : > "$TARGET_DIR/harness/specs/.gitkeep"
  : > "$TARGET_DIR/harness/decisions/.gitkeep"
  : > "$TARGET_DIR/harness/calibration/.gitkeep"
else
  step "Modo --update: sin tocar constitution.md, decisions/, specs/, calibration/, project-profile.md, feature-list.json, state/"
  # En --update solo se asegura de que las carpetas existan (sin .gitkeep agresivo)
  mkdir -p "$TARGET_DIR/harness/specs" "$TARGET_DIR/harness/decisions" "$TARGET_DIR/harness/calibration"
fi
echo ""

echo "${SOURCE_REF}@$(date +%Y-%m-%dT%H:%M:%S) desde ${SOURCE_LOCAL:-$SOURCE_REPO}" > "$TARGET_DIR/harness/VERSION"

if [ -f "$TARGET_DIR/harness/scripts/harness-init.sh" ]; then
  step "Verificando estructura"
  INIT_LOG="$(mktemp)"
  if bash "$TARGET_DIR/harness/scripts/harness-init.sh" > "$INIT_LOG" 2>&1; then
    ok "Estructura consistente"
  else
    warn "harness-init.sh reportó avisos:"
    sed 's/^/    /' "$INIT_LOG"
  fi
  rm -f "$INIT_LOG"
fi

echo ""
printf "${GREEN}${BOLD}✓ Cairn instalado (%s)${NC}\n\n" "$MODE"
printf "${BOLD}Siguiente paso:${NC}\n"
printf "  Abre este proyecto con tu agente (Claude Code, OpenCode o Codex)\n"
printf "  y dile en lenguaje natural:\n\n"
printf "    ${CYAN}«redacta la constitución del proyecto»${NC}\n\n"
printf "  ${DIM}El leader (forzado por AGENTS.md/CLAUDE.md) lanzará el founder y fluirá todo.${NC}\n"
printf "  ${DIM}Sin comandos / — el agente sabe el flujo desde el prompt base.${NC}\n"
printf "Documentación completa: ${DIM}harness/README.md${NC}\n"