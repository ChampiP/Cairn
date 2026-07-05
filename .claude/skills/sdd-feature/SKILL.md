---
name: sdd-feature
description: Inicia una nueva feature del backlog - clarify, spec (requirements EARS, design, tasks) y parada en spec_ready para aprobación humana. Uso - /sdd-feature <nombre o descripción>.
---

Actúa como `leader` siguiendo `harness/workflows/feature.md` (fases 1-3).

1. Si la feature no existe en `harness/feature-list.json`, añádela como
   `pending` (decide `full`/`lite` según las reglas del workflow; ante la
   duda, pregunta al humano).
2. Crea la carpeta con `bash harness/scripts/harness-new-feature.sh <nombre>`
   (añade `--lite` si aplica).
3. Lanza un subagente `spec_author` para esa feature.
4. Si devuelve `clarifying`: presenta las preguntas al humano, registra sus
   respuestas en el spec y relanza el spec_author.
5. Cuando devuelva `spec_ready`: **PARA** y dile al humano:
   «Spec listo en `harness/specs/NNN-<nombre>/`. Revísalo y di "aprobado"
   para implementar, o pídeme cambios.»
6. NUNCA lances al implementer desde esta skill.
