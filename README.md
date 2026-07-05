# 🪨 Cairn

**El harness de Spec Driven Development que recuerda.**

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
![Claude Code](https://img.shields.io/badge/Claude_Code-compatible-6b4fbb)
![OpenCode](https://img.shields.io/badge/OpenCode-compatible-2b7a78)
![Codex](https://img.shields.io/badge/Codex-compatible-1a1a1a)

Un *cairn* es el montículo de piedras que un viajero deja en el sendero
para que el siguiente sepa por dónde ir. Eso es lo que este harness hace
por tus agentes de IA: cada decisión, cada spec, cada revisión queda en
disco como una piedra en el camino — para que abras el proyecto en
Claude Code, OpenCode o Codex, hoy o en tres meses, y el agente sepa
exactamente qué es el proyecto, qué reglas sigue, qué está hecho, qué
falta y **por qué** se hizo así. Sin depender del historial del chat.

Gobierna a los agentes con **Spec Driven Development multi-agente**:
requirements (EARS) → design → tasks → aprobación humana → implementación
→ revisión estricta, con memoria persistente en `harness/`.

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

## Instalación

Un solo comando, sin copiar y pegar carpetas:

```bash
curl -fsSL https://raw.githubusercontent.com/ChampiP/Cairn/main/install.sh | bash
```

Requiere **bash**, **git**, **curl** y **tar** — el set estándar en
Linux/macOS y en cualquier Windows con **Git para Windows** instalado (trae
Git Bash; también sirve WSL). Git ya es un prerequisito del harness en sí
mismo — los agentes lo usan para `git diff`/`git log` — así que no añade
una dependencia nueva.

```
  ____      _
 / ___|__ _(_)_ __ _ __
| |   / _` | | '__| '_ \
| |__| (_| | | |  | | | |
 \____\__,_|_|_|  |_| |_|

  El harness SDD que recuerda

→ Verificando prerequisitos
  ✓ bash 5.2.37
  ✓ git 2.53.0 — lo usan los agentes para git diff/log
→ Descargando ChampiP/Cairn@main
  ✓ Descarga completa
→ Instalando motor (agentes, workflows, templates, scripts, adaptadores)
  ✓ 10 rutas de motor sincronizadas
  ✓ AGENTS.md creado
→ Inicializando datos del proyecto (solo lo que falte)
  ✓ 8 archivos de datos inicializados
→ Verificando estructura
  ✓ Estructura consistente

✓ Cairn instalado (install)

Siguiente paso:
  Abre este proyecto con Claude Code, OpenCode o Codex y ejecuta:

  /sdd-adopt   — genera harness/project-profile.md (primera tarea, obligatoria)
```

Para instalar desde otra rama, un fork, o una copia local en disco:

```bash
bash install.sh --repo usuario/repo --ref main
bash install.sh --local /ruta/a/cairn
```

El instalador distingue **motor** (agents, workflows, templates, scripts,
adaptadores — se actualiza) de **datos del proyecto** (profile,
feature-list, specs, decisions, state — nunca se pisan):

- Copia `harness/` (menos los datos), `CLAUDE.md`, `AGENTS.md`, `.claude/`,
  `.opencode/`, `.codex/` al proyecto destino.
- Si el proyecto ya tiene un `CLAUDE.md`/`AGENTS.md` propio (que no es de
  Cairn), **no lo pisa**: guarda la propuesta como
  `CLAUDE.md.harness-suggested` para fusionar a mano.
- Crea `project-profile.md`, `feature-list.json`, `specs/`, `decisions/`,
  `state/` solo si no existen ya.
- Escribe `harness/VERSION` con el origen y la fecha instalados.

Para traer mejoras del harness a un proyecto ya instalado, sin tocar su
historial ni su estado (`--update` solo toca el motor):

```bash
curl -fsSL https://raw.githubusercontent.com/ChampiP/Cairn/main/install.sh | bash -s -- --update
```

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

## Licencia

[MIT](LICENSE) — usa, modifica y distribuye libremente.
