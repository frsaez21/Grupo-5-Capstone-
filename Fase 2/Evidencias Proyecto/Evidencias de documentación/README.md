# LBWUS — Evidencias de documentación de la Fase 2

**Learn Better With Us** es una plataforma web de tutorías del Grupo 5 de Ingeniería en Informática, Duoc UC, sede Plaza Norte. Esta carpeta reúne la visión del producto, el diseño técnico, el análisis financiero y el trabajo documentado durante cinco sprints.

## Descripción del sistema

Un estudiante o su apoderado puede buscar un profesor por materia, consultar su perfil y disponibilidad, elegir un paquete y reservar una clase. El profesor administra su agenda, imparte la tutoría y entrega videos de apoyo. La mensajería, las reseñas y los tickets de soporte permiten acompañar al estudiante después de la reserva.

## Integrantes y roles

| Integrante | Rol | Responsabilidad |
|---|---|---|
| Francheska Cisterna Porras | Scrum Master | Facilita los eventos de Scrum, da seguimiento a los impedimentos y coordina el registro de evidencias. |
| Benjamín Nicovani Moya | Product Owner | Prioriza el Product Backlog y aclara los requisitos y criterios de aceptación. |
| Franco Sáez Martínez | Developer | Implementa funcionalidades, integra servicios y comprueba el comportamiento de la aplicación. |

## Metodología de trabajo

El equipo gestionó el Product Backlog en Jira. En el Sprint Planning acordó el objetivo y seleccionó el trabajo del Sprint Backlog. Durante el sprint, las Daily Scrum permitieron coordinar avances e impedimentos. Al cierre, la Sprint Review recogió lo entregado y la retrospectiva registró mejoras para el equipo. La tabla de evidencias por sprint enlaza cada acta con el informe de pruebas del mismo período.

## Tecnologías

| Capa | Tecnologías y uso en LBWUS |
|---|---|
| Interfaz web | Plantillas de Django, HTML, CSS y JavaScript para los portales de estudiantes, apoderados, profesores y personal de la plataforma. |
| Aplicación | Python y Django para gestionar identidades, reservas, paquetes y reglas de acceso. |
| Datos y archivos | PostgreSQL conserva los registros de negocio. Cloudflare R2 almacena los archivos de video. |
| Integraciones | Webpay en ambiente de prueba para los pagos y Jitsi para las clases por videollamada. |
| Desarrollo y validación | Git y GitHub para el historial de cambios, Jira para el seguimiento, GitHub Actions y pruebas de Django y pytest para la validación. |

## Arquitectura de la solución

La reserva ilustra cómo se conectan las capas. El alumno selecciona una sesión desde el navegador. Django comprueba sus permisos, el cupo y las condiciones del paquete antes de registrar la inscripción en PostgreSQL. El diagrama BPMN describe el recorrido de la reserva y el modelo entidad-relación muestra cómo se vinculan el alumno, la sesión y el paquete. [Proceso de reserva](BPMN_LBWUS_Reserva_clase.pdf) · [Modelo entidad-relación](../Evidencias%20de%20sistema/Base%20de%20datos/Modelo_Entidad_Relacion_LBWUS.pdf)

## Estructura de las evidencias

| Ubicación | Qué consultar |
|---|---|
| Esta carpeta | Documentos de producto, Scrum, diseño, finanzas y calidad. |
| [Evidencias grupales de Fase 2](../../Evidencias%20Grupales/) | Informe y presentación de la fase. |
| [Aplicación](../Evidencias%20de%20sistema/Aplicaci%C3%B3n/) | Capturas y registros de ejecución. |
| [Base de datos](../Evidencias%20de%20sistema/Base%20de%20datos/) | Diagrama, diccionario y consultas de verificación de PostgreSQL. |
| [Docker](../Evidencias%20de%20sistema/Docker/) | Configuración de la demostración local. |
| [Pruebas](../Evidencias%20de%20sistema/Pruebas/) | Selección del código de pruebas, pipeline y resultados. |

## Despliegue local con Docker

Desde la carpeta Docker de este repositorio, la guía indica cómo clonar el código en `codigo/`, crear el archivo `.env` y configurar `POSTGRES_PASSWORD` y `SECRET_KEY`. Con esos pasos completos, inicia la demostración y comprueba los servicios:

```bash
docker compose up --build -d
docker compose ps
```

La aplicación queda disponible en `http://localhost:8000` con Webpay en modo de prueba. [Guía de Docker](../Evidencias%20de%20sistema/Docker/README.md)

## Ramas, commits y trazabilidad

