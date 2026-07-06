# Plan — <NNN-nombre>

- **Fecha**: <AAAA-MM-DD>
- **Basado en**: `spec.md` de esta carpeta

> Este archivo define el **CÓMO**: decisiones técnicas, arquitectura y
> acoplamiento al proyecto. Redactado por el `planner` después de que el
> `spec_author` termina `spec.md` (ambos dentro del estado `pending` de
> la feature; no hay estados intermedios en `feature-list.json`).
>
> **NO inventes requirements nuevos**. Si el spec no te alcanza, marca la
> feature `blocked` con la razón.

## Diagrama

```mermaid
<!-- Diagrama que explica CÓMO funciona esta feature y cómo se acopla al
   proyecto. Tipos útiles: flowchart, sequence, state, class.
   Must清晰地 mostrar el flujo principal y las fronteras que no se cruzan. -->

```

## Qué se reutiliza (Art. II.1 — rellenar ANTES de diseñar nada nuevo)

<!-- Funciones/módulos existentes que esta feature aprovecha. Si "nada",
   justificar por qué se buscó y no había. -->

- `<ruta:función>` — <para qué se usa>

## Archivos a tocar

| Archivo | Acción (crear / modificar) | Qué cambia |
|---------|----------------------------|------------|
|         |                            |            |

## Firmas nuevas

<!-- Funciones, clases, endpoints o comandos nuevos, con firma exacta.
   Cada firma referencia el R<n> que cubre. -->

```
<firma>  # cubre R<n>
```

## Manejo de errores

<!-- Qué errores nombrados se lanzan o reutilizan y ante qué condición.
   Prohibido devolver valores mudos cuando algo puede fallar (Art. II.6). -->

- <...>

## Alternativa descartada (mínimo una)

- **Alternativa**: <qué otra forma había>
- **Por qué se descartó**: <razón concreta — normalmente: más
  código/complejidad o viola un Art. de la constitución>

## Qué NO se hace

<!-- Complejidad explícitamente rechazada: abstracciones, config, capas
   que alguien podría verse tentado a añadir. -->

- <...>

## ¿Genera ADR?

<!-- Si esta feature toca arquitectura, datos, dependencias, seguridad o
   convenciones → sí: indica el ADR-NNNN a crear en `decisions/` en estado
   "propuesto" (el humano lo aprueba). Si no: "No — decisión local." -->

<No / Sí — ADR-NNNN-propuesta>