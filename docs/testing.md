# Pruebas

La app independiente `QualityExpire.Test` ya está integrada en AL-Go y depende
de `QualityExpire`, Microsoft Library Assert y Microsoft Any. La codeunit
`50150 "HelloWorld Test"` comprueba el mensaje de la extensión de página
`50100 "MZRQE Customer"`; no prueba funcionalidad de calidad ni caducidad.
No se ha cambiado esa infraestructura.

## Evidencia

- **PASSED, histórico**: [CI #11](https://github.com/MiguelA-Zurita/InventoryControl/actions/runs/49177989180),
  commit `94c6964476bdb45ff1652b0a97e92fafca7ccd29`: el log de `Build`
  registra `TestHelloWorldMessage Success` en sandbox español
  `29.2.59433.59783`. La acción separada `Run Tests` se omite porque en esta
  ejecución los tests se ejecutaron dentro de `Build`.
- **NOT EXECUTED**: CI del HEAD `71d534055c317483aa5ded240ffc0a22906472f9`
  y de los cambios locales. Frente a `94c6964`, ese commit solo elimina el
  archivo versionado `QualityExpire/AppSourceCop.json`.
- **PASSED, comunicado por AL Test**: tras la eliminación, recompilación
  local primero de la app principal y después de la app de tests, con símbolos
  29.1, CodeCop, UICop y PerTenantExtensionCop: código de salida `0` en ambas.
  Ambas presentan la advertencia `AA0215` relativa al nombre de archivo; se
  informó además `AA0247` de carácter informativo. No se ha repetido la
  compilación ni inspeccionado su log en esta revisión.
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