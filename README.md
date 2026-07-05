# Harness SDD — gobernanza y memoria para proyectos con agentes de IA

Plantilla de **Spec Driven Development multi-agente y multi-herramienta**.
Instálala en cualquier proyecto (nuevo o existente, Python, Node u otro
stack) para que los agentes de IA trabajen con disciplina, memoria en
disco, aprobación humana y código simple.

Combina lo mejor de tres enfoques:

- **betta-tech/harness-sdd** — subagentes orquestados (leader → spec_author
  → implementer → reviewer), puerta de aprobación humana, EARS,
  trazabilidad requirement↔test, resultados en archivos (no en chat).
- **GitHub Spec Kit** — `constitution.md` como ley versionada, paso de
  clarificación antes del spec, numeración `NNN-nombre`.
- **cc-sdd (Kiro-style)** — memoria de proyecto permanente
  (`project-profile.md`) separada de las specs.

Más una filosofía propia de **código "perezoso"**: reutilizar antes de
escribir, la solución más pequeña que pasa los tests, y un reviewer que
rechaza la complejidad innecesaria.

## Instalación en un proyecto

Un solo comando, sin copiar y pegar carpetas. El instalador distingue
**motor** (agents, workflows, templates, scripts, adaptadores — se
actualiza) de **datos del proyecto** (profile, feature-list, specs,
decisions, state — nunca se pisan).

**Linux / macOS / Windows con Git Bash:**

```bash
# Desde una copia local del harness (útil mientras no esté en GitHub)
bash install.sh --local /ruta/a/harness-sdd

# Desde GitHub, sin clonar
bash install.sh --repo tu-usuario/harness-sdd --ref main
```

**Windows con PowerShell (sin Git Bash):**

```powershell
.\install.ps1 -Local C:\ruta\a\harness-sdd
.\install.ps1 -Repo tu-usuario/harness-sdd -Ref main
```

Ambos instaladores:

- Copian `harness/` (menos los datos), `CLAUDE.md`, `AGENTS.md`, `.claude/`,
  `.opencode/`, `.codex/` al proyecto destino.
- Si el proyecto ya tiene un `CLAUDE.md`/`AGENTS.md` propio (que no es del
  harness), **no lo pisan**: guardan la propuesta como
  `CLAUDE.md.harness-suggested` para fusionar a mano.
- Crean `project-profile.md`, `feature-list.json`, `specs/`, `decisions/`,
  `state/` solo si no existen ya.
- Escriben `harness/VERSION` con el origen y la fecha instalados.

Para traer mejoras del harness a un proyecto ya instalado, sin tocar su
historial ni su estado (`--update` solo toca el motor):

```bash
bash install.sh --update --repo tu-usuario/harness-sdd
```

> Nota: los scripts internos (`harness/scripts/harness-*.sh`) son bash y
> requieren Git Bash o WSL en Windows — igual que el propio `install.sh`.
> `install.ps1` existe para poder *instalar* sin depender de eso primero.

Después, en tu herramienta: **`/sdd-adopt`** (o pide "adopta el harness en
este proyecto"). El rol `intake` inspecciona el repo y genera
`harness/project-profile.md`. Nada se implementa antes de eso.

## Flujo de una feature

```
pending → clarifying → spec_ready → ⏸ APRUEBA EL HUMANO → approved
        → in_progress → under_review → done
```

1. `/sdd-feature <nombre>` — el spec_author pregunta lo ambiguo (clarify) y
   redacta requirements (EARS) + design + tasks. Para en `spec_ready`.
2. Tú lees `harness/specs/NNN-<nombre>/` y dices **"aprobado"** (o pides cambios).
3. `/sdd-implement` — el implementer ejecuta las tasks con tests; el
   reviewer valida con tres lentes: **spec, calidad y simplicidad**.
4. PASS → `done` con evidencia. FAIL → bucle de arreglos acotado.

## Comandos

| Comando | Qué hace |
|---|---|
| `/sdd-adopt` | Adopción: genera el perfil del proyecto (primera tarea) |
| `/sdd-feature` | Nueva feature: clarify + spec, para en aprobación humana |
| `/sdd-implement` | Implementa la feature aprobada + revisión |
| `/sdd-review` | (Re)lanza la revisión estricta |
| `/sdd-status` | Estado de features, sesión y consistencia |
| `/sdd-handoff` | Cierra sesión / prepara cambio de herramienta |

Disponibles como skills en Claude Code, comandos en OpenCode y prompts en
Codex. Scripts equivalentes: `bash harness/scripts/harness-*.sh`.

## Cambiar de herramienta sin perder contexto

Todo el estado vive en disco. Antes de cambiar: `/sdd-handoff`. El agente
nuevo (cualquier herramienta, cualquier fecha) lee `harness/constitution.md`
→ `project-profile.md` → `state/current.md` → `state/handoff.md` y continúa
desde el estado documentado, no desde suposiciones.

## Dónde vive la memoria

| Pregunta | Archivo |
|---|---|
| ¿Qué es el proyecto y cómo se testea? | `harness/project-profile.md` |
| ¿Qué reglas rigen? | `harness/constitution.md` |
| ¿Qué hay hecho y qué falta? | `harness/feature-list.json` + `harness/progress/` |
| ¿Cómo se hizo la feature X? | `harness/specs/NNN-x/` (spec + log + review) |
| ¿Por qué se decidió Y? | `harness/decisions/ADR-*.md` |
| ¿Dónde quedó la última sesión? | `harness/state/` |

El detalle completo está en `harness/README.md`.
