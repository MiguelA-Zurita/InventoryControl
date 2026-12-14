# Quality & Expiry Control

Extensión AL para Microsoft Dynamics 365 Business Central OnPrem que preparará el control de calidad y caducidad para inventario por lote.

## Estado

- Fase 0: descubrimiento y preparación.
- No se han implementado aún estados de calidad, cuarentena, inspecciones, bloqueos ni trazabilidad funcional.
- La aplicación productiva se encuentra en `QualityExpire/`.
- La aplicación independiente de pruebas existente se encuentra en `QualityExpire.Test/`.

## Desarrollo

- Idioma base: `en-US`.
- Traducción objetivo: `es-ES`.
- Prefijo: `MZRQE`.
- Rango principal: `50100-50149`.
- Rango de pruebas: `50150-50199`.
- El pipeline usa GitHub Actions y AL-Go.

Consulte [docs/setup.md](docs/setup.md) y [docs/testing.md](docs/testing.md) para reproducir la preparación local y las pruebas disponibles.
