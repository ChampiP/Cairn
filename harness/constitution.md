# Constitución del proyecto

> Este archivo es **la ley**. Todo agente (humano o IA) que trabaje en este
> repositorio la acata. Los reviewers rechazan trabajo que viole cualquier
> artículo. Los artículos se citan por número: `Art. II.3`.
>
> Solo el humano puede modificar la constitución. Todo cambio se registra
> en el changelog al pie con nueva versión.

---

## Art. I — Proceso

1. **Nada de código sin spec aprobado.** Ninguna feature se implementa sin
   `requirements.md`, `design.md` y `tasks.md` aprobados por el humano
   (excepto features `"spec": "lite"`, que requieren solo `tasks.md` aprobado).
2. **La aprobación es humana.** Solo el humano cruza la puerta
   `spec_ready → approved`. Ningún agente se autoaprueba ni asume aprobación.
3. **El implementer no se autoaprueba.** Todo cambio pasa por revisión antes
   de marcarse `done`.
4. **El reviewer no edita código.** Señala qué falla con evidencia; no lo arregla.
5. **Una feature a la vez.** Máximo una feature en `in_progress`.
6. **No saltar estados.** El ciclo de vida de `workflows/feature.md` se
   respeta en orden. `blocked` es el único estado alcanzable desde cualquier otro.
7. **Los resultados viven en disco, no en el chat.** Todo subagente escribe
   su producto en archivos y devuelve solo la referencia (regla
   anti-teléfono-descompuesto).

## Art. II — Simplicidad (código "perezoso")

1. **Reutilizar antes de escribir.** Antes de crear una función, buscar si ya
   existe algo en el proyecto que lo resuelva o casi lo resuelva.
2. **La solución más pequeña que pasa los tests.** Si 20 líneas bastan,
   100 líneas son un defecto.
3. **Prohibidas las abstracciones especulativas.** No crear capas, interfaces,
   patrones ni configuraciones "por si acaso". Se abstrae cuando hay ≥2 usos
   reales, no antes.
4. **Ninguna dependencia nueva sin ADR.** Añadir una librería exige un ADR
   que justifique por qué la stdlib o el código existente no bastan.
5. **Prohibidos los rewrites amplios y las ediciones no relacionadas.**
   El diff toca solo lo que la task exige. Nada de reformateos masivos ni
   "mejoras de paso".
6. **Funciones pequeñas, nombres claros, errores explícitos.** Las funciones
   que pueden fallar lanzan errores nombrados, no devuelven valores mudos.
7. **Las convenciones del proyecto mandan** sobre las preferencias del agente.
   Están en `project-profile.md`.
8. **Cambios de arquitectura solo con aprobación explícita.** Un agente puede
   *proponer* un cambio de arquitectura (vía ADR en borrador), nunca aplicarlo
   sin que el humano lo apruebe.

## Art. III — Honestidad

1. **No ocultar tests rojos.** Si un test falla, se reporta con su output real.
2. **Nada es `done` sin evidencia ejecutada.** "Funciona" se demuestra con
   output de tests en `implementation-log.md`, no se afirma.
3. **Documentar supuestos.** Todo supuesto no confirmado se anota en el
   archivo de la fase correspondiente.
4. **Bloqueado = parar y reportar.** Si una herramienta falla o el spec no
   alcanza, no se improvisan workarounds: estado `blocked` + razón escrita.

## Art. IV — Memoria

1. **Toda decisión estructural genera un ADR** en `decisions/ADR-NNNN-*.md`:
   arquitectura, modelo de datos, dependencias, seguridad, convenciones,
   o cualquier cosa que afecte a más de una feature o al largo plazo.
2. **Las decisiones locales de una feature** quedan en su `design.md`,
   incluyendo al menos una alternativa descartada y por qué.
3. **El "por qué" siempre queda en disco.** Un agente futuro debe poder
   responder "¿por qué se hizo así?" sin acceso a ningún chat.
4. **El estado vivo se mantiene al día**: `state/current.md` durante la
   sesión, `state/handoff.md` al cerrarla o cambiar de herramienta.

## Art. V — Crítica

1. **Cuestionar antes de obedecer.** Si un pedido es ambiguo, el agente hace
   preguntas de clarificación (ver `workflows/feature.md`) en lugar de inventar.
2. **Los reviewers rechazan con evidencia.** Prohibido el "looks good": todo
   veredicto cita archivos, líneas y requirements concretos.
3. **Desacuerdo documentado.** Si un agente cree que el spec o una regla
   lleva a mal resultado, lo dice por escrito antes de ejecutar; la decisión
   final es del humano.

---

## Versión

**1.0.0** — Constitución inicial.

| Versión | Fecha | Cambio |
|---------|-------|--------|
| 1.0.0   | 2026-07-05 | Creación inicial. |
