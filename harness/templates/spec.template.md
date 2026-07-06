# Spec — <NNN-nombre>

- **Feature**: <id y título de feature-list.json>
- **Fecha**: <AAAA-MM-DD>

> Este archivo define **QUÉ** y **POR QUÉ**, sinDecisiones técnicas. El
> `plan.md` (rol `planner`) tratará el CÓMO. Redactado por `spec_author`.

## Contexto del producto

<!-- 2-5 líneas: qué se construye y para quién. El "por qué" de esta feature. -->

<TEXTO>

## User stories

<!-- Opcional pero recomendado. Una por historia, formato "Como <rol>,
   puedo <acción> para <beneficio>". -->

- US1 — <historia>

## Clarificaciones

<!-- Preguntas cerradas al humano ANTES de redactar los requirements, con
   sus respuestas una vez recibidas. Redactadas por el spec_author cuando
   el pedido tiene ambigüedades que cambiarían el diseño. Si no hicieron
   falta, escribir: "Sin clarificaciones necesarias — el pedido es
   inequívoco." -->

| # | Pregunta | Opciones | Respuesta del humano |
|---|----------|----------|----------------------|
| C1 | | | |

## Requirements (EARS estricto)

<!-- Patrones válidos (un solo DEBE por requirement, ids estables):
- Ubicuo:      El sistema DEBE <acción>.
- Evento:      CUANDO <disparador>, el sistema DEBE <acción>.
- Estado:      MIENTRAS <estado>, el sistema DEBE <acción>.
- Opcional:    DONDE <feature opcional>, el sistema DEBE <acción>.
- No deseado:  SI <evento no deseado> ENTONCES el sistema DEBE <acción>.
Prohibido: "podría", "puede", "soporta". Cada R<n> verificable por ≥1 test. -->

### R1
<texto EARS>

### R2
<texto EARS>

## Fuera de alcance

<!-- Qué NO cubre esta feature, para frenar scope creep. Si una feature se
   vuelve muy grande, dividir en varias (cada una su carpeta de spec). -->

- <...>