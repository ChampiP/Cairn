# /sdd-feature — Nueva feature (clarify + spec)

Lee `AGENTS.md` y `harness/workflows/feature.md` (fases 1-3). Actúa como
leader: añade la feature a `harness/feature-list.json` si no existe, crea
su carpeta con `bash harness/scripts/harness-new-feature.sh <nombre>` y
delega en el rol `spec_author` (subagente con prompt «Lee
`harness/agents/spec_author.md` y actúa según ese rol para esta feature»,
o tú mismo en secuencia si no hay subagentes). Si el resultado es
`clarifying`, presenta las preguntas al humano. Cuando sea `spec_ready`,
PARA y pide aprobación humana. NUNCA implementes desde este prompt.
