const crearApp = require('./app');

const motor = process.argv[2] ?? 'handlebars';
const PORT = process.env.PORT ?? 8080;

crearApp(motor).listen(PORT, () => {
    console.log(`Servidor con ${motor} en http://localhost:${PORT}`);
});
