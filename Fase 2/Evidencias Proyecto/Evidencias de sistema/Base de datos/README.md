# Evidencias de sistema — Base de datos

LBWUS utiliza PostgreSQL para registrar quién ofrece una tutoría, cuándo se imparte, quién la reserva y qué paquete se utiliza. Django gestiona el esquema mediante migraciones. El entorno local usa PostgreSQL 16 y se puede levantar siguiendo las [instrucciones de Docker del proyecto](../Docker/README.md).

## Contenido

| Archivo | Qué muestra |
|---|---|
| [Modelo_Entidad_Relacion_LBWUS.pdf](Modelo_Entidad_Relacion_LBWUS.pdf) | Vista general de los perfiles de usuario y sus relaciones con las clases, sesiones, paquetes, inscripciones y soporte. |
| [Modelo_de_Datos_Informe_LBWUS.docx](Modelo_de_Datos_Informe_LBWUS.docx) | Diccionario de tablas y columnas (§ 2.6), relaciones entre entidades (§ 2.7) y almacenamiento de videos (§ 2.9). |
| [Verificacion_PostgreSQL.sql](Verificacion_PostgreSQL.sql) | Cuatro consultas de lectura para comprobar las columnas, las restricciones, los índices y el historial de migraciones en una base de LBWUS. |

## Decisiones del modelo

- **Clases y reservas.** Una clase identifica al profesor y la asignatura. Cada sesión de esa clase tiene su propio horario y cupo. La inscripción permite saber qué alumno reservó esa sesión y, cuando corresponde, qué paquete utilizó.
- **Alumnos y apoderados.** Cada pareja de apoderado y alumno tiene un vínculo único. La compra que realiza un apoderado guarda referencias al vínculo y al paquete adquirido.
- **Videos de apoyo.** PostgreSQL conserva la ficha del video, su profesor y su asignatura. El MP4 se guarda en Cloudflare R2 con la clave `videos/{id}.mp4`. La tabla de entregas tiene una clave foránea al paquete y una referencia lógica a la ficha del video.
- **Cambios al esquema.** Las migraciones de Django permiten reproducir la estructura de la base. El archivo SQL de esta carpeta permite consultar qué migraciones se aplicaron y qué restricciones existen en la instancia examinada.

## Diccionario de datos (resumen)

| Tabla | Propósito | Claves foráneas |
|---|---|---|
| `alumnos_alumno` | Perfil académico del estudiante asociado a su cuenta. | `user_id` |
| `alumnos_profesor` | Perfil docente y especialidad del profesor. | `user_id`, `especialidad_id` |
| `apoderados_vinculo` | Relación entre un apoderado y un alumno. | `apoderado_id`, `alumno_id` |
| `alumnos_clase` | Asignatura y modalidad que ofrece un profesor. | `asignatura_id`, `profesor_id` |
| `alumnos_sesionclase` | Sesión de una clase con horario, cupo, precio y estado. | `clase_id` |
| `alumnos_paqueteclases` | Compra de un paquete con las condiciones acordadas para el alumno y el profesor. | `alumno_id`, `profesor_id` |
| `apoderados_compraapoderado` | Compra de un paquete por un apoderado para un alumno vinculado. | `paquete_id`, `apoderado_id`, `vinculo_id` |
| `alumnos_inscripcion` | Reserva que conecta al alumno con la clase, la sesión y el paquete utilizado, si corresponde. | `alumno_id`, `clase_id`, `sesion_id`, `paquete_id` |
| `alumnos_video` | Ficha del video de apoyo y su autoría. | `profesor_id`, `asignatura_id` |
| `alumnos_videocompartido` | Entrega de un video como parte de un paquete. | `paquete_id` |
| `resenas_resena` | Reseña asociada a una inscripción o a un paquete. | `inscripcion_id`, `paquete_id` |
| `soporte_mensaje` | Mensaje de un usuario o agente dentro de un ticket de soporte. | `ticket_id`, `autor_id` |

Para consultar el tipo de cada columna, si admite valores nulos y qué restricciones tiene, véase la sección 2.6 del [informe del modelo de datos de LBWUS](Modelo_de_Datos_Informe_LBWUS.docx).
