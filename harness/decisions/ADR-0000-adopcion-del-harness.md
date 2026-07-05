# ADR-0000 — Adopción del harness SDD

- **Fecha**: 2026-07-05
- **Estado**: aceptado
- **Decisores**: el humano dueño del proyecto

## Contexto

Los agentes de IA pierden contexto entre sesiones, generan código duplicado
o innecesario, y las decisiones quedan enterradas en chats. Se necesita un
sistema de gobernanza y memoria en disco que funcione con cualquier
herramienta (Claude Code, OpenCode, Codex).

## Decisión

Adoptar este harness: Spec Driven Development con puerta de aprobación
humana, roles separados (leader / intake / spec_author / implementer /
reviewer), constitución como ley, ADRs para decisiones estructurales y
estado en `harness/state/`.

## Consecuencias

- Todo cambio de comportamiento pasa por spec y revisión.
- La memoria del proyecto vive en `harness/`, no en el historial de chat.
- Coste: algo más de ceremonia por feature, a cambio de trazabilidad total.
