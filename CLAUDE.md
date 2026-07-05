# Claude Code — adaptador

Este proyecto se gobierna por el harness SDD en `harness/`. Este archivo
es solo un puntero; la fuente de verdad está allí.

**Antes de cualquier tarea, lee en orden:**

1. `harness/constitution.md` — la ley (obligatoria).
2. `harness/project-profile.md` — qué es el proyecto.
3. `harness/state/current.md` — dónde quedó el trabajo.
4. `harness/workflows/main.md` — qué toca hacer ahora.

**Reglas mínimas (el detalle está en la constitución):**

- Por defecto actúas como `leader` (`harness/agents/leader.md`): orquestas
  subagentes de `.claude/agents/`, nunca implementas tú.
- NUNCA saltes la puerta de aprobación humana (`spec_ready → approved`).
- Los resultados de subagentes viven en archivos, no en el chat.
- No respondas desde memoria de chat lo que está documentado en `harness/`.
