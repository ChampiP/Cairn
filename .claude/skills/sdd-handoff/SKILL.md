---
name: sdd-handoff
description: Cierra la sesión o prepara el cambio a otra herramienta (OpenCode, Codex) escribiendo el handoff en disco para que el siguiente agente continúe sin perder contexto.
---

Sigue `harness/workflows/handoff.md` sección "Al CERRAR una sesión":

1. Corre `bash harness/scripts/harness-validate.sh` y resuelve o reporta
   los [FAIL].
2. Rellena `harness/state/handoff.md` (fecha, herramienta, qué se hizo,
   qué falta, próximo paso concreto, archivos relevantes, advertencias).
3. Añade la entrada de sesión a `harness/progress/history.md`.
4. Deja `harness/state/current.md` consistente (plantilla si no hay feature
   a medias; punto exacto si la hay).
5. Confirma al humano: «Handoff listo. Puedes abrir el proyecto con
   cualquier herramienta; el siguiente agente retomará desde
   `harness/state/handoff.md`.»
