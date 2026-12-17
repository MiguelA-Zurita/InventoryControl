# Plan de orquestación multiagente: Quality & Expiry Control

## 1. Objetivo

Construir una extensión AL para Microsoft Dynamics 365 Business Central OnPrem que gestione:

- Control de calidad por lote.
- Estados de cuarentena, liberación, rechazo, bloqueo y caducidad.
- Inspecciones de calidad.
- Alertas de caducidad.
- Bloqueos operativos.
- No conformidades.
- Trazabilidad ascendente y descendente.
- Informes y API de solo lectura.

La solución deberá integrarse con los procesos estándar mediante mecanismos de extensibilidad soportados. El objetivo aprobado es PTE OnPrem 29.1; la preparación o publicación en AppSource no es un objetivo actual y requeriría una nueva decisión humana ([DEC-001](../decisions.md#dec-001--objetivo-pte-onprem)).

El desarrollo se realizará por incrementos pequeños y verificables. Ninguna fase podrá avanzar sin cumplir sus criterios de salida y recibir aprobación humana cuando implique decisiones funcionales, arquitectónicas, de despliegue o de alcance.

### Pendientes tras DEC-001

- La decisión PTE no completa ninguna fase ni aprueba el modelo de datos.
- La validación en OnPrem 29.1 sigue pendiente; el CI histórico en sandbox
  29.2 no la sustituye. La política de versionado y el método de publicación
  en sandbox siguen pendientes de decisión.
- Aclarar con la persona responsable la relación de no conformidades, informes
  y API —citados en el objetivo y las fases 6 y 7— con la lista del MVP, que
  no los incluye explícitamente. Esta observación no modifica el alcance.
- Siguen vigentes los criterios de salida y las aprobaciones humanas de cada
  fase, incluido el modelo de datos; no se autoriza el avance por esta nota.

---

## 2. Alcance del MVP

El MVP incluirá:

1. Configuración de control de calidad.
2. Estados de lote y transiciones controladas.
3. Historial y auditoría de cambios.
4. Inspección manual.
5. Liberación, rechazo y bloqueo manual.
6. Cuarentena automática en recepciones de compra.
7. Creación automática de inspecciones.
8. Bloqueo de lotes no conformes en:
   - Ventas.
   - Transferencias.
   - Consumos de producción.
   - Ajustes negativos.
9. Alertas de caducidad.
10. Bloqueo automático de lotes caducados.
11. Trazabilidad básica.
12. Tests automatizados críticos.
13. Documentación técnica y funcional mínima.
14. Pipeline reproducible de compilación y análisis.

Quedan fuera del MVP, salvo aprobación expresa:

- Certificados de calidad avanzados.
- Integraciones externas.
- Power BI.
- Aplicaciones móviles.
- Gestión CAPA avanzada.
- Firma digital.
- Automatismos específicos de un cliente.
- Publicación efectiva en AppSource.
- Vídeo comercial o material de marketing.

---

## 3. Restricciones técnicas obligatorias

### 3.1 Compatibilidad OnPrem

- Solo AL compatible con Business Central OnPrem.
- Sin DotNet.
- Sin control de archivos locales.
- Sin dependencias on-premises.
- Sin acceso directo a SQL.
- Sin modificar objetos estándar.
- Las llamadas externas, si se autorizan posteriormente, utilizarán HTTPS.
- No se almacenarán credenciales, secretos o tokens en código ni configuración versionada.

### 3.2 Extensibilidad

- Usar extensiones de tabla y página cuando corresponda.
- Usar eventos estándar verificados.
- No inventar nombres, parámetros o disponibilidad de eventos.
- Cada punto de extensión deberá clasificarse como:
  - `VERIFICADO`.
  - `PENDIENTE DE VERIFICACIÓN`.
  - `NO DISPONIBLE`.
- Si no existe un evento adecuado, documentar la limitación y la alternativa antes de implementar.

### 3.3 Diseño y actualización

- Rango de objetos propio.
- Prefijo y sufijo consistentes.
- Permission sets separados por rol.
- Codeunits de instalación y actualización cuando sean necesarias.
- No eliminar ni reutilizar campos publicados.
- No cambiar el tipo de campos persistentes en versiones posteriores.
- Registrar en documentación cualquier decisión que afecte a upgrades.
- Mantener compatibilidad hacia atrás siempre que resulte razonable.

### 3.4 Interfaz y traducciones

- Código fuente y nombres técnicos en inglés.
- Textos de interfaz traducibles.
- Idioma base `en-US`.
- Traducción `es-ES`.
- Captions y ToolTips en campos y acciones visibles.
- Mensajes de error claros, accionables y sin información técnica innecesaria.
- Cumplimiento de las reglas aplicables de accesibilidad y UICop.

### 3.5 Calidad

Configurar y ejecutar los analizadores aplicables al objetivo PTE:

- CodeCop.
- UICop.
- PerTenantExtensionCop.

AppSourceCop no es una exigencia del objetivo actual. Su ejecución aislada histórica
del 14 de diciembre de 2026 fue **FAILED**; véase [DEC-001](../decisions.md#dec-001--objetivo-pte-onprem).
La eliminación comunicada por el usuario no implica que se hayan desactivado
reglas individuales ni que AppSourceCop sea incompatible con PTE. La
configuración efectiva debe verificarse para cada ejecución pertinente.

No se podrán desactivar reglas sin:

1. Identificar la regla.
2. Explicar el motivo.
3. Evaluar una corrección real.
4. Registrar la excepción.
5. Obtener aprobación cuando afecte a AppSource o seguridad.

### 3.6 Pruebas

- Los tests estarán en una app independiente.
- Los datos de prueba se crearán mediante librerías, codeunits y métodos de inicialización controlados.
- Los tests no dependerán de datos manuales preexistentes.
- Los tests deberán ser repetibles e independientes.
- Cada prueba restaurará o aislará los datos que haya generado.
- Se distinguirá siempre entre:
  - Prueba ejecutada correctamente.
  - Prueba ejecutada con errores.
  - Prueba preparada pero no ejecutada.
  - Prueba bloqueada.

### 3.7 Estrategia de testing

- La aplicación independiente `QualityExpire.Test` que ya forma parte del repositorio se conserva y se usa como infraestructura de tests existente.
- No se creará otra aplicación independiente de tests sin autorización expresa.
- Los escenarios y criterios de prueba deberán definirse desde el inicio.
- Los tests automatizados podrán implementarse temporalmente dentro del proyecto actual únicamente cuando resulte compatible con sus dependencias y no afecte al paquete productivo previsto.
- Antes de preparar una release distribuible se verificará explícitamente que se conserva la separación de los tests en la aplicación independiente existente.
- No se añadirán dependencias de testing a la aplicación productiva sin revisar previamente su impacto.
- El agente `al-test` no creará una aplicación independiente adicional sin autorización expresa.
- La ausencia de tests automatizados deberá informarse como `NOT IMPLEMENTED` o `NOT EXECUTED`, nunca como un resultado satisfactorio.

---

## 4. Parámetros obligatorios del proyecto

Antes de modificar `app.json`, el Orquestador deberá verificar que están definidos:

- Nombre de la aplicación.
- Publisher.
- ID de la aplicación principal.
- ID de la aplicación de tests.
- Prefijo o sufijo.
- Rango de objetos.
- Versión inicial.
- Business Central objetivo.
- `application`.
- `platform`.
- `runtime`.
- País del artefacto.
- Política de versionado.
- Repositorio y rama de trabajo.
- Entorno de compilación.
- Entorno de pruebas.
- Método de publicación en sandbox.

Ningún agente podrá inventar estos valores.

Si falta alguno de los valores necesarios para la fase actual, esta deberá marcarse como `BLOQUEADA`.

---

## 5. Equipo de agentes

### 5.1 BC Orchestrator

Responsable de:

- Leer este plan.
- Determinar la fase activa.
- Verificar los criterios de entrada.
- Dividir la fase en tareas verificables.
- Delegar cada tarea al agente adecuado.
- Impedir que se avance fuera del alcance.
- Validar entregables y evidencias.
- Mantener el registro de decisiones.
- Solicitar aprobación humana cuando corresponda.
- Consolidar el informe final de cada fase.

El Orquestador no implementará código funcional.

### 5.2 BC Analyst

Responsable de:

- Analizar requisitos funcionales y técnicos.
- Inspeccionar código y símbolos disponibles.
- Mapear procesos estándar.
- Verificar eventos y puntos de extensibilidad.
- Diseñar arquitectura y componentes.
- Diseñar el modelo de datos.
- Definir estados y transiciones.
- Evaluar rendimiento, concurrencia y upgrades.
- Diseñar permisos, auditoría y telemetría.
- Registrar decisiones y alternativas.

El Analista no modificará código funcional.

### 5.3 AL Developer

Responsable de:

- Implementar exclusivamente el diseño aprobado.
- Crear objetos AL y extensiones.
- Configurar apps, analizadores y reglas.
- Crear scripts, tareas y pipeline.
- Mantener documentación técnica relacionada con sus cambios.
- Compilar los proyectos cuando las herramientas estén disponibles.
- Revisar su propio diff antes de entregar.

El Desarrollador no tomará decisiones funcionales o arquitectónicas críticas por su cuenta.

### 5.4 AL Reviewer

Responsable de revisar:

- Arquitectura.
- Modelo de datos.
- Calidad del código.
- Seguridad.
- Rendimiento.
- Concurrencia.
- Transacciones.
- Permisos.
- Compatibilidad OnPrem.
- Extensibilidad.
- Upgrade safety.
- Analizadores.
- Cumplimiento del objetivo PTE OnPrem; evaluar AppSource solo si se aprueba como objetivo futuro.
- Alcance de cada fase.

El Revisor no modificará directamente el código durante una revisión. Devolverá hallazgos al Desarrollador.

### 5.5 AL Test

Responsable de:

- Convertir criterios de aceptación en pruebas.
- Crear o implementar test codeunits cuando se le autorice.
- Mantener la matriz de pruebas.
- Ejecutar tests disponibles.
- Documentar evidencia.
- Validar regresiones.
- Probar permisos, idempotencia, instalación y actualización.
- Distinguir resultados ejecutados de resultados previstos.

---

## 6. Reglas de orquestación

### 6.1 Ejecución por fases

- Las fases se ejecutarán en orden.
- Solo habrá una fase activa.
- No se adelantará trabajo funcional de fases posteriores.
- Cada fase tendrá criterios de entrada y salida.
- Los cambios serán pequeños y revisables.
- Una fase no completada no desbloquea la siguiente.

### 6.2 Estados de una fase

Cada fase deberá terminar con uno de estos estados:

- `COMPLETADA`: todos los criterios obligatorios se han cumplido.
- `PARCIAL`: existen entregables válidos, pero quedan criterios no bloqueantes.
- `BLOQUEADA`: falta una decisión, herramienta, entorno o validación obligatoria.
- `RECHAZADA`: la revisión detecta problemas que invalidan el resultado.

### 6.3 Gate de revisión

Toda fase que modifique código deberá seguir este ciclo:

1. Análisis.
2. Diseño o plan técnico.
3. Implementación.
4. Compilación.
5. Ejecución de analizadores.
6. Ejecución de tests aplicables.
7. Revisión.
8. Corrección de hallazgos bloqueantes y altos.
9. Nueva validación.
10. Informe final.
11. Aprobación humana cuando sea necesaria.

### 6.4 Aprobación humana obligatoria

Se necesita aprobación explícita antes de:

- Aprobar el modelo de datos inicial.
- Cambiar IDs o prefijos.
- Añadir dependencias.
- Desactivar reglas de analizadores.
- Modificar el alcance del MVP.
- Implementar una alternativa por ausencia de eventos estándar.
- Realizar migraciones de datos.
- Publicar en sandbox.
- Crear commits, tags, releases o pull requests.
- Ejecutar despliegues.
- Cambiar una API publicada.
- Eliminar datos u objetos.
- Iniciar una fase posterior cuando la anterior esté parcial.

### 6.5 Control de Git

Antes de cada fase:

- Ejecutar o solicitar `git status --short`.
- Identificar cambios preexistentes.
- No sobrescribir cambios del usuario.
- No modificar archivos ajenos al alcance.

Al finalizar:

- Mostrar los archivos modificados.
- Mostrar `git status --short`.
- Mostrar `git diff --stat`.
- Revisar el diff completo de los cambios propios.

Los agentes no realizarán automáticamente:

- `commit`.
- `push`.
- `merge`.
- `rebase`.
- Creación de tags.
- Creación de pull requests.
- Eliminación de ramas.

---

## 7. Artefactos de documentación

Mantener como mínimo:

- `README.md`
- `CHANGELOG.md`
- `docs/architecture.md`
- `docs/decisions.md`
- `docs/data-model.md`
- `docs/integrations.md`
- `docs/permissions.md`
- `docs/testing.md`
- `docs/setup.md`
- `docs/user-guide.md`

Cada decisión registrada en `docs/decisions.md` incluirá:

- Identificador.
- Fecha.
- Estado.
- Contexto.
- Decisión.
- Alternativas consideradas.
- Consecuencias.
- Agente proponente.
- Evidencia disponible.
- Aprobación humana, cuando corresponda.

---

# 8. Fases

## Fase 0: Descubrimiento y preparación

### Estado: PARCIAL (14 de diciembre de 2026)

- **PASSED**, evidencia histórica: [CI 49376495289](https://github.com/MiguelA-Zurita/InventoryControl/actions/runs/49376495289)
  sobre `7057a47f41c4f73cff2501ab1a2c7dc3f26b6e91`: `Build` compiló
  ambas apps con CodeCop, UICop y PerTenantExtensionCop activos y ejecutó
  `TestHelloWorldMessage` (1/1, 0 fallidos, 0 omitidos) en sandbox
  `29.2.59433.59821/es`. El paso separado `Run Tests` y los trabajos `Deploy`
  y `Deliver` se omitieron. No acredita ejecución OnPrem 29.1 ni cambios
  posteriores al commit.
- **NOT EXECUTED**: validación de ejecución en OnPrem 29.1. La revisión de
  secretos fue limitada y no exhaustiva, por lo que no acredita por sí sola
  el criterio de ausencia de secretos versionados.
- **Observaciones de revisión pendientes**: riesgo medio por `paths-ignore`
  para workflows y por referencias de acciones mediante tags en lugar de SHA;
  riesgo bajo por el HelloWorld preexistente. Su tratamiento requiere revisión
  y decisión; esta nota no modifica configuración ni código.
- Pendientes la política de versionado, el método de publicación en sandbox,
  la verificación de los criterios de salida y la aprobación correspondiente.
  La fase no está completada y no se inicia la Fase 1.

### Objetivo

Preparar una base reproducible sin implementar funcionalidad del dominio.

### Tareas

#### BC Analyst

- Inspeccionar y validar la estructura existente de la aplicación principal.
- Configurar o revisar app.json: ID, versión, plataforma/aplicación objetivo, dependencias mínimas y features.
- Configurar analizadores, ruleset y convenciones de nombres.
- Validar el rango de objetos y prefijo utilizado por el proyecto.
- Preparar el mecanismo de compilación.
- Preparar sandbox con datos demo cuando esté disponible y autorizado.
- Documentar la estrategia inicial de testing en docs/testing.md.
- Preparar el pipeline de build y análisis.
- Conservar y verificar la aplicación independiente de tests existente `QualityExpire.Test`, sin crear otra.

#### AL Developer

- Crear o ajustar la app principal.
- Conservar y verificar la app de tests existente `QualityExpire.Test`, sin crear otra.
- Configurar `app.json`.
- Configurar analizadores.
- Configurar rulesets.
- Crear estructura inicial de documentación.
- Preparar tareas de compilación.
- Preparar pipeline.
- Crear objetos mínimos únicamente si son necesarios para validar la estructura.

#### AL Test

- Verificar la app de tests.
- Preparar una prueba mínima de infraestructura.
- Documentar cómo se ejecutarán las pruebas.
- Validar el orden de compilación de dependencias.

#### AL Reviewer

- Verificar:
  - IDs.
  - Prefijos.
  - Dependencias.
  - Compatibilidad OnPrem.
  - Configuración de analizadores.
  - Seguridad del pipeline.
  - Ausencia de funcionalidad adelantada.

### Criterios de salida

- App principal compilable.
- Analizadores configurados.
- Pipeline preparado.
- Estructura documental creada.
- Sin secretos versionados.
- Sin funcionalidad perteneciente a fases posteriores.
- Sin hallazgos bloqueantes o altos abiertos.

La publicación en sandbox solo será obligatoria si existe un entorno configurado y se ha autorizado expresamente.

---

## Fase 1: Arquitectura y diseño funcional

### Objetivo

Congelar el diseño del MVP antes de desarrollar objetos funcionales.

### BC Analyst

Definir:

- Componentes.
- Modelo de datos.
- Estados del lote.
- Transiciones permitidas.
- Responsabilidades de cada componente.
- Integración con el seguimiento estándar.
- Procesos afectados.
- Eventos candidatos.
- Permisos.
- Auditoría.
- Telemetría.
- Estrategia de instalación y actualización.

### Modelo inicial de estados

Como mínimo, evaluar:

- `Quarantine`.
- `Pending Inspection`.
- `Released`.
- `Rejected`.
- `Blocked`.
- `Expired`.

Para cada transición se documentará:

- Estado inicial.
- Estado final.
- Acción que la provoca.
- Usuario o proceso autorizado.
- Validaciones.
- Registro de auditoría.
- Posibilidad de reversión.
- Efectos operativos.

### Procesos que se deben mapear

- Recepción de compra.
- Devolución de compra.
- Venta.
- Devolución de venta.
- Transferencia.
- Diario de producto.
- Diario de reclasificación.
- Consumo de producción.
- Salida de almacén.
- Pick.
- Registro de almacén.
- Reservas y seguimiento de productos.
- Ajustes de inventario.

### AL Reviewer

Validar:

- Que no se replique innecesariamente información estándar.
- Que el diseño soporte múltiples lotes por documento.
- Que no se dependa exclusivamente de validaciones de interfaz.
- Que los bloqueos se apliquen también en procesos de registro.
- Que el modelo soporte upgrades.
- Que los subscribers tengan lógica mínima.
- Que el diseño evite consultas repetidas en procesos masivos.

### Entregables

- Arquitectura.
- Modelo de datos.
- Diagrama de estados.
- Catálogo de integraciones.
- Modelo de permisos.
- Modelo de auditoría.
- Diseño de telemetría.
- Matriz inicial de pruebas.
- Registro de decisiones.

### Criterios de salida

- Diseño aprobado por el Revisor.
- Eventos críticos verificados o marcados como pendientes.
- Modelo de datos aprobado por una persona.
- Alcance del MVP congelado.
- Sin decisiones arquitectónicas críticas abiertas.

---

## Fase 2: Núcleo de calidad

### Objetivo

Implementar el dominio básico sin integraciones automáticas con procesos de registro.

### Funcionalidad

- Configuración global.
- Configuración por artículo.
- Estados de lote.
- Historial de estados.
- Plantillas de inspección.
- Líneas o criterios de inspección.
- Inspecciones.
- Resultado de inspección.
- Liberación manual.
- Rechazo manual.
- Bloqueo manual.
- Motivos.
- Auditoría.
- Permission sets.

### Reglas

- Toda transición debe pasar por una codeunit de dominio.
- Las páginas no modificarán directamente estados persistentes.
- Las transiciones inválidas deben generar errores claros.
- Las acciones sensibles comprobarán permisos.
- Los cambios de estado deberán ser atómicos.
- Ningún estado podrá cambiar sin dejar auditoría.

### Pruebas mínimas

- Crear inspección.
- Completar inspección conforme.
- Completar inspección no conforme.
- Liberar un lote.
- Rechazar un lote.
- Bloquear un lote.
- Intentar una transición inválida.
- Intentar ejecutar una acción sin permisos.
- Comprobar historial.
- Comprobar comportamiento con artículo sin control.

### Criterios de salida

- Flujo manual completo operativo.
- Transiciones centralizadas.
- Historial correcto.
- Permisos verificados.
- Tests críticos en verde.
- Sin hallazgos bloqueantes o altos.

---

## Fase 3: Compras y cuarentena automática

### Objetivo

Aplicar control de calidad al recibir lotes mediante compras.

### Funcionalidad

- Detectar lotes realmente registrados.
- Aplicar cuarentena cuando el artículo requiera inspección.
- Crear una inspección por la unidad funcional definida en el diseño.
- Evitar duplicados durante reintentos o registros parciales.
- Mostrar estado de calidad en páginas estándar relevantes.
- Mantener sin cambios los artículos no controlados.

### Casos especiales

- Recepciones parciales.
- Varias líneas con el mismo artículo.
- Varios lotes en una línea.
- Mismo lote en varios documentos.
- Deshacer recepción.
- Devoluciones.
- Registro desde almacén.
- Registro repetido o cancelado.
- Artículos sin seguimiento de lote.

### Criterios de salida

- La recepción crea cuarentena e inspección según configuración.
- No se generan inspecciones duplicadas.
- Los artículos sin control conservan el comportamiento estándar.
- Los escenarios parciales están probados.
- Eventos de integración verificados.
- Sin hallazgos bloqueantes o altos.

---

## Fase 4: Bloqueos operativos

### Objetivo

Impedir que inventario no conforme se utilice en procesos de salida.

### Procesos mínimos

- Venta.
- Transferencia.
- Consumo de producción.
- Ajustes negativos.
- Procesos de almacén aplicables.

### Regla de seguridad

La validación no dependerá únicamente de páginas o lookups. Deberá existir una comprobación en el flujo de negocio o registro que no pueda eludirse mediante:

- Web services.
- APIs.
- Diarios.
- Procesos en background.
- Extensiones de terceros.
- Automatizaciones.

### Rendimiento

- Evitar lecturas por cada registro cuando pueda resolverse por conjuntos.
- Utilizar claves y filtros adecuados.
- Evitar lógica pesada dentro de subscribers.
- Medir o revisar escenarios de registro masivo.
- No bloquear tablas más tiempo del necesario.

### Mensajes

Cada bloqueo deberá indicar:

- Lote afectado.
- Estado.
- Operación bloqueada.
- Acción recomendada.

La sugerencia de lotes alternativos solo se implementará si puede hacerse de forma fiable y eficiente.

### Criterios de salida

- Los lotes no válidos no pueden consumirse.
- Los artículos no controlados no cambian de comportamiento.
- Las validaciones no pueden eludirse por procesos alternativos.
- Pruebas de regresión superadas.
- Rendimiento revisado.
- Sin hallazgos bloqueantes o altos.

---

## Fase 5: Caducidad y alertas

### Objetivo

Detectar lotes próximos a caducar y bloquear los caducados.

### Funcionalidad

- Umbral global.
- Umbral por artículo.
- Cálculo de días restantes.
- Job Queue Entry.
- Bloqueo de lotes caducados.
- Alertas de proximidad.
- Registro de ejecución.
- Panel de trabajo.
- Telemetría.

### Requisitos del proceso programado

- Idempotente.
- Reanudable.
- Seguro ante ejecuciones simultáneas.
- Sin alertas duplicadas.
- Capaz de procesar volúmenes razonables por lotes.
- Con trazabilidad de inicio, final, duración, resultado y errores.

### Pruebas

- Lote sin fecha.
- Lote ya caducado.
- Lote próximo a caducar.
- Lote fuera del umbral.
- Ejecuciones repetidas.
- Ejecuciones concurrentes.
- Cambio posterior de fecha.
- Configuración ausente.
- Error parcial durante el procesamiento.

### Criterios de salida

- Los caducados quedan bloqueados.
- Las alertas no se duplican.
- El proceso es idempotente.
- Existe evidencia de ejecución.
- El panel muestra información coherente.
- Sin hallazgos bloqueantes o altos.

---

## Fase 6: No conformidades y trazabilidad

### Objetivo

Registrar incidencias de calidad y localizar movimientos relacionados con un lote.

### Funcionalidad

- No conformidad.
- Tipo y causa.
- Descripción.
- Responsable.
- Fecha límite.
- Estado.
- Acción correctiva.
- Relación con inspección y lote.
- Bloqueo de lotes afectados.
- Trazabilidad ascendente.
- Trazabilidad descendente.

### Restricciones

- No copiar movimientos estándar a tablas propias sin justificación.
- Construir trazabilidad a partir de datos estándar cuando sea posible.
- Limitar consultas por filtros y claves.
- Prevenir recorridos circulares.
- Permitir limitar profundidad o volumen.

### Pruebas

- Crear no conformidad desde inspección.
- Asignar responsable.
- Registrar acción correctiva.
- Bloquear lote afectado.
- Seguir lote desde compra hasta venta.
- Seguir lote desde salida hasta entrada.
- Relaciones con transferencias.
- Relaciones con producción.
- Simular retirada.

### Criterios de salida

- Retirada reproducible de extremo a extremo.
- Resultados de trazabilidad verificables.
- Rendimiento aceptable con datos demo.
- Acciones sensibles protegidas.
- Sin hallazgos bloqueantes o altos.

---

## Fase 7: Informes y API

### Objetivo

Exponer información de calidad de forma segura.

### Funcionalidad

- Certificado de calidad.
- Informe de trazabilidad.
- Panel para el responsable de calidad.
- API versionada de solo lectura.

### API

- Versión explícita.
- Identificadores estables.
- Sin acciones de escritura.
- Permission set específico.
- Campos mínimos necesarios.
- Sin información sensible innecesaria.
- Compatibilidad documentada.
- Contrato de respuesta documentado.

### Pruebas

- Acceso con permisos.
- Acceso sin permisos.
- Filtrado.
- Paginación si resulta relevante.
- Lotes inexistentes.
- Datos parciales.
- Estabilidad del contrato.

### Criterios de salida

- Informes verificados.
- API protegida.
- Contrato documentado.
- Sin exposición indebida.
- Sin hallazgos bloqueantes o altos.

---

## Fase 8: Hardening OnPrem

### Objetivo

Preparar la solución para operación estable y futuras actualizaciones.

### Revisión del BC Analyst

- Arquitectura final.
- Dependencias.
- Modelo de actualización.
- Evolución de datos.
- Compatibilidad futura.
- Riesgos de volumen.
- Riesgos de concurrencia.

### Revisión del AL Reviewer

- Filtros.
- Claves.
- Lecturas repetidas.
- Bloqueos.
- Transacciones.
- Subscribers.
- Operaciones masivas.
- Permisos.
- Validación de entradas.
- Datos sensibles.
- Telemetría.
- Accesibilidad.
- Traducciones.
- Analizadores aplicables a PTE y resultado histórico de AppSourceCop, sin convertirlo en un requisito del objetivo actual.
- Excepciones registradas.

### Pruebas del AL Test

- Instalación limpia.
- Reinstalación cuando sea aplicable.
- Actualización desde versión anterior.
- Conservación de datos.
- Empresas múltiples.
- Roles y permisos.
- Procesamiento masivo.
- Jobs repetidos.
- Errores recuperables.
- Regresión completa del MVP.

### Criterios de salida

- Sin errores de compilación.
- Sin advertencias críticas.
- Sin hallazgos bloqueantes.
- Hallazgos altos resueltos.
- Tests críticos en verde.
- Upgrade probado.
- Documentación actualizada.
- Checklist OnPrem completado.

---

## Fase 9: Documentación y preparación de release

### Objetivo

Dejar el repositorio reproducible y preparado para una release controlada.

### AL Developer

Actualizar:

- README.
- CHANGELOG.
- Guía de instalación.
- Configuración.
- Datos demo.
- Arquitectura técnica.
- Variables del pipeline.
- Procedimiento de build.

### BC Analyst

Actualizar:

- Guía funcional.
- Flujos por rol.
- Decisiones.
- Limitaciones.
- Compatibilidad.
- Alcance del MVP.
- Backlog posterior al MVP.

### AL Test

Documentar:

- Matriz de pruebas.
- Cobertura.
- Resultados.
- Limitaciones.
- Procedimiento de reproducción de la demo.

### AL Reviewer

Realizar revisión final de:

- Código.
- Documentación.
- Seguridad.
- Versionado.
- Paquete.
- Evidencias.
- Deuda técnica.

### Acciones que requieren autorización

- Incrementar versión final.
- Firmar paquete.
- Crear commit.
- Crear tag.
- Crear release.
- Publicar artefactos.
- Desplegar en sandbox o producción.
- Crear pull request.

### Criterios de salida

- Repositorio reproducible.
- Documentación alineada con el código.
- Demo reproducible en un sandbox limpio.
- Compilación final correcta.
- Tests críticos en verde.
- Analizadores aceptados.
- Release preparada, pero no publicada sin autorización.

---

# 9. Matriz mínima de pruebas

| Área | Escenario | Resultado esperado |
|---|---|---|
| Configuración | Artículo sin control de calidad | Comportamiento estándar |
| Inspección | Inspección conforme | Lote liberado |
| Inspección | Inspección no conforme | Lote rechazado |
| Estados | Transición inválida | Operación rechazada |
| Auditoría | Cambio de estado | Historial completo |
| Permisos | Usuario no autorizado | Acción bloqueada |
| Compras | Recepción controlada | Cuarentena e inspección |
| Compras | Recepción parcial | Solo cantidades y lotes registrados |
| Compras | Reintento | Sin duplicados |
| Ventas | Lote no liberado | Registro bloqueado |
| Transferencias | Lote no liberado | Registro bloqueado |
| Producción | Lote no liberado | Consumo bloqueado |
| Ajustes | Ajuste negativo | Uso bloqueado |
| Caducidad | Lote caducado | Bloqueo automático |
| Alertas | Lote dentro del umbral | Una alerta |
| Idempotencia | Job repetido | Sin duplicados |
| Trazabilidad | Seguimiento ascendente | Entradas relacionadas |
| Trazabilidad | Seguimiento descendente | Salidas relacionadas |
| Upgrade | Actualización con datos | Sin pérdida de información |
| Integración | Artículo estándar | Sin regresión |
| Rendimiento | Volumen representativo | Sin degradación crítica |

La matriz detallada se mantendrá en `docs/testing.md`.

---

# 10. Criterios globales de aceptación

La solución solo podrá considerarse terminada cuando:

- Compile en el objetivo OnPrem definido.
- La app principal y la app de tests sean reproducibles.
- No se modifique código estándar.
- No existan dependencias no autorizadas.
- Los analizadores no presenten hallazgos bloqueantes.
- Las pruebas críticas estén en verde.
- Los bloqueos de calidad no puedan eludirse por procesos alternativos.
- Las acciones sensibles tengan permisos.
- Los cambios de estado tengan auditoría.
- Los procesos programados sean idempotentes.
- Las instalaciones y actualizaciones conserven los datos.
- La documentación coincida con la implementación.
- La demo pueda reproducirse en un sandbox limpio.
- Las acciones no ejecutadas estén claramente identificadas.
- No se afirme ningún resultado sin evidencia.

---

# 11. Formato de entrega por fase

El Orquestador deberá devolver:

## Fase

- Número.
- Nombre.
- Estado: `COMPLETADA`, `PARCIAL`, `BLOQUEADA` o `RECHAZADA`.

## Resumen

- Objetivo.
- Trabajo realizado.
- Resultado.

## Delegaciones

- Agente.
- Tarea delegada.
- Resultado.
- Evidencia.

## Entregables

- Archivos creados.
- Archivos modificados.
- Documentación actualizada.

## Validaciones

- Compilaciones ejecutadas.
- Analizadores ejecutados.
- Tests ejecutados.
- Publicaciones ejecutadas.

Para cada validación:

- Comando o mecanismo.
- Resultado.
- Evidencia.
- Estado: correcto, incorrecto, no ejecutado o bloqueado.

## Revisión

- Hallazgos bloqueantes.
- Hallazgos altos.
- Hallazgos medios.
- Hallazgos bajos.
- Correcciones realizadas.
- Riesgos aceptados.

## Decisiones

- Decisiones adoptadas.
- Alternativas descartadas.
- Decisiones pendientes.
- Aprobaciones humanas requeridas.

## Git

- `git status --short`.
- `git diff --stat`.
- Archivos preexistentes no modificados.
- Confirmación de que no se ha realizado commit o push.

## Cierre

- Criterios de salida cumplidos.
- Criterios incumplidos.
- Deuda técnica.
- Siguiente paso exacto.
- Confirmación de que no se iniciará la siguiente fase sin autorización.

---

# 12. Protocolo ante bloqueos

Cuando un agente no pueda completar una tarea:

1. No inventará el resultado.
2. Identificará exactamente el bloqueo.
3. Indicará qué intentó.
4. Conservará los resultados parciales útiles.
5. Propondrá una acción concreta.
6. Indicará quién debe resolverla.
7. Marcará la validación como `BLOQUEADA` o `NO EJECUTADA`.
8. El Orquestador decidirá si la fase continúa parcialmente o se detiene.

No se utilizará una solución alternativa de alto impacto sin aprobación humana.

---

# 13. Regla de inicio

La primera ejecución deberá comenzar exclusivamente por la Fase 0.

El Orquestador deberá:

1. Leer este plan completo.
2. Inspeccionar el repositorio.
3. Verificar los parámetros obligatorios.
4. Detenerse si faltan IDs, rango, prefijo o versión objetivo.
5. No implementar funcionalidad de las fases 1 a 9.
6. Entregar el informe de la Fase 0.
7. Esperar aprobación antes de iniciar la Fase 1.
