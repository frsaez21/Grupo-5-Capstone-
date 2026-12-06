# Base de datos de LBWUS

## Contenido

| Archivo | Qué muestra |
|---|---|
| [Modelo entidad-relación](Modelo_Entidad_Relacion_LBWUS.pdf) | Tres vistas de tutorías, identidad y videoteca. |
| [Informe del modelo](Modelo_de_Datos_Informe_LBWUS.docx) | Diccionario de PostgreSQL (§ 2.6), relaciones (§ 2.7) y almacenamiento de videos (§ 2.9). |
| [Verificación del modelo](Verificacion_PostgreSQL.sql) | Cuatro consultas sobre columnas, restricciones, índices y migraciones aplicadas. |

## Decisiones del modelo

PostgreSQL conserva los datos de negocio y sus relaciones. En la videoteca, Django usa el identificador de la ficha para localizar el MP4 en Cloudflare R2 con la clave `videos/{id}.mp4`. Las migraciones de Django versionan el esquema.

## Diccionario de datos resumido

| Tabla | Función | Relación en el modelo |
|---|---|---|
| `alumnos_sesionclase` | Sesión de tutoría. | Una sesión puede recibir inscripciones. |
| `alumnos_inscripcion` | Reserva de una sesión. | Referencia la sesión y puede asociarse al paquete utilizado. |
| `alumnos_paqueteclases` | Paquete de clases. | Vincula las reservas y las entregas de videos del paquete. |
| `alumnos_video` | Ficha del video. | Su identificador permite localizar el MP4 en R2. |
| `alumnos_videocompartido` | Entrega de video. | Referencia el paquete y mantiene una referencia lógica a la ficha del video. |
