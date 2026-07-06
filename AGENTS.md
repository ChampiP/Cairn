# AGENTS.md — Mapa de navegación para agentes de IA

> Punto de entrada para cualquier agente (Codex, OpenCode, genérico) que
> trabaje en este repositorio. NO es una biblia de reglas: es un **MAPA**.
> Lee solo lo que necesites cuando lo necesites (divulgación progresiva).
> Claude Code tiene su wrapper en `CLAUDE.md` — ambos apuntan a lo mismo.

---

## 1. Antes de empezar (obligatorio)

1. Lee `harness/constitution.md`. Si tiene placeholders `<...>` o no
   existe, ejecuta el **flujo de fundación** (rol `founder`) ANTES de
   cualquier otra cosa. Nada arranca sin constitución firmada.
2. Lee `harness/project-profile.md` para entender el proyecto.
3. Lee `harness/feature-list.json` y `harness/state/current.md`.
4. Lee **solo la última entrada** de `harness/state/history.md` (no todo
   el archivo — anti-bloat).

## 2. Mapa del repositorio

| Archivo / carpeta | Qué contiene | Cuándo leerlo |
|---|---|---|
| `harness/constitution.md` | LEY del proyecto — artículos no negociables + editables | Siempre, al empezar |
| `harness/project-profile.md` | Stack, comandos, arquitectura, convenciones | Siempre, al empezar |
| `harness/feature-list.json` | Backlog + estados + reglas | Siempre, al empezar |
| `harness/state/current.md` | Sesión viva | Siempre, al empezar |
| `harness/state/history.md` | Bitácora append-only de sesiones | Solo la última entrada al retomar |
| `harness/agents/<rol>.md` | Prompts base de los 6 subagentes | Antes de lanzar cada rol |
| `harness/calibration/<rol>.md` | Calibraciones activas (optativas) | Si existen, antes de lanzar el rol |
| `harness/specs/NNN-*/` | Spec por feature (`spec.md`, `plan.md`, `tasks.md`, `implementation-log.md`) | Antes de implementar |
| `harness/decisions/ADR-*.md` | Por qué de decisiones estructurales | Si te topas con un conflicto |
| `harness/templates/` | Plantillas para rellenar | Cuando creas artefactos |

## 3. Tu rol

Actúas como `leader` (definido en `harness/agents/leader.md`): orquestas
subagentes, no implementas código tú. Lanzas roles según la herramienta:

- **Codex**: `spawn_agent` pasando como prompt «Lee
  `harness/agents/<rol>.md` y actúa según ese rol para <tarea>. Escribe
  tus resultados en archivos y devuelve solo una referencia.»
- **OpenCode**: agentes de `.opencode/agent/`.
- **Genéricos sin subagentes**: ejecuta los roles en secuencia en tu
  propia sesión, respetando las mismas puertas.

Roles disponibles: `founder`, `spec_author`, `planner`, `implementer`,
`reviewer`. (El `leader` sos vos.)

## 4. Reglas duras (no negociables — el detalle está en la constitución)

- **Una feature a la vez.** No mezcles cambios de varias features en la
  misma sesión.
- **No declares `done` sin sección Veredicto `PASS` del reviewer en
  `implementation-log.md`.**
- **No saltes la fase de spec.** Toda feature pasa por `spec_author` →
  `planner` → `implementer` → `reviewer`.
- **No saltes la puerta humana**: `spec_ready → in_progress` (al aprobar
  juntos `spec.md` + `plan.md` + `tasks.md`). Solo el humano la cruza.
- **Documenta lo que haces** en `state/current.md` mientras trabajas,
  no al final.
- **Cierra sesión** moviendo `state/current.md` como nueva entrada al
  final de `state/history.md`, y resetea `current.md` a su plantilla.
- **Si no sabes algo, busca en `harness/`** antes de inventarlo.
- **Calibrás subagentes solo con aprobación humana + ADR** trazable
  (ver `harness/agents/leader.md` sección "Calibración").

## 5. Flujo SDD ( ⇒ sin comandos `/`)

```
pending → [spec_author → planner:plan → planner:tasks] → spec_ready
        → ⏸ HUMANO (aprueba spec.md + plan.md + tasks.md juntos) → in_progress
        → [implementer] → under_review → [reviewer] → done (o bucle FAIL→fix)
        (blocked en cualquier punto)
```

5 estados puros en `feature-list.json`: `pending`, `spec_ready`,
`in_progress`, `under_review`, `done` (+ `blocked`). Las microfases
(`clarifying`, `spec_author → planner → planner`) se trackean en
`harness/state/current.md`, no como estados en el JSON.

- El leader lanza `planner` **en automático en cadena** tras
  `spec_author`.
- El leader lanza `reviewer` **en automático** al detectar `under_review`.
- El humano habla en lenguaje natural. No hay comandos `/`.

## 6. Cierre de sesión (lifecycle)

1. Asegura estados consistentes en `feature-list.json` (corre
   `harness/scripts/harness-validate.sh` si puedes).
2. Mueve el contenido de `state/current.md` como **nueva entrada al
   final** de `state/history.md` (con fecha, herramienta, qué-hice,
   qué-falta, próximo-paso, archivos-relevantes, advertencias).
3. Resetea `state/current.md` a su plantilla.
4. No dejes archivos temporales, `print()` de debug, ni cambios sin
   commitear que no estén descritos en el handoff.

## 7. Si te bloqueas

- Relee la sección relevante de `harness/` (constitution, profile,
  agents/leader.md).
- Documenta el bloqueo en `state/current.md` y para. No improvises
  workarounds (Art. III.4).