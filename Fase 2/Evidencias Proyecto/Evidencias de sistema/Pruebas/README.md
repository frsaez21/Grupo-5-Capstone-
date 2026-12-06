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
