# /sdd-review — Revisión estricta

Lee `AGENTS.md`. Delega en el rol `reviewer` (subagente con prompt «Lee
`harness/agents/reviewer.md` y actúa según ese rol siguiendo
`harness/workflows/review.md`», o tú mismo si no hay subagentes) sobre la
feature en `under_review`. El veredicto se escribe en
`harness/specs/NNN-<nombre>/review.md`. Reporta al humano solo PASS/FAIL
por lente y la referencia al archivo.
