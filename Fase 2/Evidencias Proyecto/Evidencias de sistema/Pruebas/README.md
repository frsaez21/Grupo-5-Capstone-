# Pruebas del sistema

[Pruebas de agenda por materia](codigo/test_agenda_por_materia.py) · [Pruebas de calificación de profesores](codigo/test_calificacion_profesores.py) · [Configuración de integración continua](pipeline/tests.yml).

Los archivos reproducen una selección del [repositorio de desarrollo](https://github.com/Haekz/Capstone/tree/e08a8e52d3e0119c38029e0f81b124e86be042fa). Para ejecutarlos con sus dependencias, usa las [instrucciones de pruebas del proyecto](https://github.com/Haekz/Capstone/tree/e08a8e52d3e0119c38029e0f81b124e86be042fa/docs/PRUEBAS.md). El plan y los cinco informes por sprint están en [Evidencias de documentación](../../Evidencias%20de%20documentaci%C3%B3n/).

## Casos por funcionalidad

| Área | Archivo | Qué verifica |
|---|---|---|
| Reservas | [test_qa_reservas.py](codigo/test_qa_reservas.py) | Comprueba cancelaciones y reprogramaciones por titular, y que un conflicto de reserva conserve el saldo de clases. |
| Permisos | [test_control_acceso.py](codigo/test_control_acceso.py) | Comprueba acceso a vistas internas según sesión, rol y estado de la cuenta. |
| Confirmación de pagos | [test_qa_pagos.py](codigo/test_qa_pagos.py) | Simula respuestas de Webpay y verifica que el paquete se active únicamente con autorización y monto válidos. |
| Configuración de Webpay | [test_seguridad_webpay_honorarios.py](codigo/test_seguridad_webpay_honorarios.py) | Verifica el modo de prueba por defecto y las condiciones de habilitación de producción. |
| Sala virtual | [test_sala_virtual_acceso.py](codigo/test_sala_virtual_acceso.py) | Verifica el ingreso según la inscripción del alumno y la habilitación del profesor. |
| Videoteca | [test_entregas_videos.py](codigo/test_entregas_videos.py) | Comprueba los plazos de entrega por paquete, el límite de videos comprados y la prevención de entregas duplicadas. |

Las pruebas de pagos usan respuestas simuladas. Los [resultados y capturas de QA](../Aplicaci%C3%B3n/pruebas/) complementan el código con evidencias de ejecución del proyecto.

## Casos adicionales de LBWUS

| Archivo | Cobertura |
|---|---|
| [test_apoderados_reservas.py](codigo/test_apoderados_reservas.py) | Reservas y avisos a apoderados |
| [test_concurrencia_inscripcion.py](codigo/test_concurrencia_inscripcion.py) | Cupos, duplicados e inscripciones concurrentes |
| [test_configuracion_produccion.py](codigo/test_configuracion_produccion.py) | Configuración requerida al desplegar |
| [test_flujos_funcionales.py](codigo/test_flujos_funcionales.py) | Respuestas de Webpay y activación de paquetes |
| [test_integracion_flujos.py](codigo/test_integracion_flujos.py) | Integración de autenticación y transmisión en vivo |
| [test_paquetes_videos.py](codigo/test_paquetes_videos.py) | Cantidad y calendario de videos por paquete |
| [test_qa_acceso.py](codigo/test_qa_acceso.py) | Acceso a páginas por rol |
| [test_reembolsos_transbank.py](codigo/test_reembolsos_transbank.py) | Reembolsos y respuestas simuladas de Transbank |
| [test_seguridad_blindaje.py](codigo/test_seguridad_blindaje.py) | Controles de acceso y límites de intentos |
| [test_soporte.py](codigo/test_soporte.py) | Asignación de tickets a agentes |
