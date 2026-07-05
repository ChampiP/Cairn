# /sdd-handoff — Cerrar sesión / cambiar de herramienta

Sigue `harness/workflows/handoff.md` sección "Al CERRAR una sesión":
valida con `bash harness/scripts/harness-validate.sh`, rellena
`harness/state/handoff.md` (qué se hizo, qué falta, próximo paso concreto,
advertencias), añade la entrada a `harness/progress/history.md` y deja
`harness/state/current.md` consistente. Confirma al humano que puede
retomar con Claude Code, OpenCode o Codex sin pérdida de contexto.
