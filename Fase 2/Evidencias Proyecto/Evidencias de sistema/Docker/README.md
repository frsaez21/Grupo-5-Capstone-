# Docker para LBWUS

La configuración permite levantar una demostración local de Django y PostgreSQL con Webpay en modo de prueba.

| Archivo | Función |
|---|---|
| [Dockerfile](Dockerfile) | Construye la imagen con Python 3.14, instala las dependencias y configura Gunicorn. |
| [docker-compose.yml](docker-compose.yml) | Inicia PostgreSQL 16 y el servicio web, aplica migraciones y publica la aplicación en el puerto local 8000. |
| [.env.example](.env.example) | Plantilla de las variables locales para PostgreSQL y Django. |
| [Dockerfile.dockerignore](Dockerfile.dockerignore) | Define las exclusiones del contexto de construcción. |

## Cómo levantar el sistema

Desde esta carpeta, con Git y Docker Compose disponibles, prepara la copia del código y el archivo de configuración local:

```bash
git clone https://github.com/Haekz/Capstone.git codigo
cp .env.example .env
```

Completa `POSTGRES_PASSWORD` y `SECRET_KEY` en `.env`. Con los servicios iniciados, abre `http://localhost:8000`.

```bash
docker compose up --build -d
docker compose ps
```

## Ejecutar las pruebas dentro del contenedor

Con el servicio web en ejecución, usa el runner de Django con la base local de demostración:

```bash
docker compose exec web python manage.py test --noinput
```

## Docker y el despliegue en producción

Este Compose corresponde a la demostración académica: activa `DEBUG`, enlaza el puerto a la interfaz local y utiliza Webpay en modo de prueba. La ejecución habitual y la instalación en entorno virtual se detallan en el [README del proyecto](../../../../README.md).
