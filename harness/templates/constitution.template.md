# Constitución de <PROJECT_NAME>

> Este archivo es **la ley del proyecto**. Todo agente (humano o IA) que
> trabaje en este repositorio la acata. Los reviewers rechazan trabajo que
> viole cualquier artículo. Los artículos se citan por número: `Art. II.3`.
>
> Solo el humano puede modificar la constitución. Todo cambio se registra
> en el changelog al pie con nueva versión.

---

## Art. I — Proceso (NO NEGOCIABLE)

1. **Nada de código sin spec aprobado.** Ninguna feature se implementa sin
   `spec.md`, `plan.md` y `tasks.md` aprobados por el humano (excepto features
   `"spec": "lite"`, que requieren solo `tasks.md` aprobado).
2. **La aprobación es humana.** Solo el humano cruza la puerta
   `spec_ready → in_progress` (al aprobar juntos `spec.md`, `plan.md` y
   `tasks.md`). Ningún agente se autoaprueba ni asume aprobación.
3. **El leader no implementa.** El leader orquesta y lanza subagentes; no
   edita código fuente ni tests del proyecto.
4. **El implementer no se autoaprueba.** Todo cambio pasa por revisión
   (rol `reviewer`) antes de marcarse `done`.
5. **El reviewer no edita código.** Señala qué falla con evidencia; no lo
   arregla.
6. **Una feature a la vez.** Máximo una feature en `in_progress`.
7. **No saltar estados.** El ciclo de vida de `agents/leader.md` se respeta
   en orden. `blocked` es el único estado alcanzable desde cualquier otro.
8. **Los resultados viven en disco, no en el chat.** Todo subagente escribe
   su producto en archivos y devuelve solo una referencia (regla
   anti-teléfono-descompuesto).

## Art. II — Simplicidad (código "perezoso")

1. **Reutilizar antes de escribir.** Antes de crear una función, buscar si
   ya existe algo en el proyecto que lo resuelva o casi lo resuelva.
2. **La solución más pequeña que pasa los tests.** Si 20 líneas bastan,
   100 líneas son un defecto.
3. **Prohibidas las abstracciones especulativas.** No crear capas,
   interfaces, patrones ni configuraciones "por si acaso". Se abstrae cuando
   hay ≥2 usos reales, no antes.
4. **Ninguna dependencia nueva sin ADR.** Añadir una librería exige un ADR
   en `decisions/` que justifique por qué la stdlib o el código existente no
   bastan.
5. **Prohibidos los rewrites amplios y las ediciones no relacionadas.** El
   diff toca solo lo que la task exige. Nada de reformateos masivos ni
   "mejoras de paso".
6. **Funciones pequeñas, nombres claros, errores explícitos.** Las
   funciones que pueden fallar lanzan errores nombrados, no devuelven
   valores mudos.
7. **Las convenciones del proyecto mandan** sobre las preferencias del
   agente. Están en `project-profile.md` y, si existe, en
   `harness/calibration/<rol>.md` en estado "activo".
8. **Cambios de arquitectura solo con aprobación explícita.** Un agente
   puede *proponer* un cambio de arquitectura (vía ADR en borrador), nunca
   aplicarlo sin que el humano lo apruebe.

## Art. III — Honestidad

1. **No ocultar tests rojos.** Si un test falla, se reporta con su output
   real.
2. **Nada es `done` sin evidencia ejecutada.** "Funciona" se demuestra con
   output de tests en `implementation-log.md` (y sección Veredicto
   `PASS` del reviewer), no se afirma.
3. **Documentar supuestos.** Todo supuesto no confirmado se anota en el
   archivo de la fase correspondiente.
4. **Bloqueado = parar y reportar.** Si una herramienta falla o el spec no
   alcanza, no se improvisan workarounds: estado `blocked` + razón escrita
   en `state/current.md`.

## Art. IV — Memoria

1. **Toda decisión estructural genera un ADR** en `decisions/ADR-NNNN-*.md`:
   arquitectura, modelo de datos, dependencias, seguridad, convenciones,
   o cualquier cosa que afecte a más de una feature o al largo plazo.
   Los ADRs propuestos por agentes quedan en estado `propuesto` hasta que
   el humano los aprueba.
2. **Las decisiones locales de una feature** quedan en su `plan.md`,
   incluyendo al menos una alternativa descartada y por qué.
3. **El "por qué" siempre queda en disco.** Un agente futuro debe poder
   responder "¿por qué se hizo así?" sin acceso a ningún chat.
4. **El estado vivo se mantiene al día**: `state/current.md` durante la
   sesión; al cerrarla, una nueva entrada al final de `state/history.md`.

## Art. V — Crítica

1. **Cuestionar antes de obedecer.** Si un pedido es ambiguo, el agente
   formula preguntas cerradas (sección Clarificaciones en `spec.md` o en
   `constitution.md` durante la fundación) en lugar de inventar.
2. **Los reviewers rechazan con evidencia.** Prohibido el "looks good": todo
   veredicto cita archivos, líneas y requirements concretos.
3. **Desacuerdo documentado.** Si un agente cree que el spec o una regla
   lleva a mal resultado, lo dice por escrito antes de ejecutar; la decisión
   final es del humano.

---

## Secciones editables por el proyecto

> El founder rellena lo siguiente con el humano durante la fundación.
> Lo que no aplique se marca "no aplica", nunca se borra la sección.

### Stack y alcance

<STACK_Y_ALCANCE><!-- p. ej. lenguaje versión, framework, gestor, almacenamiento, tipo (CLI/web/API/lib) -->

### Restricciones de seguridad

<RESTRICCIONES_SEGURIDAD><!-- p. ej. "toda feature que toque auth o datos de usuario exige revisión de seguridad explícita en el Veredicto" -->

### Gates de calidad (adicionales a los no negociables)

<GATES_CALIDAD><!-- p. ej. "cobertura mínima X%", "lint obligatorio en CI", etc. -->

### Politica de dependencias

<POLITICA_DEPENDENCIAS><!-- p. ej. "ninguna dependencia nueva sin ADR aceptado por el humano" -->

---

## Governance

Esta constitución **supera a cualquier otra práctica** del proyecto. Cualquier
ambigüedad entre un ADR, un plan.md o un código existente y esta constitución
se resuelve a favor de la constitución. Las modificaciones requieren
documentación del cambio, aprobación humana explícita y plan de migración
cualquier artefacto previamente generado.

**Version**: 1.0.0 | **Ratified**: <AAAA-MM-DD> | **Last Amended**: <AAAA-MM-DD>

| Versión | Fecha | Cambio |
|---------|-------|--------|
| 1.0.0   | <AAAA-MM-DD> | Creación inicial por el humano, asistido por el founder. |