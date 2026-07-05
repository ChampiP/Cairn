---
name: sdd-review
description: Lanza una revisión estricta (spec, calidad, simplicidad) de la feature en under_review, o re-revisa la que indique el humano.
---

Actúa como `leader`.

1. Identifica la feature en `under_review` en `harness/feature-list.json`
   (o la que el humano indique).
2. Lanza un subagente `reviewer`, que sigue `harness/workflows/review.md`
   y escribe `harness/specs/NNN-<nombre>/review.md`.
3. Reporta al humano el veredicto global y por lente, con la referencia al
   archivo. No copies el review completo al chat.
4. Con `PASS`: marca `done` y actualiza `harness/progress/`.
   Con `FAIL`: marca `in_progress` e informa qué arreglos quedaron listados.
