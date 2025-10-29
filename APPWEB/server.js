const express = require('express');
const cors = require('cors');
const fs = require('fs');
const path = require('path');

// Configuración básica
const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());
app.use(express.json({ limit: '1mb' }));

// Directorio de logs
const LOGS_DIR = path.join(__dirname, 'logs');
if (!fs.existsSync(LOGS_DIR)) {
    fs.mkdirSync(LOGS_DIR, { recursive: true });
}

// Utilidades para nombres de archivo seguros
const sanitizeBase = (base) => String(base || 'proceso').replace(/[^a-zA-Z0-9._-]+/g, '_');
const toFileInfo = (base) => {
    const safe = sanitizeBase(base);
    const name = safe.endsWith('.log') ? safe : `${safe}.log`;
    const full = path.join(LOGS_DIR, name);
    return { name, full };
};

// Datos simulados de catálogos/procesos (API backend)
const catalogos = {
    "Oficina": [
        { nombre: "Word", descripcion: "Procesador de texto para documentos", prioridad: 1 },
        { nombre: "Excel", descripcion: "Hoja de calculo para analisis de datos", prioridad: 2 },
        { nombre: "PowerPoint", descripcion: "Presentaciones multimedia", prioridad: 3 }
    ],
    "Desarrollo": [
        { nombre: "VSCode", descripcion: "Editor de codigo fuente", prioridad: 1 },
        { nombre: "Node", descripcion: "Entorno de ejecucion JavaScript", prioridad: 2 },
        { nombre: "Git", descripcion: "Control de versiones", prioridad: 3 }
    ],
    "Sistema": [
        { nombre: "Antivirus", descripcion: "Proteccion del sistema", prioridad: 1 },
        { nombre: "Firewall", descripcion: "Seguridad de red", prioridad: 2 },
        { nombre: "Backup", descripcion: "Respaldo de archivos", prioridad: 3 }
    ]
};

// Endpoints de catálogos y procesos
app.get('/api/catalogos', (req, res) => {
    res.json(Object.keys(catalogos));
});

app.get('/api/procesos/:catalogo', (req, res) => {
    const nombre = req.params.catalogo;
    res.json(catalogos[nombre] || []);
});

// Endpoints de logs por proceso
// Crea (si no existe) e inicializa un archivo de log para el proceso
app.post('/api/logs/init', (req, res) => {
    try {
        const { file, title, header } = req.body || {};
        if (!file) return res.status(400).json({ error: 'Parámetro "file" requerido' });
        const { name, full } = toFileInfo(file);

        const exists = fs.existsSync(full);
        if (!exists) {
            fs.writeFileSync(full, '');
        }
        const now = new Date();
        const stamp = now.toISOString();
        const headerText = exists
            ? `\n-- Nueva sesión: ${stamp} --\n`
            : `=== ${title || name} ===\n${header || ''}\n[creado: ${stamp}]\n`;

        fs.appendFileSync(full, headerText, 'utf8');
        res.json({ ok: true, file: name });
    } catch (err) {
        console.error('init log error:', err);
        res.status(500).json({ error: 'No se pudo inicializar el archivo' });
    }
});

// Agrega texto (caracter/es) al archivo del proceso
app.post('/api/logs/append', (req, res) => {
    try {
        const { file, text } = req.body || {};
        if (!file) return res.status(400).json({ error: 'Parámetro "file" requerido' });
        const { name, full } = toFileInfo(file);
        fs.appendFile(full, String(text ?? ''), 'utf8', (err) => {
            if (err) {
                console.error('append log error:', err);
                return res.status(500).json({ error: 'No se pudo escribir en el archivo' });
            }
            res.json({ ok: true, file: name });
        });
    } catch (err) {
        console.error('append log error:', err);
        res.status(500).json({ error: 'No se pudo escribir en el archivo' });
    }
});

// Lista los archivos de logs disponibles
app.get('/api/logs', (req, res) => {
    fs.readdir(LOGS_DIR, (err, files) => {
        if (err) return res.json({ files: [] });
        const list = files
            .filter((f) => f.endsWith('.log'))
            .map((name) => {
                try {
                    const stat = fs.statSync(path.join(LOGS_DIR, name));
                    return { name, size: stat.size, mtime: stat.mtimeMs };
                } catch (_) { return null; }
            })
            .filter(Boolean);
        res.json({ files: list });
    });
});

// Descarga directa del archivo
app.get('/api/logs/download', (req, res) => {
    const qname = String(req.query.file || '');
    const safe = qname.replace(/[^a-zA-Z0-9._-]+/g, '');
    const full = path.join(LOGS_DIR, safe);
    if (!full.startsWith(LOGS_DIR)) return res.status(400).end('Nombre inválido');
    if (!fs.existsSync(full)) return res.status(404).end('No encontrado');
    res.download(full, safe);
});

// Visualización simple como texto plano
app.get('/logs/:name', (req, res) => {
    const safe = String(req.params.name || '').replace(/[^a-zA-Z0-9._-]+/g, '');
    const full = path.join(LOGS_DIR, safe);
    if (!fs.existsSync(full)) return res.status(404).end('No encontrado');
    res.type('text/plain; charset=utf-8');
    fs.createReadStream(full).pipe(res);
});

// Archivos estáticos (index.html, app.js, styles.css)
app.use(express.static(__dirname));

// Ruta raíz
app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, 'index.html'));
});

app.listen(PORT, () => {
    console.log(`Servidor en http://localhost:${PORT}`);
});