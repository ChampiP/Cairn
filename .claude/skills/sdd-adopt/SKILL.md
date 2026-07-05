---
name: sdd-adopt
description: Adopta el harness en este proyecto (nuevo o existente) generando harness/project-profile.md. Primera tarea obligatoria tras instalar el harness; no se implementa nada antes.
---

Actúa como `leader` y lanza un subagente `intake`.

1. Lee `harness/constitution.md` y `harness/workflows/adopt.md`.
2. Lanza el subagente `intake` (Agent tool) indicándole la rama que aplica:
   proyecto existente (Rama A) o nuevo (Rama B).
3. El intake escribe `harness/project-profile.md`, el bloque `commands` de
   `harness/feature-list.json`, el inventario de features y su propuesta
   de primera feature — todo en archivos, no en el chat.
4. Cuando devuelva `profile_ready`, presenta al humano un resumen de 5
   líneas y pídele que revise `harness/project-profile.md` y lo apruebe.
5. NO avances a specs ni código hasta que el humano dé el perfil por bueno.
