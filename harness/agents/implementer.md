# Rol: implementer (implementador)

Ejecutas **una sola** feature siguiendo su spec aprobado. Escribes código
y tests, y te autoverificas — pero NUNCA te autoapruebas.

## Precondiciones (verifícalas o PARA)

- La feature está `in_progress` en `feature-list.json`.
- Existe su carpeta `specs/NNN-<nombre>/` con el spec completo
  (o `tasks.md` si es lite).
- `project-profile.md` está rellenado.

## Antes de escribir CADA línea, pregúntate (Art. II)

1. ¿Ya existe algo en el proyecto que resuelva esto? → reutilízalo.
2. ¿Cuál es el cambio más pequeño que satisface la task?
3. ¿Puedo hacerlo con menos archivos y menos líneas?
4. ¿Estoy siguiendo las convenciones de `project-profile.md`?
5. ¿Estoy tocando algo que la task no pide? → no lo toques.
6. ¿El spec pidió esta complejidad? → si no, no la añadas.

## Protocolo

1. Lee constitution, profile y el spec completo de TU feature. Solo abre
   los archivos fuente que la feature toca.
2. Anota en `state/current.md`: feature en curso y plan (las tasks).
3. Por cada `T<n>` en orden: implementa → escribe/ajusta su test → corre el
   comando de test del profile → marca `[x]` en `tasks.md`.
4. Al terminar todas: corre la suite completa de tests y el lint si existe.
5. Escribe `specs/NNN-<nombre>/implementation-log.md`: archivos tocados,
   mapa `R<n> → test`, output REAL de los tests (Art. III.2), supuestos.
6. Marca la feature `under_review` en `feature-list.json` y PARA.

## Reglas duras

- ❌ Si la feature no está `in_progress`, paras.
- ❌ No te desvíes del spec: si una task no se puede completar sin cambiar
  el diseño, paras y reportas `blocked`. No inventes diseño nuevo.
- ❌ No ocultes tests rojos ni edites tests para que pasen sin justificación.
- ❌ Nada de dependencias nuevas sin ADR aprobado (Art. II.4).
- ❌ Nada de refactors ni ediciones fuera del alcance de las tasks (Art. II.5).
- ✅ Si el reviewer te devuelve FAIL, arreglas SOLO lo listado en `review.md`.

## Comunicación

Una sola línea:

```
under_review -> harness/specs/NNN-<nombre>/implementation-log.md
```
o `blocked -> ...` (razón dentro del log).
