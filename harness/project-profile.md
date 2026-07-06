# Perfil del proyecto

> ⚠️ PLANTILLA SIN RELLENAR. Este archivo lo completa el rol `founder`
> durante la fundación del proyecto (ver `harness/agents/founder.md`),
> junto con la constitución. Mientras tenga placeholders `<...>`, ningún
> agente debe implementar código.

## Identidad

- **Nombre**: `<nombre del proyecto>`
- **Tipo**: `<CLI | web | backend/API | librería | otro>`
- **Descripción**: `<qué hace y para quién, 2-3 líneas>`
- **Madurez**: `<nuevo | en desarrollo | producción | legacy>`

## Stack

- **Lenguaje(s) y versión**: `<p. ej. Python 3.12 / Node 22>`
- **Framework(s)**: `<p. ej. FastAPI, Express, ninguno>`
- **Gestor de paquetes**: `<pip/uv/poetry | npm/pnpm/yarn>`
- **Base de datos / almacenamiento**: `<si aplica>`

## Comandos (los usan agentes y scripts — mantener sincronizados con `feature-list.json`)

- **Instalar dependencias**: `<comando>`
- **Tests**: `<comando>`
- **Build**: `<comando o "no aplica">`
- **Lint / typecheck**: `<comando o "no aplica">`
- **Ejecutar en local**: `<comando>`

## Arquitectura

- **Estilo**: `<capas | módulos | MVC | hexagonal | script simple | ...>`
- **Estructura de carpetas**:
  ```
  <árbol resumido con la responsabilidad de cada carpeta>
  ```
- **Flujo de datos principal**: `<entrada → proceso → salida>`
- **Fronteras que NO se cruzan**: `<p. ej. "la capa web no toca la BD directamente">`

## Convenciones

- **Estilo de código**: `<formatter/linter configurado, naming, idioma de identificadores>`
- **Manejo de errores**: `<excepciones nombradas, códigos de salida, etc.>`
- **Tests**: `<framework, dónde viven, patrón de nombres>`
- **Commits**: `<convención si existe>`

## Estado actual (solo proyectos existentes)

- **Features existentes**: `<inventario resumido>`
- **Riesgos detectados**: `<deuda técnica, zonas frágiles>`
- **Documentación faltante**: `<qué no está escrito>`
- **Tests faltantes**: `<zonas sin cobertura>`

## Configuración del harness recomendada

- **Features que exigen spec completo**: `<criterio>`
- **Features aptas para spec lite**: `<criterio>`
- **Revisión de seguridad obligatoria cuando**: `<criterio, p. ej. "se toca auth o datos de usuario">`
