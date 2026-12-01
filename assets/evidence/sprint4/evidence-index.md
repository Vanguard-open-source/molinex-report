# Inventario de evidencias del Sprint 4

Recopilado el 29-11-2026 (America/Lima). Este archivo es un índice de evidencias, no el backlog ni la planificación del Sprint 4. Conservar los IDs para relacionar tareas y criterios sin duplicar archivos. Rutas relativas a esta carpeta. El README desarrolla 5.2.4.4 a 5.2.4.8.

| Código | Flujo / archivo fuente | Revisión / versión | Entorno, fecha y resultado | Límite |
| --- | --- | --- | --- | --- |
| E-S4-01 | Backend; [source-revisions.json](source-revisions.json) | `4161c8a`, 2.0.0 | Git público, consulta 29-11; código y autoría preservados | Código no equivale a despliegue |
| E-S4-02 | Angular; [source-revisions.json](source-revisions.json) | `011e1ff`, 3.0.0 | Git público, consulta 29-11; integración real de APIs en el código | No acredita toda la aceptación en Azure |
| E-S4-03 | Landing; [source-revisions.json](source-revisions.json) | `1aa0bb2`, candidato develop | Git público, consulta 29-11; contacto, planes, equipo y medios integrados | main/publicación aún de octubre |
| E-S4-04 | Backend/Angular; [execution-results.json](execution-results.json), [backend-verify.txt](backend-verify.txt), [webapp-tests.txt](webapp-tests.txt), [webapp-build.txt](webapp-build.txt) | Backend 2.0.0; Angular 3.0.0 | Windows local 29-11; 224 y 205 pruebas aprobadas; build correcto | H2/MockMvc y HTTP de test; advertencia de bundle +3,19 kB |
| E-S4-05 | Landing; [landing-verify.txt](landing-verify.txt) | `1aa0bb2` | Node/Chrome/Playwright local 29-11; 46 pruebas aprobadas | Red interceptada, API/video simulados |
| E-S4-06 | Landing; [contact-360-es.png](contact-360-es.png), [homepage-links-1440-es.png](homepage-links-1440-es.png) | `1aa0bb2` | Capturas locales 29-11, 360/1440 px ES; revisadas visualmente | Imágenes con tráfico simulado, sin envío público |
| E-S4-07 | Contrato; [openapi-public.json](openapi-public.json), [public-http-checks.json](public-http-checks.json) | OpenAPI 3.1.0, info.version v0 | Azure 29-11 14:20; Swagger y contrato 200; 59 rutas, 73 operaciones | Versión exacta del artefacto público no identificada |
| E-S4-08 | Catálogo/CORS; [public-plans.json](public-plans.json), [public-http-checks.json](public-http-checks.json) | Contrato público observado | Azure 29-11 14:20; GET y OPTIONS 200 | Preflight no demuestra POST ni persistencia |
| E-S4-09 | Web pública; [public-http-checks.json](public-http-checks.json) | SHA servido no identificado | Azure Static Web Apps 29-11; GET 200 | Disponibilidad sin identidad binaria ni aceptación de todos los flujos |
| E-S4-10 | Landing pública; [public-http-checks.json](public-http-checks.json) | main `32dd6e3`; Last-Modified 05-10 | GitHub Pages 29-11; GET 200, sin módulos del candidato | No acredita publicación de develop |
| E-S4-11 | Colaboración; [source-revisions.json](source-revisions.json), [collaboration-summary.json](collaboration-summary.json) | develop de cada producto | 29-11; commits no-merge en ventana técnica desde 14-11: 46/110/38 | No son fechas confirmadas del sprint ni porcentajes de esfuerzo |
| E-S4-12 | Contacto real local; [local-contact-integration.json](local-contact-integration.json) | Backend `4161c8a`, landing `1aa0bb2` | Loopback/H2 29-11; 201/ID, 400 sin ID y una fila al reabrir DB | Node a Spring real; sin navegador extremo a extremo, MySQL o escritura productiva |

Las tareas documentales de Antony (reconciliación, cronología comercial, desarrollo/ejecución, servicios/despliegue y colaboración) están terminadas con los archivos anteriores y sus cinco commits. Luisa integró 5.2.4.1 a 5.2.4.3, el índice, el registro de versiones y las referencias en las revisiones `d6faac2` y `170b169`. La elaboración y revisión del contenido corresponde a los cinco integrantes, según las tablas de colaboración del README; Giovanni lidera los aspectos del Sprint 4. La conversión completa final conserva la condición de pendiente de registro. Los responsables de publicación, artefactos Azure, videos y criterios adicionales se indican en 5.2.4.8 del README. El hash SHA-256 de cada archivo de evidencia se conserva en `checksums.json`; el hash del cuerpo HTTP original se conserva por separado en public-http-checks.json porque el JSON archivado puede estar formateado.

## Registro del tablero

E-S4-13: [tarjetas y criterios de Trello](trello-sprint4.json), [vista inicial](trello-sprint4-general.jpg) y [continuación](trello-sprint4-revision.jpg). Creación autorizada el 29-11-2026: 16 tareas, 7 Done y 9 To-Review, 29 horas. Los nombres constan en título y descripción; no se crearon cuentas ni se invitó a personas. El tablero requiere acceso de Trello. Es un registro documental posterior, no la prueba de una reunión de planificación histórica.
