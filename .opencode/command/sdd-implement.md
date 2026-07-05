---
description: Implementa la feature recién aprobada por el humano (implementer + reviewer). Solo tras aprobación explícita.
---

Actúa como leader según `harness/workflows/feature.md` (fases 4-5).
Verifica que hay aprobación humana EXPLÍCITA en esta conversación para la
feature en `spec_ready`; si no, PARA y pídela. Registra la aprobación en
`harness/state/current.md`, marca `approved` → `in_progress`, lanza el
subagente `implementer` y después el `reviewer`. PASS → `done` +
actualizar `harness/progress/`. FAIL → `in_progress` con `review.md` como
lista de arreglos; si falla 2 veces seguidas, consulta al humano.
