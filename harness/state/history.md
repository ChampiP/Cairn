# Historial de sesiones (append-only)

> Al cerrar cada sesión, el agente añade una entrada AL FINAL. Nunca se
> edita ni borra lo anterior. Al retomar sesión, **lee solo la última
> entrada** (no todo el archivo) — anti-bloat.

<!-- Formato de entrada:
## AAAA-MM-DD — <herramienta> (Claude Code | OpenCode | Codex)
- Feature: <id/nombre o "ninguna">
- Hecho: <resumen en 1-3 líneas, hechos no intenciones>
- Resultado: <done | spec_ready | in_progress | blocked | ...>
- Qué falta: <acción concreta pendiente>
- Próximo paso: <una acción, no "seguir avanzando">
- Archivos relevantes: <rutas>
- Advertencias: <supuestos, riesgos, cosas raras vistas>
-->