# harness/ — Fuente única de verdad

Este directorio contiene todo el sistema de gobernanza y memoria del
proyecto. Los archivos de la raíz (`CLAUDE.md`, `AGENTS.md`, `.claude/`,
`.opencode/`, `.codex/`) son solo adaptadores finos que apuntan aquí.

## Mapa de lectura (quién lee qué y cuándo)

| Archivo | Qué contiene | Quién lo lee |
|---|---|---|
| `constitution.md` | La ley del proyecto | Todos, siempre, al empezar |
| `project-profile.md` | Qué es el proyecto: stack, comandos, arquitectura, convenciones | Todos, al empezar |
| `feature-list.json` | Backlog, estados y comandos del proyecto | leader, siempre |
| `state/current.md` | Trabajo activo de la sesión | Todos, al empezar |
| `state/handoff.md` | Último traspaso de sesión/herramienta | El agente que retoma |
| `workflows/main.md` | Árbol de decisión: qué hacer ahora | leader |
| `workflows/feature.md` | Ciclo de vida completo de una feature | leader, spec_author, implementer |
| `workflows/adopt.md` | Adopción en proyecto nuevo o existente | intake |
| `workflows/review.md` | Cómo revisar y formato del veredicto | reviewer |
| `workflows/handoff.md` | Cómo cerrar sesión o cambiar de herramienta | Todos, al cerrar |
| `agents/*.md` | Definición canónica de cada rol | Cada agente lee el suyo |
| `templates/*.md` | Plantillas de specs, ADRs y reviews | spec_author, implementer, reviewer |
| `specs/NNN-*/` | Rastro completo de cada feature | Según fase |
| `decisions/ADR-*.md` | Por qué se tomaron decisiones estructurales | Quien necesite el "por qué" |
| `progress/project-status.md` | Resumen humano del avance | Humano, leader |
| `progress/history.md` | Bitácora append-only de sesiones | Contexto histórico |

## Política de contexto (anti-bloat)

Cada rol lee SOLO lo que necesita:

- **leader**: constitution, project-profile, feature-list, state/current, workflows/main.
- **intake**: estructura del repo, archivos de configuración/paquetes, docs existentes.
- **spec_author**: constitution, project-profile, la feature pedida, docs relevantes.
- **implementer**: constitution, project-profile, el spec de SU feature, y solo los archivos fuente que la feature toca.
- **reviewer**: el spec de la feature, git diff, output de tests, archivos tocados.

## Regla anti-teléfono-descompuesto

Todo subagente escribe su resultado en el archivo que le corresponde y
responde al orquestador con **una sola línea de referencia**, p. ej.:

```
spec_ready -> harness/specs/003-login/
```

El contenido nunca viaja por chat: vive en disco y queda versionado.
