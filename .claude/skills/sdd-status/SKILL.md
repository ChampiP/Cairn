---
name: sdd-status
description: Muestra el estado del proyecto - features, estados, sesión activa y último handoff.
---

1. Ejecuta `bash harness/scripts/harness-status.sh` y muestra el resultado.
2. Ejecuta `bash harness/scripts/harness-validate.sh`; si hay [FAIL],
   explica al humano qué inconsistencia hay y qué la arreglaría.
3. Si hay una feature esperando acción humana (`clarifying` o `spec_ready`),
   recuérdaselo explícitamente al humano: qué archivo leer y qué decidir.