El Grupo 5 mantiene la documentación en este repositorio y el código en Haekz/Capstone. Para revisar un cambio técnico, se puede consultar su pull request y su commit en el repositorio de desarrollo. Para identificar qué versión se probó y con qué resultado, el registro de pytest conserva la revisión, el comando y la salida de la ejecución. [Pull requests de desarrollo](https://github.com/Haekz/Capstone/pulls?q=is%3Apr+is%3Amerged) · [Registro de pruebas del 5 de diciembre](../Evidencias%20de%20sistema/Aplicaci%C3%B3n/pruebas/pytest_backend_2026-12-05.txt)

## Documentación del proyecto

| Tema | Qué permite revisar | Documentos |
|---|---|---|
| Producto | Qué problema resuelve LBWUS y para quién. | [Visión del producto](Product_Vision_LBWUS.docx) |
| Negocio | Mercado de tutorías y proyección de ingresos y egresos. | [Análisis de mercado](Analisis_de_Mercado_LBWUS.docx) · [Flujo de caja](Flujo_de_Caja_LBWUS.xlsx) |
| Gestión | Cómo se organiza el equipo y quién responde por cada actividad. | [Metodología](Metodologia_LBWUS.docx) · [Matriz RACI](Matriz_RACI_LBWUS.xlsx) |
| Planificación Scrum | Prioridades del producto, trabajo seleccionado para cada sprint y criterios para darlo por terminado. | [Product Backlog](Product_Backlog_LBWUS.xlsx) · [Sprint Backlog](Sprint_Backlog_LBWUS.xlsx) · [Definition of Done](Definition_of_Done_LBWUS.docx) |
| Arquitectura y operación | Diseño del sistema e instrucciones de operación. | [Documentación técnica](Documentacion_Tecnica_LBWUS.docx) · [Manual técnico](Manual_Tecnico_LBWUS.docx) |
| Modelado | Proceso de reserva y cinco vistas UML del sistema. | [Reserva de clase (BPMN)](BPMN_LBWUS_Reserva_clase.pdf) · [Clases](diagrama%20de%20clases.pdf) · [Componentes](diagrama%20de%20componentes%20lbwus.pdf) · [Comunicación](diagrama%20de%20comunicacion.pdf) · [Despliegue](diagrama%20de%20despliegue.pdf) · [Secuencia](diagrama%20de%20secuencia%20lbwus.pdf) |
| Calidad y pruebas | Atributos de calidad, criterios de evaluación y casos de prueba. | [Requisitos no funcionales](Requisitos_no_funcionales_LBWUS.xlsx) · [Plan de calidad](Plan_de_Calidad_LBWUS.docx) · [Plan de pruebas](Pruebas_LBWUS.docx) |
| Cierre | Aprendizajes y acuerdos del equipo al finalizar el proyecto. | [Retrospectiva del proyecto](Retrospectiva_Proyecto_LBWUS.docx) |

### Evidencias por sprint

| Sprint | Planificación | Seguimiento diario | Revisión de lo entregado | Retrospectiva | Pruebas |
|---|---|---|---|---|---|
| 1 | [Planning](Sprint_Planning_Sprint_1_LBWUS.docx) | [Daily Scrum](Daily_Scrum_Sprint_1_LBWUS.docx) | [Review](Sprint_Review_Sprint_1_LBWUS.docx) | [Retrospectiva](Retrospectiva_Sprint_1_LBWUS.docx) | [Informe de pruebas](Pruebas_Sprint_1_LBWUS.docx) |
| 2 | [Planning](Sprint_Planning_Sprint_2_LBWUS.docx) | [Daily Scrum](Daily_Scrum_Sprint_2_LBWUS.docx) | [Review](Sprint_Review_Sprint_2_LBWUS.docx) | [Retrospectiva](Retrospectiva_Sprint_2_LBWUS.docx) | [Informe de pruebas](Pruebas_Sprint_2_LBWUS.docx) |
| 3 | [Planning](Sprint_Planning_Sprint_3_LBWUS.docx) | [Daily Scrum](Daily_Scrum_Sprint_3_LBWUS.docx) | [Review](Sprint_Review_Sprint_3_LBWUS.docx) | [Retrospectiva](Retrospectiva_Sprint_3_LBWUS.docx) | [Informe de pruebas](Pruebas_Sprint_3_LBWUS.docx) |
| 4 | [Planning](Sprint_Planning_Sprint_4_LBWUS.docx) | [Daily Scrum](Daily_Scrum_Sprint_4_LBWUS.docx) | [Review](Sprint_Review_Sprint_4_LBWUS.docx) | [Retrospectiva](Retrospectiva_Sprint_4_LBWUS.docx) | [Informe de pruebas](Pruebas_Sprint_4_LBWUS.docx) |
| 5 | [Planning](Sprint_Planning_Sprint_5_LBWUS.docx) | [Daily Scrum](Daily_Scrum_Sprint_5_LBWUS.docx) | [Review](Sprint_Review_Sprint_5_LBWUS.docx) | [Retrospectiva](Retrospectiva_Sprint_5_LBWUS.docx) | [Informe de pruebas](Pruebas_Sprint_5_LBWUS.docx) |
