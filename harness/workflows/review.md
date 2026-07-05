# Workflow: ciclo de revisión (rol: reviewer)

## Entradas

1. `specs/NNN-<nombre>/` completo (requirements, design, tasks, implementation-log).
2. `git diff` desde el último estado limpio (o el rango que indique el leader).
3. Los archivos tocados, leídos completos.
4. `project-profile.md` (convenciones) + `constitution.md`.

## Procedimiento

1. **Reproduce la evidencia**: corre el comando de test del profile tú mismo.
   Si el output no coincide con lo que dice `implementation-log.md`, FAIL
   inmediato por Art. III.
2. **Lente 1 — Spec**: tabla `R<n> → test → ¿pasa?`. Cualquier R sin test
   que pase = FAIL. Tasks sin `[x]` sin justificación = FAIL. Código que el
   spec no pidió = FAIL.
3. **Lente 2 — Calidad**: convenciones del profile, errores explícitos,
   sin duplicación con código existente (busca activamente: grep de
   funciones similares), tests que prueban comportamiento real.
4. **Lente 3 — Simplicidad**: para cada archivo nuevo y cada función nueva,
   pregunta "¿qué pasaría si esto no existiera?". Si la respuesta es "nada,
   se podía usar X" → FAIL con X concreto. Abstracciones sin ≥2 usos = FAIL.
5. **Escribe `review.md`** con `templates/review.template.md`. Completo:
   veredicto por lente + global, archivos inspeccionados, evidencia,
   issues bloqueantes/no bloqueantes, arreglos requeridos numerados.
6. Devuelve al leader: `PASS -> ...` o `FAIL -> ...`.

## Calibración de severidad

- **Bloqueante**: viola constitución, R sin cubrir, test rojo, duplicación,
  complejidad innecesaria, cambio fuera de alcance, dependencia sin ADR.
- **No bloqueante**: naming mejorable, oportunidad de refactor futuro,
  docs internas. Se listan; el humano decide si generan feature de limpieza.

## En el bucle de arreglos (segunda pasada)

- Verifica SOLO los arreglos requeridos + que nada de lo que pasaba se rompió.
- No introduzcas exigencias nuevas que no listaste en la primera pasada,
  salvo que un arreglo haya creado un problema nuevo.

## Revisión de seguridad (cuando aplica)

Si la feature toca autenticación, datos de usuario, entrada externa,
ficheros o red — añade una sección "Seguridad" al review: validación de
entradas, secretos hardcodeados, inyección, permisos. Un hallazgo grave
de seguridad es siempre bloqueante.
