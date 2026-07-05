# Plantilla de perfil de proyecto

> Copia de la estructura de `harness/project-profile.md` con placeholders,
> por si hay que regenerar el perfil desde cero (p. ej. tras un cambio
> grande de stack). El rol `intake` rellena TODAS las secciones; lo que no
> aplique se marca "no aplica", nunca se borra la sección.

Secciones obligatorias (ver `harness/project-profile.md` para el detalle
de campos de cada una):

1. **Identidad** — nombre, tipo, descripción, madurez.
2. **Stack** — lenguajes, frameworks, gestor de paquetes, almacenamiento.
3. **Comandos** — instalar, tests, build, lint, ejecutar. Sincronizados con
   el bloque `commands` de `feature-list.json`.
4. **Arquitectura** — estilo, estructura de carpetas con responsabilidades,
   flujo de datos, fronteras que no se cruzan.
5. **Convenciones** — estilo de código, errores, tests, commits.
6. **Estado actual** (proyectos existentes) — features, riesgos, docs y
   tests faltantes.
7. **Configuración del harness** — criterios de spec full/lite y de
   revisión de seguridad.

Reglas al rellenar:

- Nada de `<...>` sin resolver al terminar.
- Todo lo no verificado se prefija con "supuesto:" (Art. III.3).
- Comandos solo si se verificó que existen (scripts de package.json,
  Makefile, CI, docs).
