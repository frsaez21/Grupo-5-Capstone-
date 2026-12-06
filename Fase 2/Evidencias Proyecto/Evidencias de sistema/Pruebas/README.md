# Pruebas — LBWUS

Evidencias de validación de la plataforma de tutorías. Los informes por sprint documentan el avance de la Fase 2. El registro de pytest del 5 de diciembre corresponde a una ejecución posterior.

## 1. Plan de pruebas

El [Plan de pruebas de LBWUS](../../Evidencias%20de%20documentaci%C3%B3n/Pruebas_LBWUS.docx) describe el alcance, los datos y entornos de prueba, los criterios de entrada y salida y la gestión de defectos. Los informes permiten seguir las comprobaciones de cada sprint.

| Informe | Qué se verificó |
|---|---|
| [Sprint 1](../../Evidencias%20de%20documentaci%C3%B3n/Pruebas_Sprint_1_LBWUS.docx) | Identidad e inicio de sesión. Acceso de visitantes y administradores a las vistas internas. |
| [Sprint 2](../../Evidencias%20de%20documentaci%C3%B3n/Pruebas_Sprint_2_LBWUS.docx) | Validación funcional y seguridad por rol. Incluye la matriz inicial de casos CP-01 a CP-26. |
| [Sprint 3](../../Evidencias%20de%20documentaci%C3%B3n/Pruebas_Sprint_3_LBWUS.docx) | Disponibilidad y reservas. Descuento de cupos, rechazo de duplicados y liberación del cupo al cancelar. |
| [Sprint 4](../../Evidencias%20de%20documentaci%C3%B3n/Pruebas_Sprint_4_LBWUS.docx) | Regresión de reservas, reglas comerciales y pagos con PostgreSQL. |
| [Sprint 5](../../Evidencias%20de%20documentaci%C3%B3n/Pruebas_Sprint_5_LBWUS.docx) | Validación integral y seguridad de las reservas al cierre de la Fase 2. |

## 2. Código de las pruebas

La carpeta [codigo/](codigo/) contiene 18 archivos seleccionados de la suite de desarrollo. El recuento indica los métodos o funciones `test_*` definidos en cada archivo. Los casos parametrizados y subpruebas pueden generar más ejecuciones.

| Archivo | Tipo | Métodos o funciones | Qué verifica |
|---|---|---|---|
| [test_agenda_por_materia.py](codigo/test_agenda_por_materia.py) | Funcional | 7 | Cada franja horaria genera bloques para la materia que le corresponde. |
| [test_apoderados_reservas.py](codigo/test_apoderados_reservas.py) | Integración | 10 | Reservas y avisos a apoderados |
| [test_calificacion_profesores.py](codigo/test_calificacion_profesores.py) | Funcional | 5 | Calcula el promedio y el total a partir de reseñas visibles. |
| [test_concurrencia_inscripcion.py](codigo/test_concurrencia_inscripcion.py) | Concurrencia | 19 | Cupos, duplicados e inscripciones concurrentes |
| [test_configuracion_produccion.py](codigo/test_configuracion_produccion.py) | Configuración | 22 | Configuración requerida al desplegar |
| [test_control_acceso.py](codigo/test_control_acceso.py) | Control de acceso | 13 | Comprueba acceso a vistas internas según sesión, rol y estado de la cuenta. |
| [test_entregas_videos.py](codigo/test_entregas_videos.py) | Reglas de negocio | 21 | Comprueba los plazos de entrega por paquete, el límite de videos comprados y la prevención de entregas duplicadas. |
| [test_flujos_funcionales.py](codigo/test_flujos_funcionales.py) | Integración de pagos | 7 | Respuestas de Webpay y activación de paquetes |
| [test_integracion_flujos.py](codigo/test_integracion_flujos.py) | Integración | 4 | Integración de autenticación y transmisión en vivo |
| [test_paquetes_videos.py](codigo/test_paquetes_videos.py) | Reglas de negocio | 14 | Cantidad y calendario de videos por paquete |
| [test_qa_acceso.py](codigo/test_qa_acceso.py) | Control de acceso | 10 | Acceso a páginas por rol |
| [test_qa_pagos.py](codigo/test_qa_pagos.py) | Integración de pagos | 11 | Simula respuestas de Webpay y verifica que el paquete se active únicamente con autorización y monto válidos. |
| [test_qa_reservas.py](codigo/test_qa_reservas.py) | Funcional | 11 | Comprueba cancelaciones y reprogramaciones por titular, y que un conflicto de reserva conserve el saldo de clases. |
| [test_reembolsos_transbank.py](codigo/test_reembolsos_transbank.py) | Integración de pagos | 11 | Reembolsos y respuestas simuladas de Transbank |
| [test_sala_virtual_acceso.py](codigo/test_sala_virtual_acceso.py) | Control de acceso | 20 | Verifica el ingreso según la inscripción del alumno y la habilitación del profesor. |
| [test_seguridad_blindaje.py](codigo/test_seguridad_blindaje.py) | Seguridad | 6 | Controles de acceso y límites de intentos |
| [test_seguridad_webpay_honorarios.py](codigo/test_seguridad_webpay_honorarios.py) | Configuración de pagos | 3 | Verifica el modo de prueba por defecto y las condiciones de habilitación de producción. |
| [test_soporte.py](codigo/test_soporte.py) | Funcional | 17 | Asigna el ticket a un agente habilitado según su carga de tickets abiertos. |

## 3. Pipeline de validación

[Configuración de GitHub Actions](pipeline/tests.yml). La copia documenta el flujo del repositorio de desarrollo. En cada push o pull request, el flujo prepara Python 3.14 y PostgreSQL 16, instala las dependencias de desarrollo, revisa la configuración y las migraciones y ejecuta `python manage.py test --noinput`. Ruff y Bandit son pasos informativos en esta configuración.

## 4. Resultados

Los [registros de ejecución y usabilidad](../Aplicaci%C3%B3n/pruebas/) documentan dos comprobaciones distintas. El total de pytest corresponde a la suite del repositorio de desarrollo.

| Registro | Resultado |
|---|---|
| [Backend · 5 de diciembre de 2026](../Aplicaci%C3%B3n/pruebas/pytest_backend_2026-12-05.txt) | Commit `e08a8e5`. Pytest registró 2.336 aprobadas, 12 fallidas, 3 advertencias y 1.443 subpruebas aprobadas. |
| [Mediciones de usabilidad](../Aplicaci%C3%B3n/pruebas/Mediciones_por_flujo.csv) | Compara 48 combinaciones de flujo y vista antes y después. Registra desplazamiento horizontal, campos sin etiqueta, objetivos pequeños, errores de consola y recursos fallidos. |
| [Comparación móvil del simulador](../Aplicaci%C3%B3n/pruebas/Comparacion_movil.md) | En ambas mediciones, el simulador mantuvo un ancho de 390 px sin desplazamiento horizontal. |

## 5. Cómo ejecutarlas

Desde el [repositorio de desarrollo en la revisión de referencia](https://github.com/Haekz/Capstone/tree/e08a8e52d3e0119c38029e0f81b124e86be042fa), configura PostgreSQL y las variables del entorno de pruebas según la [guía de ejecución](https://github.com/Haekz/Capstone/blob/e08a8e52d3e0119c38029e0f81b124e86be042fa/docs/PRUEBAS.md). El comando del registro del 5 de diciembre fue:

```bash
python -m pip install -r requirements-dev.txt
pytest -q -rf -p no:randomly
```

Para ejecutar solo las reservas, usa `pytest tests/test_qa_reservas.py`.
