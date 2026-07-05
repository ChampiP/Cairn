#!/usr/bin/env bash
# harness-status.sh — Imprime el estado del proyecto y de las features.
# Uso: bash harness/scripts/harness-status.sh
set -u
HARNESS_DIR="$(cd "$(dirname "$0")/.." && pwd)"

# Intérprete disponible para leer JSON (python3 > python > node)
if command -v python3 >/dev/null 2>&1; then PY=python3
elif command -v python >/dev/null 2>&1; then PY=python
else PY=""; fi

echo "══ Estado del harness ═══════════════════════════════"
if [ -n "$PY" ]; then
  "$PY" - "$HARNESS_DIR/feature-list.json" <<'EOF'
import json, sys
data = json.load(open(sys.argv[1], encoding="utf-8"))
print(f"Proyecto: {data.get('project', '?')}")
cmds = data.get("commands", {})
print(f"Comandos: test='{cmds.get('test','')}' build='{cmds.get('build','')}' lint='{cmds.get('lint','')}'")
feats = data.get("features", [])
if not feats:
    print("Features: (ninguna registrada)")
else:
    print(f"Features ({len(feats)}):")
    for f in feats:
        marker = "→" if f.get("status") in ("clarifying","spec_ready","approved","in_progress","under_review") else " "
        print(f"  {marker} #{f.get('id')} [{f.get('status','?'):12}] {f.get('name','?')} ({f.get('spec','full')})")
    done = sum(1 for f in feats if f.get("status") == "done")
    print(f"Completadas: {done}/{len(feats)}")
EOF
elif command -v node >/dev/null 2>&1; then
  node -e '
const d = require(process.argv[1]);
console.log("Proyecto: " + (d.project || "?"));
const f = d.features || [];
if (!f.length) console.log("Features: (ninguna registrada)");
else f.forEach(x => console.log(`  #${x.id} [${x.status}] ${x.name} (${x.spec || "full"})`));
console.log("Completadas: " + f.filter(x => x.status === "done").length + "/" + f.length);
' "$HARNESS_DIR/feature-list.json"
else
  echo "(sin python ni node: mostrando JSON crudo)"
  cat "$HARNESS_DIR/feature-list.json"
fi

echo ""
echo "══ Sesión actual (state/current.md) ═════════════════"
grep -E '^\- \*\*' "$HARNESS_DIR/state/current.md" 2>/dev/null || echo "(sin datos)"

echo ""
echo "══ Último handoff ═══════════════════════════════════"
sed -n '/## Último handoff/,$p' "$HARNESS_DIR/state/handoff.md" 2>/dev/null | grep -E '^\- \*\*' || echo "(sin datos)"
