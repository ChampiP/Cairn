#!/usr/bin/env bash
# harness-validate.sh — Valida la consistencia del harness:
#   estados válidos, máx. 1 feature activa, specs presentes según estado,
#   y corre el comando de test del proyecto si está configurado.
# Uso: bash harness/scripts/harness-validate.sh
set -u
HARNESS_DIR="$(cd "$(dirname "$0")/.." && pwd)"
ROOT_DIR="$(dirname "$HARNESS_DIR")"
GREEN='\033[0;32m'; RED='\033[0;31m'; YELLOW='\033[0;33m'; NC='\033[0m'
ok()   { printf "${GREEN}[OK]${NC}    %s\n" "$1"; }
warn() { printf "${YELLOW}[WARN]${NC}  %s\n" "$1"; }
fail() { printf "${RED}[FAIL]${NC}  %s\n" "$1"; EXIT_CODE=1; }
EXIT_CODE=0

if command -v python3 >/dev/null 2>&1; then PY=python3
elif command -v python >/dev/null 2>&1; then PY=python
else PY=""; fi

echo "── 1. Estructura ─────────────────────────────────────"
bash "$HARNESS_DIR/scripts/harness-init.sh" >/dev/null 2>&1 && ok "harness-init.sh verde" || fail "harness-init.sh falló (córrelo para ver el detalle)"

echo ""
echo "── 2. Consistencia de feature-list.json ──────────────"
if [ -z "$PY" ]; then
  warn "Sin python disponible: se omite la validación de JSON"
else
  "$PY" - "$HARNESS_DIR" <<'EOF'
import json, os, sys
harness = sys.argv[1]
code = 0
def fail(msg):
    global code
    print(f"[FAIL]  {msg}"); code = 1

try:
    data = json.load(open(os.path.join(harness, "feature-list.json"), encoding="utf-8"))
except Exception as e:
    print(f"[FAIL]  feature-list.json ilegible: {e}"); sys.exit(1)

valid = set(data.get("rules", {}).get("estados_validos", []))
feats = data.get("features", [])
active = [f for f in feats if f.get("status") in ("in_progress", "under_review", "approved")]
if len(active) > 1:
    fail(f"Hay {len(active)} features activas (máximo 1): " + ", ".join(f.get("name","?") for f in active))

specs_dir = os.path.join(harness, "specs")
existing = os.listdir(specs_dir) if os.path.isdir(specs_dir) else []
def spec_folder(name):
    return next((d for d in existing if d[4:] == name or d == name), None)

ids = set()
for f in feats:
    fid, name, st = f.get("id"), f.get("name", "?"), f.get("status")
    if fid in ids: fail(f"id duplicado: {fid}")
    ids.add(fid)
    if st not in valid:
        fail(f"feature #{fid} ({name}): estado inválido '{st}'")
    if f.get("spec", "full") not in ("full", "lite"):
        fail(f"feature #{fid} ({name}): spec inválido '{f.get('spec')}'")
    # Features que ya dejaron pending necesitan carpeta de spec
    # (excepto inventario retroactivo: done+lite sin carpeta se tolera)
    needs = {"clarifying", "spec_ready", "approved", "in_progress", "under_review"}
    if st in needs or (st == "done" and f.get("spec", "full") == "full"):
        d = spec_folder(name)
        if not d:
            fail(f"feature #{fid} ({name}) en '{st}' sin carpeta en harness/specs/")
            continue
        required = ["tasks.md"] if f.get("spec") == "lite" else ["requirements.md", "design.md", "tasks.md"]
        if st in ("under_review", "done"):
            required.append("implementation-log.md")
        if st == "done":
            required.append("review.md")
        for r in required:
            if not os.path.isfile(os.path.join(specs_dir, d, r)):
                fail(f"feature #{fid} ({name}) en '{st}' sin specs/{d}/{r}")

if code == 0:
    print(f"[OK]    feature-list.json consistente ({len(feats)} features)")
sys.exit(code)
EOF
  [ $? -ne 0 ] && EXIT_CODE=1
fi

echo ""
echo "── 3. Tests del proyecto ─────────────────────────────"
TEST_CMD=""
if [ -n "$PY" ]; then
  TEST_CMD=$("$PY" -c "import json;print(json.load(open('$HARNESS_DIR/feature-list.json',encoding='utf-8')).get('commands',{}).get('test',''))" 2>/dev/null)
fi
if [ -n "$TEST_CMD" ]; then
  echo "Ejecutando: $TEST_CMD"
  if (cd "$ROOT_DIR" && eval "$TEST_CMD"); then ok "Tests del proyecto verdes"
  else fail "Tests del proyecto en rojo"; fi
else
  warn "Sin comando de test configurado en feature-list.json (commands.test)"
fi

echo ""
if [ $EXIT_CODE -eq 0 ]; then ok "Harness consistente."
else fail "Harness inconsistente. Resuelve los [FAIL] antes de continuar."; fi
exit $EXIT_CODE
