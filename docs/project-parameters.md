# Parámetros del proyecto

## Aplicación principal

| Parámetro | Valor declarado |
|---|---|
| Carpeta | `QualityExpire` |
| Nombre | Quality & Expiry Control |
| Publisher | MZR |
| App ID | `6c447e9b-09fa-4da9-ab00-d046cfa40d7a` |
| Versión | `1.0.0.0` |
| Platform | `29.0.58863.0` |
| Application | `29.1.57326.58895` |
| Runtime | `18.0` |
| Rango | `50100-50149` |
| Dependencias explícitas | Ninguna |

El objetivo aprobado es PTE OnPrem 29.1
([DEC-001](decisions.md#dec-001--objetivo-pte-onprem)). El manifiesto no declara
`target` explícitamente: no se ha modificado para esta fase. El prefijo previsto
`MZRQE` figura en la extensión de página existente; anteriormente se documentó
también en `QualityExpire/AppSourceCop.json`, archivo versionado en `94c6964` y
eliminado en el commit local `71d534055c317483aa5ded240ffc0a22906472f9`.
Ya no está en disco. No se ha aprobado un cambio de prefijo ni de rango.

## Repositorio y decisiones pendientes

- Rama local actual comprobada: `feature/configure-algo-tests`.
- Política de versionado: pendiente de decisión.
- Método de publicación en sandbox: pendiente de decisión.

## Aplicación de tests

| Parámetro | Valor declarado |
|---|---|
| Carpeta / nombre | `QualityExpire.Test` |
| Publisher | MZR |
| App ID | `4fc1768d-4f6b-4abc-9756-75ff4c21fbfc` |
| Versión | `1.0.0.0` |
| Platform / Application | `1.0.0.0` / `22.0.0.0` |
| Runtime | No declarado explícitamente |
| Rango | `50150-50199` |
| Dependencias | Microsoft Library Assert y Any `22.0.0.0`; aplicación principal `1.0.0.0` |

## CI y pruebas

GitHub Actions usa AL-Go para un proyecto PTE, con país `es`, app principal
`QualityExpire` y test app `QualityExpire.Test`. La ejecución CI
[#11](https://github.com/MiguelA-Zurita/InventoryControl/actions/runs/49177989180)
del commit `94c6964476bdb45ff1652b0a97e92fafca7ccd29` pasó en sandbox
`29.2.59433.59783`; no valida el objetivo OnPrem 29.1 ni cambios posteriores.
Véase [testing.md](testing.md). No se autorizan despliegues por estos parámetros.