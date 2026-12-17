# Pruebas

La app independiente `QualityExpire.Test` ya está integrada en AL-Go y depende
de `QualityExpire`, Microsoft Library Assert y Microsoft Any. La codeunit
`50150 "HelloWorld Test"` comprueba el mensaje de la extensión de página
`50100 "MZRQE Customer"`; no prueba funcionalidad de calidad ni caducidad.
No se ha cambiado esa infraestructura.

## Evidencia

- **PASSED, histórico**: [CI 49376495289](https://github.com/MiguelA-Zurita/InventoryControl/actions/runs/49376495289),
  commit `7057a47f41c4f73cff2501ab1a2c7dc3f26b6e91`: `Build` compiló
  ambas apps en sandbox `29.2.59433.59821/es` con CodeCop, UICop y
  PerTenantExtensionCop activos. `TestHelloWorldMessage` pasó: 1/1,
  0 fallidos y 0 omitidos. El test se ejecutó dentro de `Build`; el paso
  separado `Run Tests` se omitió. Los trabajos `Deploy` y `Deliver` se omitieron.
  Esta ejecución no valida código ni cambios posteriores a ese commit.
- **PASSED, local**: AL Test compiló primero la app principal y después la app
  de tests con símbolos 29.1, CodeCop, UICop y PerTenantExtensionCop: código
  de salida `0` en ambas. Cada app presenta la advertencia `AA0215` relativa
  al nombre de archivo y el aviso informativo `AA0247` sobre namespaces.
  Esta compilación local no sustituye la evidencia del CI.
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