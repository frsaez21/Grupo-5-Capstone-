# Arquitectura de LBWUS

**Grupo 5 · Capstone de Ingeniería en Informática · Duoc UC**

LBWUS es una aplicación web de tutorías construida con Django. El siguiente diagrama muestra cómo llega una solicitud al servicio web, dónde se guardan los datos de una clase y cómo un estudiante autorizado reproduce un video de apoyo.

## Diagrama de arquitectura

```mermaid
flowchart TD
    GH["GitHub · Haekz/Capstone"] -.->|Código para el despliegue| WEB["Servicio web"]
    U["Estudiante, apoderado, profesor o personal"] --> UI["Navegador · interfaz con plantillas Django"]
    WEB --> APP["Django · vistas y servicios"]
    UI -->|Solicitud| APP
    APP --> ORM["Django ORM"]
    ORM --> PG["PostgreSQL · datos de negocio y fichas de videos"]
    APP --> WP["Transbank Webpay Plus · ambiente de prueba"]
    APP --> VIDEO["Videoteca de Django"]
    VIDEO -->|Carga del MP4| R2["Cloudflare R2 · archivos privados"]
    PG -.->|Relación lógica por identificador del video| R2
    UI -->|Reproducción con enlace firmado| R2
```

## Lectura del diagrama

| Recorrido | Responsabilidad de cada componente |
|---|---|
| **Solicitud y permisos** | El navegador envía la solicitud. Django identifica al usuario, comprueba su rol y verifica que pueda acceder al recurso solicitado. |
| **Compra y reserva** | Webpay procesa el pago de prueba. Django valida la confirmación y el monto antes de activar el paquete. Al reservar, usa el ORM para registrar la inscripción y actualizar el cupo en PostgreSQL dentro de una transacción. |
| **Carga y reproducción de videos** | La videoteca guarda el MP4 en R2. PostgreSQL conserva la ficha y la entrega al estudiante. La línea punteada representa la correspondencia entre la ficha y el archivo mediante su identificador. Django comprueba el permiso y genera el enlace temporal que usa el navegador para reproducir el MP4 directamente desde R2. |
| **Despliegue** | El repositorio de GitHub conserva la versión del código que ejecuta el servicio web. Las solicitudes de los usuarios llegan al servicio desplegado. |

La sección **2.2 «Arquitectura general»** del informe técnico describe el patrón Modelo–Vista–Template y las responsabilidades de los módulos. El modelo entidad-relación detalla los vínculos entre usuarios, clases, sesiones, paquetes e inscripciones. [Documentación técnica](Documentacion_Tecnica_LBWUS.docx) · [Modelo entidad-relación](../Evidencias%20de%20sistema/Base%20de%20datos/Modelo_Entidad_Relacion_LBWUS.pdf)
