# Código de pruebas de LBWUS

Esta carpeta reúne 18 archivos seleccionados del backend de LBWUS. Documentan qué debe ocurrir cuando un alumno reserva una tutoría, un apoderado recibe un aviso, Webpay confirma un pago o un profesor entrega un video. El [índice de pruebas](../README.md) enlaza el plan, los informes por sprint, el pipeline y los resultados.

## Ejecutar

Trabaja desde la raíz del [repositorio de desarrollo](https://github.com/Haekz/Capstone/tree/e08a8e52d3e0119c38029e0f81b124e86be042fa), donde están `manage.py`, `conftest.py` y la carpeta completa `tests/`. Con el entorno virtual activo, configura `DATABASE_URL` para un PostgreSQL de desarrollo con permisos para crear y eliminar la base temporal de pruebas.

```bash
unset SITIO_CLAVE
python -m pip install -r requirements-dev.txt

# Reservas y cupos
python -m pytest tests/test_qa_reservas.py tests/test_concurrencia_inscripcion.py -q

# Confirmación de pagos
python -m pytest tests/test_qa_pagos.py -q

# Suite completa, con las opciones del registro del 5 de diciembre
python -m pytest -q -rf -p no:randomly
```

## Qué hay dentro

| Área | Archivos | Qué verifican |
|---|---|---|
| Agenda y reservas | [test_agenda_por_materia.py](test_agenda_por_materia.py)<br>[test_concurrencia_inscripcion.py](test_concurrencia_inscripcion.py)<br>[test_qa_reservas.py](test_qa_reservas.py)<br>[test_apoderados_reservas.py](test_apoderados_reservas.py) | Cada materia conserva sus horarios. Una reserva descuenta un cupo, se rechazan duplicados y los avisos llegan a los apoderados correspondientes. |
| Pagos y devoluciones | [test_flujos_funcionales.py](test_flujos_funcionales.py)<br>[test_qa_pagos.py](test_qa_pagos.py)<br>[test_reembolsos_transbank.py](test_reembolsos_transbank.py)<br>[test_seguridad_webpay_honorarios.py](test_seguridad_webpay_honorarios.py) | El paquete se activa con una autorización y un monto válidos. Se comprueban las devoluciones y las condiciones para habilitar cobros reales. |
| Videos y sala virtual | [test_paquetes_videos.py](test_paquetes_videos.py)<br>[test_entregas_videos.py](test_entregas_videos.py)<br>[test_sala_virtual_acceso.py](test_sala_virtual_acceso.py)<br>[test_integracion_flujos.py](test_integracion_flujos.py) | Los planes definen cantidades y fechas de entrega. Las pruebas comprueban entregas duplicadas, acceso a la sala y transmisión en vivo. |
| Acceso y configuración | [test_control_acceso.py](test_control_acceso.py)<br>[test_qa_acceso.py](test_qa_acceso.py)<br>[test_seguridad_blindaje.py](test_seguridad_blindaje.py)<br>[test_configuracion_produccion.py](test_configuracion_produccion.py) | Se comprueban los permisos por rol, el acceso anónimo, los límites de intentos y las variables necesarias para iniciar el servicio. |
| Reseñas y soporte | [test_calificacion_profesores.py](test_calificacion_profesores.py)<br>[test_soporte.py](test_soporte.py) | Las reseñas visibles determinan el promedio del profesor. Los tickets se asignan según la habilitación y la carga de los agentes. |

## Notas de ejecución

- Las pruebas de inscripciones simultáneas usan PostgreSQL para observar los bloqueos cuando se disputa un cupo. Se pueden seleccionar con `python -m pytest -m postgres`.
- Las pruebas de videos usan un sustituto local de Cloudflare R2. Las pruebas de pagos simulan las respuestas de Webpay, incluidas autorizaciones y rechazos.
- La suite crea y elimina una base temporal. La [guía del backend](https://github.com/Haekz/Capstone/blob/e08a8e52d3e0119c38029e0f81b124e86be042fa/docs/PRUEBAS.md) detalla las variables, los marcadores y los comandos.

## Qué detectó la ejecución registrada

El 5 de diciembre de 2026, la suite completa registró **2.336 pruebas aprobadas y 12 fallidas** en el commit `e08a8e5`. Estos son tres ejemplos que se pueden contrastar con la salida de pytest.

| Comprobación | Resultado observado |
|---|---|
| Acceso a la vista de video | Una subprueba de `test_qa_acceso.py` detectó una respuesta de error del servidor al consultar `ver_video_profesor` como profesor con un identificador inexistente. |
| Consultas del panel | La comprobación de rendimiento registró 27 consultas a la base de datos. El límite fijado por la prueba era 26. |
| Listado de asignaturas | La prueba esperaba «Álgebra» antes de «Física Cuántica». La consulta devolvió ambas asignaturas en el orden inverso. |

Los dos últimos casos pertenecen a la suite completa del backend. El [registro de ejecución](../../Aplicaci%C3%B3n/pruebas/pytest_backend_2026-12-05.txt) conserva los nombres de las pruebas y el detalle de cada fallo.
