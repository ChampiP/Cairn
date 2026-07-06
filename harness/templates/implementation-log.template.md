# Implementation log — <NNN-nombre>

- **Feature**: <id y título de feature-list.json>
- **Implementer**: <rol/herramienta>
- **Inicio**: <AAAA-MM-DD>
- **Finalizado**: <AAAA-MM-DD>

> Redactado por el `implementer` mientras codifica. El `reviewer` AÑADE al
> final su sección "Veredicto" (no crea archivo aparte). Cada pasada de
> reviewañade una subsección numerada "Veredicto — Pasada N".

## Archivos tocados

<!-- Lista de archivos creados/modificados durante la implementación. -->

- `<ruta>` — <qué cambió>

## Trazabilidad R ↔ test

<!-- Cada R<n> del spec.md mapeado a al menos un test concreto. -->

- R1 → `<nombre del test>` en `<ruta del test>`
- R2 → `<nombre del test>` en `<ruta del test>`

## Tasks completadas

<!-- Marca `[x]` las tasks del tasks.md que se completaron, con una nota
   breve del resultado. Si alguna quedó `[ ]`, justifícala aquí (no en
   tasks.md que es del planner). -->

- [x] T1 — <resultado>
- [x] T2 — <resultado>

## Output real de tests

<!-- Pega el comando y las últimas líneas del output real, no un resumen.
   "Funciona" se demuestra con output, no se afirma (Art. III.2). -->

```
<comando corrido y últimas líneas del output real>
```

## Lint / typecheck (si aplica)

```
<comando y output real>
```

## Supuestos

<!-- Todo supuesto no confirmado se anota aquí (Art. III.3). -->

(ninguno)

---

<!-- El reviewer completa a partir de aquí. NO borra lo anterior. -->

## Veredicto — Pasada 1

- **Revisor**: reviewer (rol)
- **Fecha**: <AAAA-MM-DD>
- **Lente 1 — Cumplimiento de spec**: PASS / FAIL — <evidencia con R↔test>
- **Lente 2 — Calidad**: PASS / FAIL — <evidencia con archivo:línea>
- **Lente 3 — Simplicidad**: PASS / FAIL — <evidencia con alternativa más pequeña>
- **Seguridad** (si aplica): PASS / FAIL / no aplica
- **GLOBAL**: PASS / FAIL

### Ajustes requeridos (solo si FAIL — numerados; el implementer arregla SOLO esto)

1. <acción concreta en archivo:línea>

### Issues no bloqueantes

1. <...>