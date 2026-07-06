# ADR-0000 — Adopción del harness SDD

- **Fecha**: <AAAA-MM-DD>
- **Estado**: propuesto
- **Decisores**: <humano responsable del proyecto>
- **Feature relacionada**: ninguna

## Contexto

El proyecto adopta un harness de Spec Driven Development (Cairn) para
gobernar el trabajo de agentes de IA con memoria en disco, puerta de
aprobación humana y trazabilidad completa. El contexto concreto de por qué
ESTE proyecto lo adopta lo redacta el humano (Founder ayuda a explicitarlo):
tipo de proyecto, equipo, herramientas que se usarán, problema previo que
se quiere evitar (contexto perdido entre sesiones, código duplicado,
decisiones enterradas en chats, etc.).

## Decisión

Adoptar Spec Driven Development con puerta de aprobación humana en cada
artefacto (`spec.md`, `plan.md`, `tasks.md`), roles separados y orquestados
por el `leader` (`founder`, `spec_author`, `planner`, `implementer`,
`reviewer`), constitución como ley suprema, ADRs para decisiones
estructurales y estado del proyecto en `harness/state/` (sesión viva en
`current.md`, bitácora append-only en `history.md`).

El founder promueve este ADR-0000 de `propuesto` a `aceptado` en cuanto
el humano firma la constitución (`harness/constitution.md` sin placeholders).

## Alternativas consideradas

- **<alternativa>**: <por qué se descartó — p. ej. "trabajar sin harness y
  depender del historial de chat": descartado por pérdida de contexto entre
  sesiones.>

## Consecuencias

- Todo cambio de comportamiento pasa por spec + plan + tasks + revisión.
- La memoria del proyecto vive en `harness/`, no en el historial de chat.
- Coste: algo más de ceremonia por feature, a cambio de trazabilidad total
  y continuidad entre herramientas (Claude Code, OpenCode, Codex).
- <otras consecuencias que el humano quiera anotar>