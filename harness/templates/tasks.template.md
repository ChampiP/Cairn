# Tasks — <NNN-nombre>

- **Fecha**: <AAAA-MM-DD>
- **Basado en**: `plan.md` de esta carpeta
- **Regla**: el `implementer` las ejecuta EN ORDEN, marca `[x]` al completar
  cada una, y corre los tests antes de pasar a la siguiente.

> Redactado por el `planner` después de `plan.md` (mismo estado `pending`
> de la feature). Cada task: discreta, verificable, referencia los
> `R<n>` que cubre y el path del archivo que toca.

## Dependencias (opcional)

<!-- Grafo de dependencias entre tasks. Si todas son secuenciales, omite
   esta sección. Usa [P] para tareas paralelizables. -->

- T2 depende de T1.
- T3 puede correr en paralelo a T2 (`[P]`).

## Lista de tasks

- [ ] T1 — <acción concreta en archivo concreto>. Cubre: R1. Path: `<ruta>`.
- [ ] T2 — <test para T1> (TDD: escribe test ANTES). Cubre: R1. Path: `<ruta>`.
- [ ] [P] T3 — <...>. Cubre: R2. Path: `<ruta>`. Depende de: T2.
- [ ] T4 — <...>. Cubre: R2. Path: `<ruta>`.

## Modo lite (`"spec": "lite"`)

<!-- Si la feature es `"spec": "lite"` (bugs triviales, cambios mínimos que
   no afectan comportamiento público/seguridad/datos/arquitectura): no hay
   spec.md ni plan.md. Cada task lleva SU criterio de éxito:
   "Éxito: <cómo se verifica>". Misma puertas: aprobación humana del
   tasks.md y review antes de done. -->

## Justificaciones de tasks no completadas

<!-- Solo si alguna task queda `[ ]` a propósito: cuál y por qué. -->

(ninguna)