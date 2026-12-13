# Project instructions

Este repositorio contiene una extensión AL para Microsoft Dynamics 365
Business Central OnPrem.

## Idioma

- El código, los nombres de objetos, campos, variables y métodos estarán en inglés.
- Las explicaciones, informes y documentación dirigida al equipo estarán en español.
- El idioma base de la aplicación será `en-US`.
- La traducción inicial será `es-ES`.

## Desarrollo AL

- No inventar objetos, campos, métodos ni eventos estándar.
- Verificar los eventos contra los símbolos o el código disponible.
- Utilizar únicamente APIs compatibles con Business Central OnPrem.
- No utilizar DotNet.
- No modificar código estándar.
- Priorizar eventos estándar y objetos de extensión.
- Mantener la lógica de los event subscribers al mínimo.
- Centralizar las reglas de negocio en codeunits de dominio.
- No utilizar `Commit` sin una justificación explícita.
- No eliminar ni reutilizar IDs de elementos publicados.
- No cambiar `app.json`, dependencias, IDs o rangos sin una decisión aprobada.

## Validación

- No afirmar que una compilación ha funcionado si no se ha ejecutado.
- No afirmar que un test está en verde si no se ha ejecutado.
- No tratar un pipeline configurado como un pipeline validado.
- Distinguir entre `PASSED`, `FAILED`, `NOT EXECUTED` y `BLOCKED`.
- Revisar `git diff` antes de finalizar cualquier implementación.

## Git

Los agentes no pueden ejecutar automáticamente:

- `git commit`
- `git push`
- `git pull`
- `git merge`
- `git rebase`
- `git tag`
- Creación de releases o pull requests

No sobrescribir cambios locales preexistentes.

## Proyecto

El plan de ejecución se encuentra en:

`docs/plans/plan_quality_expiry_control.md`

Solo puede existir una fase activa.

No iniciar la siguiente fase sin autorización expresa del usuario.