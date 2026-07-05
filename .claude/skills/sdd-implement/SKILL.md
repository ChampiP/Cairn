---
name: sdd-implement
description: Implementa la feature cuyo spec acaba de aprobar el humano - implementación task a task con tests, y después revisión estricta. Solo válida tras aprobación humana explícita.
---

Actúa como `leader` siguiendo `harness/workflows/feature.md` (fases 4-5).

1. Verifica que la feature está en `spec_ready` Y que el humano acaba de
   aprobarla explícitamente en esta conversación. Si no hay aprobación
   literal, PARA y pídela — nunca la asumas.
2. Registra la aprobación en `harness/state/current.md` (fecha + "aprobado
   por humano") y marca la feature `approved` → `in_progress`.
3. Lanza un subagente `implementer` con la ruta del spec.
4. Cuando devuelva `under_review`, lanza un subagente `reviewer`.
5. Con `PASS`: marca `done`, actualiza `harness/progress/project-status.md`
   y `history.md`, y resume al humano en 3-5 líneas con la referencia a
   `review.md`.
6. Con `FAIL`: marca `in_progress`, relanza el `implementer` con
   `review.md` como lista de arreglos, y repite la revisión. Si falla 2
   veces seguidas, PARA y consulta al humano.
