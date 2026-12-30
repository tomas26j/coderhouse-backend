const test = require('node:test');
const assert = require('node:assert');
const fs = require('fs');
const os = require('os');
const path = require('path');
const crearApp = require('../app');

for (const motor of ['handlebars', 'ejs', 'pug']) {
    test(`${motor}: carga y lista productos`, async (t) => {
        const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'plantillas-'));
        const uploads = path.join(tmp, 'uploads');
        const server = crearApp(motor, { archivo: path.join(tmp, 'productos.json'), uploads }).listen(0);
        t.after(() => { server.close(); fs.rmSync(tmp, { recursive: true, force: true }); });
        const url = `http://localhost:${server.address().port}`;

        const enviar = (title, price, tipo = 'image/png', bytes = 10) => {
            const form = new FormData();
            form.set('title', title);
            form.set('price', price);
            form.set('imagen', new Blob([new Uint8Array(bytes)], { type: tipo }), 'foto.png');
            return fetch(`${url}/productos`, { method: 'POST', body: form, redirect: 'manual' });
        };

        assert.match(await (await fetch(url)).text(), /multipart\/form-data/);
        assert.match(await (await fetch(`${url}/productos`)).text(), /Todavía no hay productos/);

        assert.strictEqual((await enviar('<b>Globo</b>', '345.67')).status, 302);
        const lista = await (await fetch(`${url}/productos`)).text();
        assert.ok(lista.includes('&lt;b&gt;Globo&lt;/b&gt;'), 'el nombre se muestra escapado');
        assert.ok(lista.includes('$345.67'));
        const [, imagen] = lista.match(/src="([^"]+)"/);
        const rutaImagen = imagen.replaceAll('&#x2F;', '/');
        assert.strictEqual((await fetch(url + rutaImagen)).status, 200);

        assert.strictEqual((await enviar('', '10')).status, 400);
        assert.strictEqual((await enviar('Texto', '10', 'text/html')).status, 400);
        assert.strictEqual((await enviar('Pesada', '10', 'image/png', 3 * 1024 * 1024)).status, 400);
        assert.strictEqual(fs.readdirSync(uploads).length, 1, 'no quedan archivos huérfanos');
    });
}
