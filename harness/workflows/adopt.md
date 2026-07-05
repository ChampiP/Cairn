# Workflow: adopción del harness (rol: intake)

> Primera tarea al instalar el harness en cualquier proyecto. Produce la
> memoria base. NO se toca código en esta fase.

## Rama A — Proyecto existente (hay código)

1. **Inspección** (sin modificar nada):
   - Árbol de carpetas y responsabilidad de cada una.
   - Archivos de paquetes/config → stack, gestor, comandos reales de
     test/build/lint (verifica que existan en scripts/Makefile/CI, no inventes).
   - Docs existentes y muestras de código → convenciones de facto.
2. **Escribe `project-profile.md`** completo (todas las secciones, sin `<...>`).
   Marca supuestos como "supuesto:" explícito.
3. **Rellena `commands`** en `feature-list.json`.
4. **Inventario de features existentes**: 5-15 entradas de grano grueso con
   `status: "done"` y `"spec": "lite"` en `feature-list.json` (sin crear
   carpetas de spec retroactivas).
5. **Riesgos y gaps**: sección "Estado actual" del profile — deuda técnica,
   zonas sin tests, docs faltantes.
6. **ADR de facto**: si la arquitectura actual refleja una decisión
   importante no escrita, créala como `ADR-0001-*` (estado: "aceptado,
   documentado retroactivamente").
7. **Propuesta de arranque**: añade 1 feature `pending` — la primera mejora
   nueva pedida por el humano, o una feature de limpieza del gap más grave.
8. Actualiza `state/current.md` y reporta: `profile_ready -> harness/project-profile.md`.

## Rama B — Proyecto nuevo (repo vacío o casi)

1. **Entrevista corta al humano** (preguntas cerradas, estilo clarify):
   - ¿Qué construimos y para quién?
   - ¿Stack? (lenguaje, framework, gestor de paquetes)
   - ¿Tipo? (CLI, web, API, librería)
   - ¿Convenciones que ya sepa que quiere? (linter, framework de tests)
2. **Escribe `project-profile.md`** con las respuestas. Los comandos de
   test/build se definen aquí aunque aún no exista código.
3. **Backlog inicial**: con el humano, 3-8 features `pending` en
   `feature-list.json`, ordenadas. La primera debería ser el esqueleto
   mínimo ejecutable del proyecto (estructura + un test que pasa).
4. **Constitución**: revisa con el humano si algún artículo necesita ajuste
   para este proyecto (solo el humano la edita).
5. Reporta igual que la rama A. La primera feature sigue el ciclo normal
   de `workflows/feature.md` — sin excepciones por ser "el setup".

## Puerta de salida

La adopción termina cuando el humano revisa `project-profile.md` y lo da
por bueno. Hasta entonces, nada de specs ni código.
