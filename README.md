# Coderhouse: carrera Backend

Entregas y proyectos de los cursos de Coderhouse que hice en 2022.

## Contenido

| Carpeta | Tema | Qué hay |
|---|---|---|
| [`02-sql`](02-sql/) | SQL | Pre-entrega y proyecto final: base de datos de un taller de detailing |
| [`03-backend/01-clases`](03-backend/01-clases/) | Clases en JavaScript | Clase `Usuario` con sus métodos |
| [`03-backend/02-manejo-de-archivos`](03-backend/02-manejo-de-archivos/) | Manejo de archivos | `Container` sobre `fs` |
| [`03-backend/03-servidor-express`](03-backend/03-servidor-express/) | Servidor con Express | Endpoints de productos |
| [`03-backend/04-api-rest`](03-backend/04-api-rest/) | API REST y Router | CRUD de productos en memoria y formulario HTML |
| [`03-backend/05-motores-de-plantillas`](03-backend/05-motores-de-plantillas/) | Motores de plantillas | Carga y listado de productos con Handlebars, EJS y Pug |

## SQL: taller de detailing

Modelo de clientes, autos, tickets y servicios, inspirado en un taller real. **Todos los datos son ficticios.**

- [`TallerDB_TomasRiera.sql`](02-sql/proyecto-final/TallerDB_TomasRiera.sql): script completo (MySQL).
- El resto de [`proyecto-final`](02-sql/proyecto-final/) separa esquema, vistas, funciones, stored procedures, triggers, usuarios y transacciones.

## Cómo correr los proyectos de Express

```bash
cd 03-backend/04-api-rest
npm install
node index.js   # http://localhost:8080
```
