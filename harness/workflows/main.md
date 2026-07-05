# Workflow principal — ¿qué toca hacer ahora?

> Punto de entrada del leader. Recorre este árbol de arriba a abajo y
> ejecuta la PRIMERA rama que aplique.

## Árbol de decisión

1. **¿`project-profile.md` tiene placeholders `<...>`?**
   → El harness está recién instalado. Ejecuta `workflows/adopt.md`
   (rol `intake`). No se implementa nada antes de esto.

2. **¿Hay un handoff pendiente en `state/handoff.md` más reciente que
   `state/current.md`?**
   → Retoma según `workflows/handoff.md` (sección "Cómo retomar").

3. **¿Hay una feature en `blocked`?**
   → Reporta la razón al humano y espera instrucciones.

4. **¿Hay una feature en `clarifying`?**
   → Presenta las preguntas de `requirements.md#Clarificaciones` al humano.
   Con las respuestas, relanza `spec_author`.

5. **¿Hay una feature en `spec_ready`?**
   → **PUERTA HUMANA.** Pide al humano que lea `specs/NNN-*/` y diga
   "aprobado" o pida cambios. No avances sin eso.

6. **¿Hay una feature en `approved`?**
   → Márcala `in_progress` y lanza `implementer`.

7. **¿Hay una feature en `in_progress`?**
   → Sesión interrumpida o fixes de review en curso. Pregunta al humano si
   se reanuda el `implementer` o se aborta.

8. **¿Hay una feature en `under_review`?**
   → Lanza `reviewer`. Con PASS: marca `done`, actualiza
   `progress/project-status.md` y `progress/history.md`. Con FAIL: marca
   `in_progress` y relanza `implementer` con `review.md` como entrada.

9. **¿Hay features `pending` y el humano pidió avanzar?**
   → Toma la de menor `id` y ejecuta `workflows/feature.md` (rol `spec_author`).

10. **¿Nada de lo anterior?**
    → Informa el estado (usa `scripts/harness-status.sh`) y pregunta al
    humano qué quiere hacer. Nunca inventes trabajo.

## Regla transversal

En cualquier punto: mantén `state/current.md` actualizado y respeta la
constitución. Ante la duda entre dos interpretaciones, pregunta (Art. V.1).
