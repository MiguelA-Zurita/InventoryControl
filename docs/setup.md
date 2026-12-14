# Configuración y compilación

## Requisitos

- VS Code con extensión AL compatible con runtime `18.0`.
- Símbolos de Platform `29.0.58863.0` y Application `29.1.57326.58895`
  para la app principal. Para la test app también son necesarios los símbolos
  correspondientes a Library Assert, Any y la app principal.
- Un entorno OnPrem 29.1 autorizado y sus símbolos son necesarios para validar
  la compatibilidad de destino; compilar contra símbolos no prueba ejecución.

Compilar primero `QualityExpire/app.json` y después `QualityExpire.Test/app.json`
con los símbolos de sus dependencias disponibles. En VS Code, abrir cada carpeta
de proyecto y usar `AL: Package`; obtener símbolos del entorno autorizado cuando
sea necesario. No se deben incluir credenciales en el repositorio.

Para análisis local, activar `al.enableCodeAnalysis` y seleccionar
`${CodeCop}`, `${UICop}` y `${PerTenantExtensionCop}` en `al.codeAnalyzers`.
El 14 de diciembre de 2026 se ejecutó AppSourceCop sobre una copia aislada de
la app principal con símbolos 29.1: **FAILED**. Se notificaron errores AS0084
por el rango PTE `50100-50149` y AS0051 por la ausencia de logo y
`contextSensitiveHelpUrl`, y el aviso AS0092 por la ausencia de
`applicationInsightsConnectionString`. Puede haber más hallazgos; el resultado
histórico se conserva sin volver a ejecutar ni verificar el log en esta revisión.
El objetivo aprobado es PTE OnPrem, no la preparación para AppSource
([DEC-001](decisions.md#dec-001--objetivo-pte-onprem)).
No se ha comprobado que se hayan desactivado reglas individuales.

## CI existente

`.AL-Go/settings.json` identifica ambas carpetas y propone explícitamente
`enableCodeCop: true` y `enableUICop: true` en los cambios locales; no modifica
la configuración de PerTenantExtensionCop.

La [ejecución histórica 49359162074](https://github.com/MiguelA-Zurita/InventoryControl/actions/runs/49359162074)
del commit `9365cf2` terminó **PASSED** con un test satisfactorio en sandbox
`29.2.59433.59821`. Sus valores efectivos fueron `enableCodeCop: false`,
`enableUICop: false` y `enablePerTenantExtensionCop: true`. No valida la
configuración local propuesta: CI para los cambios locales está **NOT EXECUTED**.
Las variables AL-Go de organización o repositorio pueden afectar a la
configuración efectiva; debe comprobarse en la próxima ejecución.

`QualityExpire/AppSourceCop.json` fue eliminado en el commit `71d5340`.
Esto no demuestra la desactivación de reglas individuales ni que AppSourceCop
sea incompatible con PTE.

El workflow `.github/workflows/CICD.yaml` construye con AL-Go y genera
artefactos; se dispara manualmente o mediante push según sus filtros. El
sandbox 29.2 de la ejecución histórica no es el objetivo OnPrem 29.1. El workflow
puede utilizar secretos de GitHub para funciones opcionales como firma,
licencia o despliegue; se gestionan en GitHub, nunca como valores en archivos
versionados. No se ha verificado la configuración externa de secretos.
No se han activado despliegues en esta fase.
Véase [testing.md](testing.md) para el estado y la evidencia.
