const path = require('path');
const fs = require('fs');
const express = require('express');
const multer = require('multer');
const { engine } = require('express-handlebars');
const Productos = require('./productos');

const MOTORES = { handlebars: 'handlebars', ejs: 'ejs', pug: 'pug' };
const EXTENSIONES = { 'image/jpeg': '.jpg', 'image/png': '.png', 'image/gif': '.gif', 'image/webp': '.webp' };

function crearApp(motor, {
    archivo = path.join(__dirname, 'productos.json'),
    uploads = path.join(__dirname, 'uploads'),
} = {}) {
    if (!Object.hasOwn(MOTORES, motor)) {
        throw new Error(`Motor desconocido: ${motor}. Opciones: ${Object.keys(MOTORES).join(', ')}`);
    }

    fs.mkdirSync(uploads, { recursive: true });
    const productos = new Productos(archivo);
    const vistas = path.join(__dirname, 'vistas', motor);
    const app = express();

    if (motor === 'handlebars') {
        app.engine('handlebars', engine({ layoutsDir: path.join(vistas, 'layouts'), defaultLayout: 'main' }));
    }
    app.set('view engine', MOTORES[motor]);
    app.set('views', vistas);

    app.use(express.static(path.join(__dirname, 'public')));
    app.use('/uploads', express.static(uploads));

    const subida = multer({
        storage: multer.diskStorage({
            destination: uploads,
            filename: (req, file, cb) => cb(null, `${Date.now()}-${Math.round(Math.random() * 1e6)}${EXTENSIONES[file.mimetype]}`),
        }),
        limits: { fileSize: 2 * 1024 * 1024 },
        fileFilter: (req, file, cb) => {
            if (Object.hasOwn(EXTENSIONES, file.mimetype)) return cb(null, true);
            cb(new Error('La imagen tiene que ser JPG, PNG, GIF o WEBP'));
        },
    });

    const formulario = (res, status = 200, error = null) =>
        res.status(status).render('formulario', { titulo: 'Cargar producto', motor, error });

    app.get('/', (req, res) => formulario(res));

    app.get('/productos', async (req, res, next) => {
        try {
            const lista = await productos.getAll();
            res.render('productos', { titulo: 'Productos', motor, productos: lista, hayProductos: lista.length > 0 });
        } catch (error) {
            next(error);
        }
    });

    app.post('/productos', subida.single('imagen'), async (req, res, next) => {
        try {
            const title = (req.body?.title ?? '').trim();
            const price = Number(req.body?.price);
            if (!title || !(price > 0) || !req.file) {
                if (req.file) await fs.promises.unlink(req.file.path);
                return formulario(res, 400, 'Completá el nombre, un precio mayor a cero y la imagen');
            }
            await productos.save({ title, price, thumbnail: `/uploads/${req.file.filename}` });
            res.redirect('/productos');
        } catch (error) {
            next(error);
        }
    });

    app.use((error, req, res, next) => {
        if (error instanceof multer.MulterError) return formulario(res, 400, 'La imagen no puede pesar más de 2 MB');
        if (error.message.startsWith('La imagen')) return formulario(res, 400, error.message);
        console.error(error);
        res.status(500).send('Error interno del servidor');
    });

    return app;
}

module.exports = crearApp;
