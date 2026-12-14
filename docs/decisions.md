# Decisiones

## DEC-001 — Objetivo PTE OnPrem

- **Fecha:** 2026-12-14.
- **Estado:** aprobado.
- **Autor y aprobador:** usuario humano; nombre no facilitado.
- **Agente proponente:** ninguno; decisión propuesta directamente por el usuario.
- **Evidencia de aprobación:** instrucción textual del usuario del 2026-12-14:
  «Acabo de eliminar AppSourceCop, esta extensión se hará en PTE. Continua con el proyecto.»

### Contexto

El objetivo OnPrem 29.1 y el tipo de proyecto AL-Go PTE ya estaban documentados.
Según el registro previo, el 14 de diciembre de 2026 se ejecutó AppSourceCop
sobre una copia aislada de la app principal con símbolos 29.1: **FAILED**.
Se notificaron errores AS0084 por el rango PTE `50100-50149`, AS0051 por la
ausencia de logo y `contextSensitiveHelpUrl`, y el aviso AS0092 por la ausencia
de `applicationInsightsConnectionString`. Puede haber más hallazgos; ese
resultado no demuestra incompatibilidad del analizador con PTE.

El usuario comunica la eliminación de AppSourceCop. El archivo
`QualityExpire/AppSourceCop.json` estaba versionado en `94c6964` y fue eliminado
en el commit local `71d534055c317483aa5ded240ffc0a22906472f9`; ya no está en
disco. La eliminación no demuestra que se haya desactivado ninguna regla individual.
No se ha comprobado de nuevo la ejecución histórica ni su log.

### Decisión

Continuar la extensión como PTE para Business Central OnPrem 29.1, sin exigir
preparación ni publicación AppSource como objetivo actual. Se conserva la app
de tests independiente. Esta decisión no aprueba el modelo de datos, no altera
el alcance funcional del MVP ni autoriza cambios de IDs, rangos o dependencias.

### Alternativa considerada

Orientar la extensión a AppSource, con sus validaciones y requisitos
correspondientes: no es el objetivo elegido. Una futura decisión humana sería
necesaria para adoptarlo; no se ha documentado un motivo adicional de descarte.

### Consecuencias y límites

- Priorizar los analizadores aplicables a PTE y conservar el resultado histórico
  **FAILED** de AppSourceCop; no se afirma que la extensión esté preparada para AppSource.
- No inferir supresiones ni excepciones de reglas individuales, ni recrear el
  archivo eliminado. La configuración efectiva de CI puede depender de variables
  externas y requiere verificación para cada ejecución.
- La validación en OnPrem 29.1, el modelo de datos y los demás criterios y
  aprobaciones de fase siguen pendientes; esta decisión no completa una fase.
