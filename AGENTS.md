# AGENTS.md — adaptador para Codex, OpenCode y agentes genéricos

Este proyecto se gobierna por el harness SDD en `harness/`. Este archivo
es solo un puntero; la fuente de verdad está allí.

**Antes de cualquier tarea, lee en orden:**

1. `harness/constitution.md` — la ley (obligatoria).
2. `harness/project-profile.md` — qué es el proyecto.
3. `harness/state/current.md` — dónde quedó el trabajo.
4. `harness/workflows/main.md` — qué toca hacer ahora.

**Reglas mínimas (el detalle está en la constitución):**

- Actúa como `leader` (`harness/agents/leader.md`). Si tu entorno soporta
  subagentes (p. ej. `spawn_agent` en Codex), lánzalos pasándoles como
  prompt: «Lee `harness/agents/<rol>.md` y actúa según ese rol». Si no,
  ejecuta los roles en secuencia respetando las mismas puertas.
- NUNCA saltes la puerta de aprobación humana (`spec_ready → approved`).
- Los resultados viven en archivos bajo `harness/`, no en el chat.
- Al cerrar sesión o cambiar de herramienta: `harness/workflows/handoff.md`.
