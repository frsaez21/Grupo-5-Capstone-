# Evidencias de la aplicación · Fase 2 de LBWUS

Estas evidencias respaldan el [Informe de Avance del 12 de octubre de 2026](../../../Evidencias%20Grupales/Informe_Avance_Fase2_LBWUS.docx) y el [Informe Final de Fase 2](../../../Evidencias%20Grupales/2.6_GuiaEstudiante_Fase%202_Informe%20Final%20Proyecto%20APT.docx). El [informe de evidencias](Evidencias_del_Sistema_Aplicacion_Base_de_Datos_LBWUS.docx) contextualiza las capturas por rol. El código de las pruebas está en [Pruebas](../Pruebas/) y la configuración para la demostración local en [Docker](../Docker/).

## Capturas (`capturas/`)

Selección de archivos del [archivo completo de capturas](capturas/). La última columna identifica el caso de QA, sprint o ejecución que figura en la evidencia.

| Archivo | Qué muestra | Caso, sprint o ejecución |
|---|---|---|
| [QA-03.01_2_dashboard.jpg](capturas/03%20-%20Evidencias%20QA/03%20-%20Alumno%20adulto/QA-03.01_2_dashboard.jpg) | Panel del alumno adulto. | QA-03.01 |
| [QA-04.01_1_planes.jpg](capturas/03%20-%20Evidencias%20QA/04%20-%20Pagos%20Webpay/QA-04.01_1_planes.jpg) | Planes disponibles antes de iniciar la compra. | QA-04.01 |
| [QA-04.01_2_intento_webpay.jpg](capturas/03%20-%20Evidencias%20QA/04%20-%20Pagos%20Webpay/QA-04.01_2_intento_webpay.jpg) | Intento de pago con Webpay en ambiente de prueba. | QA-04.01 |
| [QA-07.01_5_portal.jpg](capturas/03%20-%20Evidencias%20QA/07%20-%20Apoderados%20y%20menores/QA-07.01_5_portal.jpg) | Portal del apoderado tras el registro. | QA-07.01 |
| [QA-08.01_1_mis_tickets.jpg](capturas/03%20-%20Evidencias%20QA/08%20-%20Soporte%20agente/QA-08.01_1_mis_tickets.jpg) | Lista de tickets asignados al agente de soporte. | QA-08.01 |
| [QA-10.01_3_finanzas.jpg](capturas/03%20-%20Evidencias%20QA/10%20-%20Administraci%C3%B3n/QA-10.01_3_finanzas.jpg) | Vista de finanzas del administrador. | QA-10.01 |
| [06_movil_antes.png](capturas/03%20-%20Evidencias%20QA/Usabilidad%20m%C3%B3vil/06_movil_antes.png) | Simulador móvil antes de la segunda medición. | Usabilidad 06 |
| [06_movil_despues.png](capturas/03%20-%20Evidencias%20QA/Usabilidad%20m%C3%B3vil/06_movil_despues.png) | Mismo simulador en la medición posterior. | Usabilidad 06 |
| [Evidencia_01_Jira_Sprint_1.png](capturas/01%20-%20Evidencias%20Jira/01%20-%20Sprint%201/Evidencia_01_Jira_Sprint_1.png) | Registro del Sprint 1 en Jira. | Sprint 1 |
| [Evidencia_01_Jira_Sprint_2.png](capturas/01%20-%20Evidencias%20Jira/02%20-%20Sprint%202/Evidencia_01_Jira_Sprint_2.png) | Registro del Sprint 2 en Jira. | Sprint 2 |
| [Evidencia_01_Jira_Sprint_3.png](capturas/01%20-%20Evidencias%20Jira/03%20-%20Sprint%203/Evidencia_01_Jira_Sprint_3.png) | Registro del Sprint 3 en Jira. | Sprint 3 |
| [Evidencia_01_Jira_Sprint_4.png](capturas/01%20-%20Evidencias%20Jira/04%20-%20Sprint%204/Evidencia_01_Jira_Sprint_4.png) | Registro del Sprint 4 en Jira. | Sprint 4 |
| [Evidencia_01_Jira_Sprint_5_TableroActivo.png](capturas/01%20-%20Evidencias%20Jira/05%20-%20Sprint%205/Evidencia_01_Jira_Sprint_5_TableroActivo.png) | Tablero activo del quinto sprint. | Sprint 5 |
| [Evidencia_03_GitHub_Historial_Commits_2026-11-16.png](capturas/02%20-%20Evidencias%20GitHub/01%20-%20Evidencias%20actuales%20-%202026-11-16/Evidencia_03_GitHub_Historial_Commits_2026-11-16.png) | Historial de cambios en el repositorio. | Corte del 16 de noviembre |
| [Evidencia_06_GitHub_Actions_36_pasos_completados_2026-11-16.png](capturas/02%20-%20Evidencias%20GitHub/01%20-%20Evidencias%20actuales%20-%202026-11-16/Evidencia_06_GitHub_Actions_36_pasos_completados_2026-11-16.png) | Pasos completados por el pipeline. | GitHub Actions #36 |
| [Evidencia_06_GitHub_Actions_36_resultado_exitoso_2026-11-16.png](capturas/02%20-%20Evidencias%20GitHub/01%20-%20Evidencias%20actuales%20-%202026-11-16/Evidencia_06_GitHub_Actions_36_resultado_exitoso_2026-11-16.png) | Resultado exitoso de esa ejecución. | GitHub Actions #36 |

