const fs = require('fs/promises');

class Productos {
    constructor(archivo) {
        this.archivo = archivo;
        this.cola = Promise.resolve();
    }

    async getAll() {
        try {
            return JSON.parse(await fs.readFile(this.archivo, 'utf-8'));
        } catch (error) {
            if (error.code === 'ENOENT') return [];
            throw error;
        }
    }

    // Los guardados se encolan para que dos pedidos simultáneos no se pisen
    save(producto) {
        const guardado = this.cola.then(async () => {
            const productos = await this.getAll();
            const id = productos.reduce((max, p) => Math.max(max, p.id), 0) + 1;
            const nuevo = { id, ...producto };
            await fs.writeFile(this.archivo, JSON.stringify([...productos, nuevo], null, 2));
            return nuevo;
        });
        this.cola = guardado.catch(() => {});
        return guardado;
    }
}

module.exports = Productos;
