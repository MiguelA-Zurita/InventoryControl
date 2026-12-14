# Pruebas

La app independiente `QualityExpire.Test` ya está integrada en AL-Go y depende
de `QualityExpire`, Microsoft Library Assert y Microsoft Any. La codeunit
`50150 "HelloWorld Test"` comprueba el mensaje de la extensión de página
`50100 "MZRQE Customer"`; no prueba funcionalidad de calidad ni caducidad.
No se ha cambiado esa infraestructura.

## Evidencia

- **PASSED, histórico**: [CI 49359162074](https://github.com/MiguelA-Zurita/InventoryControl/actions/runs/49359162074),
  commit `9365cf2ab4ee5f0ffbafb75128630701c3e71423`: un test,
  `TestHelloWorldMessage`, pasó en sandbox `29.2.59433.59821`. El test se
  ejecutó dentro de `Build`; el paso separado `Run Tests` se omitió. Los
  valores efectivos fueron `enableCodeCop: false`, `enableUICop: false` y
  `enablePerTenantExtensionCop: true`.
- **NOT EXECUTED**: CI para los cambios locales que proponen
  `enableCodeCop: true` y `enableUICop: true` en `.AL-Go/settings.json`,
  sin cambiar la configuración de PerTenantExtensionCop. La ejecución histórica
  no valida esta configuración propuesta.
- **PASSED, local**: AL Test compiló primero la app principal y después la app
  de tests con símbolos 29.1, CodeCop, UICop y PerTenantExtensionCop: código
  de salida `0` en ambas. Cada app presenta la advertencia `AA0215` relativa
  al nombre de archivo y el aviso informativo `AA0247` sobre namespaces.
  Esta compilación no valida la configuración efectiva del CI.
- **NOT EXECUTED**: ejecución local del test; el archivo de configuración
  inspeccionado del runner no tiene URL de servicio ni contenedor remoto.
- **NOT EXECUTED**: ejecución de tests contra el objetivo OnPrem 29.1. El
  resultado del sandbox 29.2 no demuestra compatibilidad con ese entorno.
- **NOT IMPLEMENTED**: pruebas de funcionalidad de dominio.

Para repetir CI, usar el workflow existente `CI/CD` en GitHub Actions sobre la
revisión que se quiera validar; sus artefactos incluyen resultados de pruebas.
No se ha lanzado un workflow ni se ha publicado una app en esta fase.
Para compilación local y requisitos de símbolos, consultar [setup.md](setup.md).

Estados de seguimiento: `PASSED`, `FAILED`, `NOT EXECUTED`,
`NOT IMPLEMENTED` y `BLOCKED`.