# Motores de plantillas

Carga y listado de productos con Express, con la misma aplicación renderizada con **Handlebars**, **EJS** y **Pug**.

- `GET /`: formulario para cargar un producto (nombre, precio e imagen).
- `POST /productos`: valida los datos, sube la imagen con Multer y guarda el producto con `fs` en `productos.json`.
- `GET /productos`: lista de productos cargados.

## Cómo correrlo

Requiere Node.js 20 o superior.

```bash
npm install
npm run handlebars   # o: npm run ejs, npm run pug
npm test
```

El servidor queda en http://localhost:8080.

## Estructura

- `app.js`: rutas, subida de imágenes y manejo de errores, iguales para los tres motores.
- `productos.js`: persistencia en archivo.
- `vistas/`: una carpeta por motor.