## Pruebas (`pruebas/`)

| Archivo | Qué muestra |
|---|---|
| [pytest_backend_2026-12-05.txt](pruebas/pytest_backend_2026-12-05.txt) | Ejecución posterior al cierre documental, sobre PostgreSQL 16 y el commit `e08a8e5`: 2.336 pruebas aprobadas, 12 fallidas y 3 advertencias en 132,78 s. Pytest también registra 1.443 subpruebas aprobadas. |
| [Mediciones_por_flujo.csv](pruebas/Mediciones_por_flujo.csv) | Resultados antes y después para 24 flujos en escritorio y móvil. Las combinaciones con campos sin etiqueta pasaron de 8 a 0. |
| [Comparacion_movil.md](pruebas/Comparacion_movil.md) | Caso 06 del simulador: ancho de vista y de documento de 390 px, sin desplazamiento horizontal en ambas mediciones. |

**Ejecutar la suite.** Desde el [repositorio de desarrollo en el commit del registro](https://github.com/Haekz/Capstone/tree/e08a8e52d3e0119c38029e0f81b124e86be042fa), configura el entorno de pruebas y PostgreSQL según la [guía del proyecto](https://github.com/Haekz/Capstone/blob/e08a8e52d3e0119c38029e0f81b124e86be042fa/docs/PRUEBAS.md). El registro del 5 de diciembre se obtuvo con este comando:

```bash
pytest -q -rf -p no:randomly
```

## Jira

El [Sprint Backlog de LBWUS](../../Evidencias%20de%20documentaci%C3%B3n/Sprint_Backlog_LBWUS.xlsx) identifica las tareas de cada sprint y enlaza sus incidencias. Por ejemplo, la [Review del Sprint 5](../../Evidencias%20de%20documentaci%C3%B3n/Sprint_Review_Sprint_5_LBWUS.docx) relaciona la protección de la reserva con [SCRUM-97](https://duocuc-team-xn0m9xal.atlassian.net/browse/SCRUM-97), la validación del pago con [SCRUM-35](https://duocuc-team-xn0m9xal.atlassian.net/browse/SCRUM-35) y los avisos al usuario con [SCRUM-38](https://duocuc-team-xn0m9xal.atlassian.net/browse/SCRUM-38). Las [capturas de Jira](capturas/01%20-%20Evidencias%20Jira/) permiten consultar los cinco sprints desde GitHub.
