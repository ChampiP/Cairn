# harness/ — Fuente única de verdad

Este directorio contiene todo el sistema de gobernanza y memoria del
proyecto. Los archivos de la raíz (`CLAUDE.md`, `AGENTS.md`, `.claude/`,
`.opencode/`, `.codex/`) son solo adaptadores finos que apuntan aquí.

## Mapa de lectura (quién lee qué y cuándo)

| Archivo | Qué contiene | Quién lo lee |
|---|---|---|
| `constitution.md` | La ley del proyecto (firma el humano) | Todos, siempre, al empezar |
| `project-profile.md` | Qué es el proyecto: stack, comandos, arquitectura, convenciones | Todos, al empezar |
| `feature-list.json` | Backlog, estados (5 puros + `blocked`) y reglas | Leader, siempre |
| `state/current.md` | Trabajo activo de la sesión (incluye microfase) | Todos, al empezar |
| `state/history.md` | Bitácora append-only de sesiones | Solo la **última entrada** al retomar |
| `agents/leader.md` | Orquestador + árbol de decisión + calibración | Leader |
| `agents/founder.md` | Funda el proyecto (constitution + profile + ADR-0000) | Founder |
| `agents/spec_author.md` | Redacta `specs/NNN-*/spec.md` (EARS + Clarificaciones) | Spec_author |
| `agents/planner.md` | Redacta `plan.md` (Mermaid) + `tasks.md` en cadena | Planner |
| `agents/implementer.md` | Ejecuta una feature con spec+plan+tasks aprobados | Implementer |
| `agents/reviewer.md` | Revisa con 3 lentes; escribe Veredicto en implementation-log.md | Reviewer |
| `calibration/<rol>.md` | Ajustes optativos por proyecto (con ADR + puerta humana) | Subagente antes de actuar, si existe |
| `specs/NNN-*/` | Rastro completo de cada feature | Según fase |
| `decisions/ADR-*.md` | Por qué se tomaron decisiones estructurales | Quien necesite el "por qué" |
| `templates/` | Plantillas para rellenar | spec_author, planner, implementer, reviewer, founder |

## Artefactos por feature (4, generados en ciclo)

```
specs/NNN-<nombre>/
├── spec.md                  # QUÉ + POR QUÉ + Clarificaciones (EARS)
├── plan.md                  # CÓMO (diagrama Mermaid + arquitectura)
├── tasks.md                 # PASOS (dependencias, [P], paths, TDD)
└── implementation-log.md   # Implementer + sección Veredicto del reviewer
```

## Política de contexto (anti-bloat)

Cada rol lee SOLO lo que necesita:

- **leader**: constitution, project-profile, feature-list, state/current,
  última entrada de state/history, agents/leader.md.
- **founder**: estructura del repo, paquetes/config, docs existentes,
  templates/constitution.template.md, profile.template.md.
- **spec_author**: constitution, project-profile, la feature pedida,
  docs relevantes.
- **planner**: spec.md de la feature, archivos relevantes.
- **implementer**: constitution, project-profile, spec+plan+tasks de SU
  feature, y solo los archivos fuente que la feature toca.
- **reviewer**: spec+plan+tasks, implementation-log, git diff, archivos
  tocados, project-profile, constitution.

## Estados de feature (5 puros + `blocked`)

```
pending → [spec_author → planner:plan → planner:tasks] → spec_ready
        → ⏸ HUMANO (aprueba spec.md + plan.md + tasks.md juntos) → in_progress
        → [implementer] → under_review → [reviewer] → done (o bucle FAIL→fix)
        (blocked en cualquier punto)
```

Las microfases (`clarifying`, `spec_author → planner → planner`) **NO son
estados en `feature-list.json`**: se trackean en `state/current.md` para
no abrumar el JSON.

## Regla anti-teléfono-descompuesto

Todo subagente escribe su resultado en el archivo que le corresponde y
responde al orquestador con **una sola línea de referencia**, p. ej.:

```
spec_ready -> harness/specs/003-login/
```

El contenido nunca viaja por chat: vive en disco y queda versionado.

## Calibración de subagentes

El leader puede proponer ajustes de comportamiento de un subagente
redactando `harness/calibration/<rol>.md` en estado "borrador". **Solo
se aplica tras aprobación humana** + ADR trazable en `decisions/`. Ver
`agents/leader.md` sección "Calibración".

## `internal/` (solo repo Cairn)

`harness/internal/constitution-cairn.md` es la constitución interna del
repo Cairn, **nunca se distribuye** vía `install.sh`. Es la ley con la
que se gobierna el propio Cairn.