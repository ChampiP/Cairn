#!/usr/bin/env bash
# install.sh — Instala o actualiza el harness SDD en el proyecto actual.
#
# Uso:
#   bash install.sh --local /ruta/al/repo/harness-sdd      # desde una copia local
#   bash install.sh --repo usuario/harness-sdd [--ref main] # desde GitHub (sin git clone)
#   bash install.sh --update [--local ... | --repo ...]     # actualiza solo el motor
#
# Requiere: bash, tar. Para --repo además: curl.
set -euo pipefail

# Repo por defecto: permite `curl ... | bash` sin argumentos (estilo Spec Kit).
# Se puede sobrescribir con --repo/--ref o --local.
DEFAULT_REPO="TU-USUARIO/TU-REPO"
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

GREEN='\033[0;32m'; YELLOW='\033[0;33m'; RED='\033[0;31m'; NC='\033[0m'
ok()   { printf "${GREEN}[OK]${NC}    %s\n" "$1"; }
info() { printf "         %s\n" "$1"; }
warn() { printf "${YELLOW}[WARN]${NC}  %s\n" "$1"; }
fail() { printf "${RED}[FAIL]${NC}  %s\n" "$1"; exit 1; }

# ── 1. Resolver el origen (una carpeta con harness/, CLAUDE.md, etc.) ──
WORKDIR=""
cleanup() { [ -n "$WORKDIR" ] && rm -rf "$WORKDIR"; }
trap cleanup EXIT

if [ -z "$SOURCE_LOCAL" ] && [ -z "$SOURCE_REPO" ]; then
  SOURCE_REPO="$DEFAULT_REPO"
  [ -z "$SOURCE_REF" ] && SOURCE_REF="$DEFAULT_REF"
  case "$SOURCE_REPO" in
    TU-USUARIO/*) warn "Usando el repo por defecto de ejemplo ($SOURCE_REPO). Pasa --repo <usuario/repo> o --local <ruta>." ;;
  esac
fi
[ -z "$SOURCE_REF" ] && SOURCE_REF="$DEFAULT_REF"

if [ -n "$SOURCE_LOCAL" ]; then
  SRC="$SOURCE_LOCAL"
  [ -d "$SRC/harness" ] || fail "No se encontró harness/ en $SRC"
elif [ -n "$SOURCE_REPO" ]; then
  command -v curl >/dev/null 2>&1 || fail "Se necesita curl para instalar desde --repo"
  WORKDIR="$(mktemp -d)"
  URL="https://codeload.github.com/${SOURCE_REPO}/tar.gz/refs/heads/${SOURCE_REF}"
  info "Descargando $URL"
  curl -fsSL "$URL" -o "$WORKDIR/src.tar.gz" || fail "No se pudo descargar $URL (¿existe el repo/rama?)"
  tar -xzf "$WORKDIR/src.tar.gz" -C "$WORKDIR"
  SRC="$(find "$WORKDIR" -mindepth 1 -maxdepth 1 -type d | head -1)"
  [ -d "$SRC/harness" ] || fail "El tarball descargado no contiene harness/"
else
  fail "Especifica --local <ruta> o --repo <usuario/repo> [--ref <rama>]"
fi

echo "── Instalando harness SDD (modo: $MODE) ──────────────"
info "Origen: $SRC"
info "Destino: $TARGET_DIR"

# ── 2. Rutas del MOTOR (se copian siempre / se sobrescriben en --update) ──
ENGINE_PATHS=(
  "harness/README.md"
  "harness/constitution.md"
  "harness/agents"
  "harness/workflows"
  "harness/templates"
  "harness/scripts"
  ".claude/agents"
  ".claude/skills"
  ".opencode"
  ".codex"
)

# ── 3. Rutas de DATOS (solo se crean si faltan; NUNCA se pisan) ──
DATA_PATHS=(
  "harness/project-profile.md"
  "harness/feature-list.json"
  "harness/state/current.md"
  "harness/state/handoff.md"
  "harness/progress/project-status.md"
  "harness/progress/history.md"
  "harness/decisions"
  "harness/specs"
)

# ── 4. Wrappers de raíz: caso especial por riesgo de colisión ──
ROOT_WRAPPERS=("CLAUDE.md" "AGENTS.md")

copy_path() {
  local rel="$1"
  local from="$SRC/$rel"
  local to="$TARGET_DIR/$rel"
  [ -e "$from" ] || { warn "No existe en el origen: $rel (se omite)"; return; }
  mkdir -p "$(dirname "$to")"
  rm -rf "$to"
  cp -r "$from" "$to"
  ok "$rel"
}

echo ""
echo "── Motor (agentes, workflows, templates, scripts, adaptadores) ──"
for p in "${ENGINE_PATHS[@]}"; do copy_path "$p"; done

echo ""
echo "── Wrappers de raíz ──────────────────────────────────"
for w in "${ROOT_WRAPPERS[@]}"; do
  from="$SRC/$w"
  to="$TARGET_DIR/$w"
  if [ ! -f "$to" ]; then
    cp "$from" "$to"; ok "$w (creado)"
  elif grep -q "harness/constitution.md" "$to" 2>/dev/null; then
    cp "$from" "$to"; ok "$w (actualizado — ya era del harness)"
  else
    cp "$from" "$to.harness-suggested"
    warn "$w ya existe y no es del harness. Propuesta guardada en $w.harness-suggested — fusiónalo a mano."
  fi
done

if [ "$MODE" = "install" ]; then
  echo ""
  echo "── Datos del proyecto (solo si faltan) ───────────────"
  for p in "${DATA_PATHS[@]}"; do
    to="$TARGET_DIR/$p"
    if [ -e "$to" ]; then
      warn "$p ya existe, se conserva sin tocar"
    else
      copy_path "$p"
    fi
  done
else
  info "Modo --update: no se tocan project-profile.md, feature-list.json, specs/, decisions/, state/, progress/"
fi

echo ""
echo "$SOURCE_REF@$(date +%Y-%m-%dT%H:%M:%S) desde ${SOURCE_LOCAL:-$SOURCE_REPO}" > "$TARGET_DIR/harness/VERSION"
ok "harness/VERSION actualizado"

echo ""
if [ -x "$TARGET_DIR/harness/scripts/harness-init.sh" ]; then
  bash "$TARGET_DIR/harness/scripts/harness-init.sh" || true
fi

echo ""
ok "Instalación completa."
info "Siguiente paso: abre el proyecto con tu agente y pide /sdd-adopt (o 'adopta el harness')."
