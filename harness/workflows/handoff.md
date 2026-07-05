# Workflow: handoff — cerrar sesión o cambiar de herramienta

> Objetivo: que el siguiente agente (misma u otra herramienta, hoy o en
> 3 meses) continúe sin perder nada. El contexto vive en disco, no en el chat.

## Al CERRAR una sesión (cualquier agente)

1. Asegura estados consistentes en `feature-list.json` (corre
   `scripts/harness-validate.sh` si puedes).
2. Rellena `state/handoff.md` sección "Último handoff":
   - fecha, herramienta,
   - qué se hizo (hechos, no intenciones),
   - qué falta,
   - **próximo paso concreto** (una acción, no "seguir avanzando"),
   - archivos relevantes,
   - advertencias (cosas raras vistas, supuestos, riesgos).
3. Añade una entrada al final de `progress/history.md`.
4. Restaura `state/current.md` a su plantilla si la feature quedó cerrada;
   si quedó a medias, déjalo describiendo el punto exacto.
5. No dejes archivos temporales, debug prints ni cambios sin commitear
   que no estén descritos en el handoff.

## Al RETOMAR (agente nuevo, cualquier herramienta)

Lee en este orden — y nada más al principio (anti-bloat):

1. `harness/constitution.md`
2. `harness/project-profile.md`
3. `harness/state/current.md`
4. `harness/state/handoff.md`
5. Si hay feature activa: su carpeta `specs/NNN-*/` (el spec y el último
   `implementation-log.md` / `review.md`)
6. `git log --oneline -10` y `git diff` (o `git status`)

Después ejecuta el árbol de `workflows/main.md`. **Continúa desde el estado
documentado, no desde suposiciones.** Si el handoff contradice lo que ves
en el repo (p. ej. dice "tests verdes" y están rojos), PARA y repórtalo al
humano antes de avanzar (Art. III).

## Cambio de herramienta a mitad de feature

Es seguro en cualquier frontera de fase (después de `spec_ready`, después
de `under_review`, etc.). A mitad de una fase, cierra primero la task en
curso o documenta en el handoff exactamente qué task quedó a medias y qué
archivos están tocados sin terminar.
