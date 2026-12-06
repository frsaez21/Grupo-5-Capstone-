# Pruebas del sistema LBWUS

## 1. Plan de pruebas

[Plan general de pruebas](../../Evidencias%20de%20documentaci%C3%B3n/Pruebas_LBWUS.docx) · Informes por sprint: [1](../../Evidencias%20de%20documentaci%C3%B3n/Pruebas_Sprint_1_LBWUS.docx) · [2](../../Evidencias%20de%20documentaci%C3%B3n/Pruebas_Sprint_2_LBWUS.docx) · [3](../../Evidencias%20de%20documentaci%C3%B3n/Pruebas_Sprint_3_LBWUS.docx) · [4](../../Evidencias%20de%20documentaci%C3%B3n/Pruebas_Sprint_4_LBWUS.docx) · [5](../../Evidencias%20de%20documentaci%C3%B3n/Pruebas_Sprint_5_LBWUS.docx)

## 2. Código de las pruebas

La carpeta reúne 18 archivos seleccionados de la suite de desarrollo. El recuento indica los métodos o funciones `test_*` definidos en cada archivo. Los casos parametrizados y subpruebas pueden generar más ejecuciones.

| Archivo | Métodos o funciones | Qué verifica |
|---|---|---|
| [test_agenda_por_materia.py](codigo/test_agenda_por_materia.py) | 7 | Agenda por asignatura. |
| [test_apoderados_reservas.py](codigo/test_apoderados_reservas.py) | 10 | Reservas y avisos a apoderados |
| [test_calificacion_profesores.py](codigo/test_calificacion_profesores.py) | 5 | Calificación del profesor en el portal del alumno. |
| [test_concurrencia_inscripcion.py](codigo/test_concurrencia_inscripcion.py) | 19 | Cupos, duplicados e inscripciones concurrentes |
| [test_configuracion_produccion.py](codigo/test_configuracion_produccion.py) | 22 | Configuración requerida al desplegar |
| [test_control_acceso.py](codigo/test_control_acceso.py) | 13 | Comprueba acceso a vistas internas según sesión, rol y estado de la cuenta. |
| [test_entregas_videos.py](codigo/test_entregas_videos.py) | 21 | Comprueba los plazos de entrega por paquete, el límite de videos comprados y la prevención de entregas duplicadas. |
| [test_flujos_funcionales.py](codigo/test_flujos_funcionales.py) | 7 | Respuestas de Webpay y activación de paquetes |
| [test_integracion_flujos.py](codigo/test_integracion_flujos.py) | 4 | Integración de autenticación y transmisión en vivo |
| [test_paquetes_videos.py](codigo/test_paquetes_videos.py) | 14 | Cantidad y calendario de videos por paquete |
| [test_qa_acceso.py](codigo/test_qa_acceso.py) | 10 | Acceso a páginas por rol |
| [test_qa_pagos.py](codigo/test_qa_pagos.py) | 11 | Simula respuestas de Webpay y verifica que el paquete se active únicamente con autorización y monto válidos. |
| [test_qa_reservas.py](codigo/test_qa_reservas.py) | 11 | Comprueba cancelaciones y reprogramaciones por titular, y que un conflicto de reserva conserve el saldo de clases. |
| [test_reembolsos_transbank.py](codigo/test_reembolsos_transbank.py) | 11 | Reembolsos y respuestas simuladas de Transbank |
| [test_sala_virtual_acceso.py](codigo/test_sala_virtual_acceso.py) | 20 | Verifica el ingreso según la inscripción del alumno y la habilitación del profesor. |
| [test_seguridad_blindaje.py](codigo/test_seguridad_blindaje.py) | 6 | Controles de acceso y límites de intentos |
| [test_seguridad_webpay_honorarios.py](codigo/test_seguridad_webpay_honorarios.py) | 3 | Verifica el modo de prueba por defecto y las condiciones de habilitación de producción. |
| [test_soporte.py](codigo/test_soporte.py) | 17 | Asignación de tickets a agentes |

## 3. Pipeline de validación

[Configuración de GitHub Actions](pipeline/tests.yml). En cada push o pull request, el flujo prepara Python 3.14 y PostgreSQL 16, instala las dependencias de desarrollo, revisa la configuración y las migraciones y ejecuta el runner de Django. Ruff y Bandit son pasos informativos en esta configuración.

## 4. Resultados

| Registro | Resultado |
|---|---|
| [Backend · 5 de diciembre de 2026](../Aplicaci%C3%B3n/pruebas/pytest_backend_2026-12-05.txt) | Commit `e08a8e5`. Pytest registró 2.336 aprobadas, 12 fallidas, 3 advertencias y 1.443 subpruebas aprobadas. |
| [Mediciones de usabilidad](../Aplicaci%C3%B3n/pruebas/Mediciones_por_flujo.csv) | Comparación de 48 combinaciones de flujo y vista en cada medición. |

## 5. Cómo ejecutarlas

Desde el [repositorio de desarrollo en la revisión de referencia](https://github.com/Haekz/Capstone/tree/e08a8e52d3e0119c38029e0f81b124e86be042fa), configura PostgreSQL y las variables del entorno de pruebas según la [guía de ejecución](https://github.com/Haekz/Capstone/blob/e08a8e52d3e0119c38029e0f81b124e86be042fa/docs/PRUEBAS.md). El comando del registro del 5 de diciembre fue:

```bash
python -m pip install -r requirements-dev.txt
pytest -q -rf -p no:randomly
```

Para ejecutar solo las reservas, usa `pytest tests/test_qa_reservas.py`.
