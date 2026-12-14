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

`.AL-Go/settings.json` identifica ambas carpetas. Sus opciones
`enableCodeCop` y `enableUICop` están activadas en cambios locales sin commit;
no estaban en la configuración versionada de la ejecución CI histórica
`94c6964`, por lo que esa ejecución no validó dichos cambios.
AL-Go v10.1 activa PerTenantExtensionCop por defecto para `type: PTE`;
según la documentación anterior, AppSourceCop no estaba activo en CI.
El usuario ha comunicado su eliminación y el archivo
`QualityExpire/AppSourceCop.json` estaba versionado en `94c6964` y fue eliminado
en el commit local `71d534055c317483aa5ded240ffc0a22906472f9`. Ya no está en
disco y no se recrea. Esto no demuestra la desactivación de reglas individuales.
La ejecución aislada indicada no demuestra que AppSourceCop sea incompatible
con PTE. La configuración efectiva puede verse afectada por variables AL-Go de
organización o repositorio y no se ha verificado con una nueva ejecución.

El workflow `.github/workflows/CICD.yaml` construye con AL-Go y genera
artefactos; se dispara manualmente o mediante push según sus filtros. Una
ejecución anterior usó sandbox 29.2, no el objetivo OnPrem 29.1. El workflow
puede utilizar secretos de GitHub para funciones opcionales como firma,
licencia o despliegue; se gestionan en GitHub, nunca como valores en archivos
versionados. No se han configurado secretos ni activado despliegues.
Véase [testing.md](testing.md) para el estado y la evidencia.
