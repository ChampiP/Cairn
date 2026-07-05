# Workflow: ciclo de vida de una feature

## Estados

```
pending → clarifying → spec_ready → ⏸HUMANO→ approved → in_progress
        → under_review → done
```

- `blocked` es alcanzable desde cualquier estado (con razón escrita).
- `clarifying` se salta solo si el pedido es inequívoco (se anota en el spec).
- FAIL de review: `under_review → in_progress` (bucle de arreglos).

| Estado | Significado | Quién lo pone |
|---|---|---|
| `pending` | En backlog, sin spec | humano / leader / intake |
| `clarifying` | Preguntas abiertas al humano | spec_author |
| `spec_ready` | Spec completo, esperando al humano | spec_author |
| `approved` | Humano aprobó el spec | **solo el humano** (o leader transcribiendo su "aprobado" literal) |
| `in_progress` | Implementación en curso | leader |
| `under_review` | Implementado, esperando review | implementer |
| `done` | Review PASS + evidencia | leader |
| `blocked` | Atascado, razón en el archivo de fase | cualquiera |

## Puertas duras

1. **`spec_ready → approved`**: SOLO con aprobación humana explícita en el
   chat o por escrito. Queda registrada en `state/current.md` (fecha + "aprobado por humano").
2. **`under_review → done`**: SOLO con `review.md` en PASS y output real de
   tests en `implementation-log.md`.

## Fases

### Fase 1 — Clarify (spec_author)
Ambigüedades que cambian el diseño → 3-7 preguntas cerradas en
`requirements.md#Clarificaciones` → estado `clarifying` → esperar al humano.
Las respuestas se registran junto a las preguntas: son parte del spec.

### Fase 2 — Spec (spec_author)
`scripts/harness-new-feature.sh <nombre>` crea `specs/NNN-<nombre>/` desde
templates. Se redactan requirements (EARS), design y tasks → `spec_ready`.

### Fase 3 — Aprobación (humano)
El humano lee la carpeta del spec. "Aprobado" → `approved`. Cambios → el
spec_author los aplica y vuelve a `spec_ready`.

### Fase 4 — Implementación (implementer)
`approved → in_progress` (leader). Task a task con tests. Al final:
`implementation-log.md` + estado `under_review`.

### Fase 5 — Review (reviewer)
Tres lentes (spec/calidad/simplicidad) → `review.md` con PASS/FAIL.
PASS → `done` (leader actualiza `progress/`). FAIL → `in_progress` y el
implementer arregla SOLO lo listado.

## Modo lite (`"spec": "lite"`)

Para bugs y cambios triviales que NO afectan comportamiento público,
seguridad, datos ni arquitectura:

- Solo `tasks.md` (cada task con criterio de éxito verificable) + clarify si hace falta.
- Mismas puertas: aprobación humana del tasks.md y review antes de `done`.
- Si durante la implementación resulta afectar comportamiento/seguridad/
  datos/arquitectura → PARAR y convertir a spec completo.

## Reglas de alcance

- Una feature relevante = una carpeta de spec. Se divide en varias solo si
  cada parte tiene sentido independiente.
- Las specs no son tasks; las tasks no son specs.
- Implementación incremental: mejor 3 features pequeñas que 1 gigante.
