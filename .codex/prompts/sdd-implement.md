# /sdd-implement — Implementar la feature aprobada

Lee `AGENTS.md` y `harness/workflows/feature.md` (fases 4-5). Verifica que
hay aprobación humana EXPLÍCITA en esta conversación para la feature en
`spec_ready`; si no, PARA y pídela. Regístrala en
`harness/state/current.md`, marca `approved` → `in_progress` y delega en
el rol `implementer` y después en el `reviewer` (subagentes con prompt
«Lee `harness/agents/<rol>.md` y actúa según ese rol», o tú mismo en
secuencia — NUNCA mezclando ambos roles a la vez: primero implementas
según implementer.md, luego revisas según reviewer.md con ojos frescos).
PASS → `done` + actualizar `harness/progress/`. FAIL → `in_progress` con
`review.md` como lista de arreglos; si falla 2 veces, consulta al humano.
