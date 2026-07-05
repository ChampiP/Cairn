# Review — <NNN-nombre>

- **Fecha**: <AAAA-MM-DD>
- **Revisor**: <rol/herramienta>
- **Pasada**: <1 | 2 (bucle de arreglos) | ...>

## Veredicto

| Lente | Resultado |
|-------|-----------|
| 1. Cumplimiento de spec | PASS / FAIL |
| 2. Calidad | PASS / FAIL |
| 3. Simplicidad | PASS / FAIL |
| Seguridad (si aplica) | PASS / FAIL / no aplica |
| **GLOBAL** | **PASS / FAIL** |

## Archivos inspeccionados

- `<ruta>` — <leído completo | diff>

## Evidencia de tests (ejecutados por el revisor, no copiados del log)

```
<comando y últimas líneas del output real>
```

## Lente 1 — Trazabilidad R ↔ test

| R | Test | ¿Pasa? |
|---|------|--------|
| R1 | `<nombre del test>` | ✅ / ❌ / sin test |

- Tasks completas: <sí / lista de [ ] sin justificar>
- Código fuera de spec: <ninguno / detalle>

## Lente 2 — Calidad

<!-- Hallazgos con archivo:línea. "Sin hallazgos" solo tras búsqueda activa. -->

## Lente 3 — Simplicidad

- ¿Solución mínima?: <sí / no — alternativa concreta más pequeña>
- Abstracciones sin uso doble: <ninguna / detalle>
- Duplicación con código existente: <ninguna / detalle con ruta>
- Evaluación de complejidad: <trivial | proporcional al problema | excesiva>

## Issues bloqueantes

1. <archivo:línea — qué y por qué bloquea (citar Art. si aplica)>

## Issues no bloqueantes

1. <...>

## Arreglos requeridos (si FAIL — numerados; el implementer arregla SOLO esto)

1. <acción concreta>
