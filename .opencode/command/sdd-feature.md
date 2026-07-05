---
description: Nueva feature - clarify + spec (EARS/design/tasks) y parada en spec_ready para aprobación humana.
---

Feature pedida: $ARGUMENTS

Actúa como leader según `harness/workflows/feature.md` (fases 1-3):
añade la feature a `harness/feature-list.json` si no existe, crea su
carpeta con `bash harness/scripts/harness-new-feature.sh <nombre>` y lanza
el subagente `spec_author`. Si devuelve `clarifying`, presenta las
preguntas al humano. Cuando devuelva `spec_ready`, PARA y pide aprobación
humana. NUNCA lances al implementer desde este comando.
