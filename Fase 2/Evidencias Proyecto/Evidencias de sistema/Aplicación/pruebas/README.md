# Pruebas de aplicación · LBWUS

## Ejecución del backend · 5 de diciembre de 2026

[Registro de pytest](pytest_backend_2026-12-05.txt) para el commit `e08a8e5`: 2.336 pruebas aprobadas, 12 fallidas y 3 advertencias en 132,78 segundos. Pytest informa además 1.443 subpruebas aprobadas. La copia pública omite la contraseña de prueba y el HTML volcado en un error.


## Resultados de usabilidad

El recorrido registró 24 flujos en escritorio y móvil. Cada medición contiene 48 combinaciones de flujo y vista. La tabla cuenta combinaciones en las que apareció al menos una observación.

| Observación | Antes | Después |
|---|---:|---:|
| Desplazamiento horizontal | 0 | 0 |
| Campos sin etiqueta | 8 | 0 |
| Objetivos pequeños | 4 | 4 |
| Errores de consola | 0 | 1 |
| Recursos fallidos | 0 | 0 |

En la segunda medición desaparecieron los avisos de campos sin etiqueta. Persistieron objetivos pequeños y se registraron errores de consola en una combinación. Son resultados del recorrido histórico; una captura por sí sola no acredita que un caso haya aprobado.

[Comparación de los 48 casos](Mediciones_por_flujo.csv) · [Detalle del simulador móvil](Comparacion_movil.md) · [Registros originales antes y después](https://github.com/Haekz/Capstone/tree/e08a8e52d3e0119c38029e0f81b124e86be042fa/usabilidad)

## Evidencias funcionales por tema

- [00 - Preparación y cuentas de prueba](../capturas/03%20-%20Evidencias%20QA/00%20-%20Preparaci%C3%B3n%20y%20cuentas%20de%20prueba/)
- [01 - Visitante sin cuenta](../capturas/03%20-%20Evidencias%20QA/01%20-%20Visitante%20sin%20cuenta/)
- [02 - Registro e inicio de sesión](../capturas/03%20-%20Evidencias%20QA/02%20-%20Registro%20e%20inicio%20de%20sesi%C3%B3n/)
- [03 - Alumno adulto](../capturas/03%20-%20Evidencias%20QA/03%20-%20Alumno%20adulto/)
- [04 - Pagos Webpay](../capturas/03%20-%20Evidencias%20QA/04%20-%20Pagos%20Webpay/)
- [05 - Mensajes, reseñas y soporte](../capturas/03%20-%20Evidencias%20QA/05%20-%20Mensajes%2C%20rese%C3%B1as%20y%20soporte/)
- [06 - Profesor](../capturas/03%20-%20Evidencias%20QA/06%20-%20Profesor/)
- [07 - Apoderados y menores](../capturas/03%20-%20Evidencias%20QA/07%20-%20Apoderados%20y%20menores/)
- [08 - Soporte agente](../capturas/03%20-%20Evidencias%20QA/08%20-%20Soporte%20agente/)
- [09 - Soporte líder](../capturas/03%20-%20Evidencias%20QA/09%20-%20Soporte%20l%C3%ADder/)
- [10 - Administración](../capturas/03%20-%20Evidencias%20QA/10%20-%20Administraci%C3%B3n/)
- [11 - Privacidad y eliminación de cuentas](../capturas/03%20-%20Evidencias%20QA/11%20-%20Privacidad%20y%20eliminaci%C3%B3n%20de%20cuentas/)
- [12 - Seguridad por roles](../capturas/03%20-%20Evidencias%20QA/12%20-%20Seguridad%20por%20roles/)
- [13 - Celular y accesibilidad](../capturas/03%20-%20Evidencias%20QA/13%20-%20Celular%20y%20accesibilidad/)
- [14 - Correos](../capturas/03%20-%20Evidencias%20QA/14%20-%20Correos/)
- [15 - Tareas automáticas](../capturas/03%20-%20Evidencias%20QA/15%20-%20Tareas%20autom%C3%A1ticas/)

## Ejecución y documentación

[Capturas de GitHub Actions y su resultado](../capturas/02%20-%20Evidencias%20GitHub/01%20-%20Evidencias%20actuales%20-%202026-11-16/) · [Código de pruebas y pipeline](../../Pruebas/) · [Plan general de pruebas](../../../Evidencias%20de%20documentaci%C3%B3n/Pruebas_LBWUS.docx)
