// Backend principal (XML) del usuario en 8081
const API_URL = 'http://localhost:8081/api';
// Servicios de logs permanecen en el mismo origen donde se sirve esta app (3000)
const LOG_API = ((typeof window !== 'undefined' && window.location && window.location.origin) || 'http://localhost:3000') + '/api/logs';

let procesos = [];
let quantum = 1000;
let simulacionActiva = false;
let pausada = false;
let tiempoActual = 0;
let colaListos = [];
let procesoEjecutando = null;
let procesosTerminados = [];

// Cargar catálogos al inicio (intenta JSON; si falla, usa XML como fallback)
async function cargarCatalogos() {
    try {
        const res = await fetch(`${API_URL}/catalogos`);
        const ct = res.headers.get('content-type') || '';
        const select = document.getElementById('catalogo');
        select.innerHTML = '<option value="">Seleccione...</option>';

        if (ct.includes('application/json')) {
            const lista = await res.json(); // ["Oficina", "Desarrollo", ...]
            (lista || []).forEach(n => {
                const option = document.createElement('option');
                option.value = n;
                option.textContent = n;
                select.appendChild(option);
            });
        } else {
            // Fallback XML (estructura: <catalogo><nombre>...</nombre></catalogo>)
            const text = await res.text();
            const parser = new DOMParser();
            const xml = parser.parseFromString(text, 'application/xml');
            const catalogos = xml.getElementsByTagName('catalogo');
            for (let i = 0; i < catalogos.length; i++) {
                const nombre = catalogos[i].getElementsByTagName('nombre')[0];
                if (nombre) {
                    const option = document.createElement('option');
                    option.value = nombre.textContent;
                    option.textContent = nombre.textContent;
                    select.appendChild(option);
                }
            }
        }
    } catch (err) {
        console.error('Error cargando catálogos:', err);
        alert('Error conectando con la API. Asegúrate que el servidor esté corriendo.');
    }
}

// Cargar procesos del catálogo seleccionado desde XML
document.getElementById('cargar').addEventListener('click', async () => {
    const catalogo = document.getElementById('catalogo').value;
    if (!catalogo) return alert('Seleccione un catálogo');
    
    try {
        // Intentar primero JSON de nuestro backend: /api/procesos/:catalogo
        let procesosData = null;
        let usadoJSON = false;
        try {
            const rJson = await fetch(`${API_URL}/procesos/${encodeURIComponent(catalogo)}`);
            if (rJson.ok && (rJson.headers.get('content-type') || '').includes('application/json')) {
                procesosData = await rJson.json(); // [{nombre, descripcion, prioridad}, ...]
                usadoJSON = true;
            }
        } catch (_) {}

        procesos = [];
        let tiempoLlegadaActual = 0;
        
        if (usadoJSON && Array.isArray(procesosData)) {
            // Backend JSON propio
            for (let i = 0; i < procesosData.length; i++) {
                const p = procesosData[i] || {};
                const nombre = p.nombre || `Proc${i+1}`;
                const descripcion = p.descripcion || nombre;
                const prioridadTexto = String(p.prioridad ?? '').toLowerCase();
                const esExpulsivo = prioridadTexto.includes('expulsivo') || prioridadTexto === '1' || prioridadTexto === 'alta';

                const fileBase = `${p.pid || i+1}_${nombre}`.replace(/[^a-zA-Z0-9._-]+/g,'_');
                procesos.push({
                    pid: p.pid || String(i+1),
                    nombre,
                    usuario: p.usuario || 'sistema',
                    descripcion,
                    esExpulsivo,
                    tiempoLlegada: tiempoLlegadaActual,
                    rafaga: descripcion.length * 100,
                    rafagaRestante: descripcion.length * 100,
                    tiempoInicio: null,
                    tiempoFin: null,
                    caracterActual: 0,
                    descripcionEscrita: '',
                    logFile: fileBase,
                    usosCPU: 0,
                    estado: 'nuevo'
                });
                tiempoLlegadaActual += 1;
            }
        } else {
            // Fallback XML (API legacy)
            const resXml = await fetch(`${API_URL}/catalogos/${encodeURIComponent(catalogo)}`);
            const text = await resXml.text();
            const parser = new DOMParser();
            const xml = parser.parseFromString(text, 'application/xml');
            const procesosXml = xml.getElementsByTagName('proceso');
            for (let i = 0; i < procesosXml.length; i++) {
                const p = procesosXml[i];
                const getTag = (tag) => {
                    const el = p.getElementsByTagName(tag)[0];
                    return el ? el.textContent : '';
                };
                const descripcion = getTag('descripcion') || getTag('nombre');
                const prioridadTexto = getTag('prioridad').toLowerCase().trim();
                const esExpulsivo = !prioridadTexto.includes('no expulsivo') && prioridadTexto.includes('expulsivo');
                const fileBase = `${getTag('pid') || i}_${(getTag('nombre')||'proc')}`.replace(/[^a-zA-Z0-9._-]+/g,'_');
                procesos.push({
                    pid: getTag('pid') || String(i+1),
                    nombre: getTag('nombre'),
                    usuario: getTag('usuario') || 'sistema',
                    descripcion,
                    esExpulsivo,
                    tiempoLlegada: tiempoLlegadaActual,
                    rafaga: descripcion.length * 100,
                    rafagaRestante: descripcion.length * 100,
                    tiempoInicio: null,
                    tiempoFin: null,
                    caracterActual: 0,
                    descripcionEscrita: '',
                    logFile: fileBase,
                    usosCPU: 0,
                    estado: 'nuevo'
                });
                tiempoLlegadaActual += 1;
            }
        }
        
        if (procesos.length === 0) {
            return alert('No hay procesos en este catálogo');
        }
        
        // Inicializar archivos de log por proceso
        await initArchivosDeProcesos();

        mostrarProcesos();
        document.getElementById('iniciar').disabled = false;
        document.getElementById('reiniciar').disabled = false;
    } catch (err) {
        console.error('Error cargando procesos:', err);
        alert('Error obteniendo procesos del catálogo');
    }
});

async function initArchivosDeProcesos() {
    for (const p of procesos) {
        try {
            await fetch(`${LOG_API}/init`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ file: p.logFile, title: `${p.nombre} (${p.pid})`, header: p.descripcion })
            });
        } catch (e) { console.warn('No se pudo crear archivo para', p.nombre); }
    }
}

// Botón Reiniciar
document.getElementById('reiniciar').addEventListener('click', () => {
    // Detener simulación
    simulacionActiva = false;
    pausada = false;
    
    // Resetear variables
    procesos = [];
    colaListos = [];
    procesoEjecutando = null;
    procesosTerminados = [];
    tiempoActual = 0;
    
    // Limpiar interfaz
    document.getElementById('listaProcesos').innerHTML = '';
    document.getElementById('nuevo').innerHTML = '';
    document.getElementById('listo').innerHTML = '';
    document.getElementById('ejecucion').innerHTML = '';
    document.getElementById('terminado').innerHTML = '';
    document.getElementById('tablaEscritura').innerHTML = '';
    document.getElementById('output').textContent = '';
    const tb1 = document.getElementById('tablaEjecBody');
    const tb2 = document.getElementById('tablaNoExpBody');
    if (tb1) tb1.innerHTML = '';
    if (tb2) tb2.innerHTML = '';
    
    // Limpiar canvas
    const canvas = document.getElementById('chart');
    const ctx = canvas.getContext('2d');
    ctx.clearRect(0, 0, canvas.width, canvas.height);
    
    // Resetear botones
    document.getElementById('catalogo').disabled = false;
    document.getElementById('quantum').disabled = false;
    document.getElementById('cargar').disabled = false;
    document.getElementById('iniciar').disabled = true;
    document.getElementById('pausar').disabled = true;
    document.getElementById('pausar').textContent = 'Pausar';
    document.getElementById('reiniciar').disabled = true;
    stopLogsAuto();
    const pre = document.getElementById('logPreview');
    if (pre) pre.textContent = '';
    
    alert('Sistema reiniciado. Puedes cargar otro catálogo.');
});

function mostrarProcesos() {
    const lista = document.getElementById('listaProcesos');
    lista.innerHTML = procesos.map(p => 
        `<div class="proceso-item">
            <strong>${p.nombre}</strong> (PID: ${p.pid})<br>
            Usuario: ${p.usuario} | Tipo: ${p.esExpulsivo ? 'Expulsivo' : 'No Expulsivo'}<br>
            Descripción: ${p.descripcion} (${p.descripcion.length} chars)
        </div>`
    ).join('');
    
    // Mostrar en estado "Nuevo"
    actualizarEstados();
    actualizarTablaEscritura();
}

function actualizarEstados() {
    const nuevo = document.getElementById('nuevo');
    const listo = document.getElementById('listo');
    const ejecucion = document.getElementById('ejecucion');
    const terminado = document.getElementById('terminado');
    
    nuevo.innerHTML = procesos.filter(p => p.estado === 'nuevo')
        .map(crearTarjetaProceso).join('');
    
    listo.innerHTML = colaListos.map(crearTarjetaProceso).join('');
    
    ejecucion.innerHTML = procesoEjecutando ? 
        crearTarjetaProceso(procesoEjecutando, true) : '';
    
    terminado.innerHTML = procesosTerminados.map(p => 
        crearTarjetaProceso(p, false, true)).join('');
}

function crearTarjetaProceso(p, ejecutando = false, term = false) {
    const clase = ejecutando ? 'ejecutando' : (term ? 'terminado' : '');
    const tipo = p.esExpulsivo ? '⚡ Exp' : '🔒 No-Exp';
    return `<div class="proceso-card ${clase}">
        <div class="proceso-nombre">${p.nombre} (${p.pid})</div>
        <div class="proceso-info">${tipo} | ${p.caracterActual}/${p.descripcion.length} chars</div>
    </div>`;
}

function actualizarTablaEscritura() {
    const tbody = document.getElementById('tablaEscritura');
    if (!tbody) return;
    
    tbody.innerHTML = procesos.map(p => {
        const progreso = p.descripcion.length > 0 ? 
            Math.round((p.caracterActual / p.descripcion.length) * 100) : 0;
        const estadoColor = p.estado === 'ejecucion' ? '#ff9800' : 
                           p.estado === 'terminado' ? '#4caf50' : '#999';
        
        return `<tr style="background: ${p.estado === 'ejecucion' ? '#fff3e0' : 'white'}">
            <td><strong>${p.pid}</strong></td>
            <td>${p.nombre}</td>
            <td style="font-family: monospace; font-size: 12px; max-width: 300px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;">
                ${p.descripcionEscrita}<span style="background: yellow; animation: blink 1s infinite;">${p.estado === 'ejecucion' ? '█' : ''}</span>
            </td>
            <td style="color: ${estadoColor}; font-weight: bold;">${p.estado.toUpperCase()}</td>
            <td>${progreso}% (Usos CPU: ${p.usosCPU || 0})</td>
            <td>${p.esExpulsivo ? 'Expulsivo' : 'No Expulsivo'}</td>
        </tr>`;
    }).join('');
}

// Iniciar simulación
document.getElementById('iniciar').addEventListener('click', () => {
    quantum = parseInt(document.getElementById('quantum').value);
    
    if (!simulacionActiva) {
        // Primera vez - mover todos a listos
        procesos.forEach(p => {
            if (p.estado === 'nuevo') {
                p.estado = 'listo';
                colaListos.push(p);
            }
        });
        simulacionActiva = true;
        tiempoActual = 0;
    }
    
    pausada = false;
    document.getElementById('iniciar').disabled = true;
    document.getElementById('pausar').disabled = false;
    document.getElementById('cargar').disabled = true;
    document.getElementById('catalogo').disabled = true;
    document.getElementById('quantum').disabled = true;
    
    actualizarEstados();
    actualizarTablaEscritura();
    
    if (!procesoEjecutando && colaListos.length > 0) {
        ejecutarSimulacion();
    }
});

document.getElementById('pausar').addEventListener('click', () => {
    pausada = !pausada;
    document.getElementById('pausar').textContent = pausada ? 'Continuar' : 'Pausar';
    
    if (!pausada && simulacionActiva) {
        // Continuar simulación
        ejecutarSimulacion();
    }
    // Mantener auto-logs mientras haya simulación
    if (!pausada && autoLogs && autoLogs.checked) startLogsAuto();
});

async function ejecutarSimulacion() {
    while (simulacionActiva && !pausada && (colaListos.length > 0 || procesoEjecutando)) {
        
        // Si no hay proceso ejecutando, tomar uno de la cola
        if (!procesoEjecutando && colaListos.length > 0) {
            procesoEjecutando = colaListos.shift();
            procesoEjecutando.estado = 'ejecucion';
            // Cuenta una nueva utilización de CPU al entrar desde LISTO
            procesoEjecutando.usosCPU = (procesoEjecutando.usosCPU || 0) + 1;
            if (procesoEjecutando.tiempoInicio === null) {
                procesoEjecutando.tiempoInicio = tiempoActual;
            }
            actualizarEstados();
            actualizarTablaEscritura();
        }
        
        // Ejecutar proceso actual
        if (procesoEjecutando) {
            await ejecutarProceso(procesoEjecutando);
        }
        
        await esperar(10);
    }
    
    // Verificar si todo terminó
    if (procesosTerminados.length === procesos.length) {
        finalizarSimulacion();
    }
}

async function ejecutarProceso(proceso) {
    escribirSalida(`\n>>> [${proceso.nombre} - PID:${proceso.pid}] Entra a CPU (usos CPU: ${proceso.usosCPU || 0}) ${proceso.esExpulsivo ? '(Expulsivo)' : '(NO EXPULSIVO - ejecutará hasta terminar)'}\n`);
    // Marcar inicio de quantum en archivo
    fetch(`${LOG_API}/append`, { method:'POST', headers:{'Content-Type':'application/json'}, body: JSON.stringify({ file: proceso.logFile, text: `\n-- Inicio Quantum (usosCPU=${proceso.usosCPU || 0}) --\n` }) }).catch(()=>{});
    
    let tiempoQuantum = 0;
    const TH = 100; // TH milisegundos por carácter (tiempo del hilo)
    
    // NO EXPULSIVOS: ejecutan hasta terminar, ignoran el quantum
    // EXPULSIVOS: respetan el quantum
    while (proceso.caracterActual < proceso.descripcion.length) {
        // Verificar pausa
        if (pausada) {
            return; // Sale sin cambiar estado, mantiene en ejecución
        }
        
        // Si es EXPULSIVO y ya agotó su quantum, detener
        if (proceso.esExpulsivo && tiempoQuantum >= quantum) {
            break;
        }
        
        // Hilo de ejecución: Escribir carácter y esperar TH milisegundos
        const char = proceso.descripcion[proceso.caracterActual];
        proceso.descripcionEscrita += char;
        escribirCaracter(char);
        // Registrar carácter en archivo
        fetch(`${LOG_API}/append`, { method:'POST', headers:{'Content-Type':'application/json'}, body: JSON.stringify({ file: proceso.logFile, text: char }) }).catch(()=>{});
        proceso.caracterActual++;
        proceso.rafagaRestante -= TH;
        tiempoActual += TH;
        tiempoQuantum += TH;
        
        actualizarEstados();
        actualizarTablaEscritura();
        await esperar(TH); // El hilo espera TH milisegundos
    }
    
    // Decidir qué hacer después
    if (proceso.caracterActual >= proceso.descripcion.length) {
        // Proceso terminado completamente
        proceso.estado = 'terminado';
        // Tiempo de finalización = Quantum × #Ejecuciones (veces que tomó CPU)
        proceso.tiempoFin = quantum * (proceso.usosCPU || 0);
        procesosTerminados.push(proceso);
        procesoEjecutando = null;
    escribirSalida(`\n✓ [${proceso.nombre}] FINALIZADO - Usos CPU: ${proceso.usosCPU || 0} | T.F: ${proceso.tiempoFin}ms\n`);
    fetch(`${LOG_API}/append`, { method:'POST', headers:{'Content-Type':'application/json'}, body: JSON.stringify({ file: proceso.logFile, text: `\n\n[FINALIZADO] T.F=${proceso.tiempoFin}ms T.R=${proceso.tiempoFin - proceso.tiempoLlegada}ms\n` }) }).catch(()=>{});
    } else if (proceso.esExpulsivo) {
        // Proceso EXPULSIVO - quantum agotado, vuelve al final de la cola
        proceso.estado = 'listo';
        colaListos.push(proceso);
        procesoEjecutando = null;
    escribirSalida(`\n⚡ [${proceso.nombre}] EXPULSADO - Quantum agotado (${proceso.caracterActual}/${proceso.descripcion.length} chars) - Vuelve a la cola\n`);
    fetch(`${LOG_API}/append`, { method:'POST', headers:{'Content-Type':'application/json'}, body: JSON.stringify({ file: proceso.logFile, text: `\n[EXPULSADO] Quantum agotado. Escrito: ${proceso.caracterActual}/${proceso.descripcion.length}\n` }) }).catch(()=>{});
    } else {
        // NO EXPULSIVO - Esto no debería pasar, ya que ejecuta hasta terminar
        // Pero por seguridad, si pausó, mantener al frente
        proceso.estado = 'listo';
        colaListos.unshift(proceso);
        procesoEjecutando = null;
    escribirSalida(`\n🔒 [${proceso.nombre}] NO EXPULSIVO pausado - Retorna con prioridad\n`);
    }
    
    actualizarEstados();
    actualizarTablaEscritura();
}

function escribirCaracter(char) {
    const output = document.getElementById('output');
    output.textContent += char;
    output.scrollTop = output.scrollHeight;
}

function escribirSalida(texto) {
    const output = document.getElementById('output');
    output.textContent += texto;
    output.scrollTop = output.scrollHeight;
}

function esperar(ms) {
    return new Promise(resolve => setTimeout(resolve, ms));
}

function finalizarSimulacion() {
    simulacionActiva = false;
    pausada = false;
    document.getElementById('pausar').disabled = true;
    document.getElementById('pausar').textContent = 'Pausar';
    document.getElementById('iniciar').disabled = true;
    document.getElementById('reiniciar').disabled = false;
    
    escribirSalida(`\n\n========== SIMULACIÓN COMPLETADA ==========\n`);
    escribirSalida(`Total de procesos finalizados: ${procesosTerminados.length}\n`);
    escribirSalida(`Tiempo total de simulación: ${tiempoActual}ms\n`);
    
    generarReporte();
    generarGrafica();
    cargarLogs().catch(()=>{});
}

function generarReporte() {
    const bodyEjec = document.getElementById('tablaEjecBody');
    const bodyNoExp = document.getElementById('tablaNoExpBody');
    if (!bodyEjec || !bodyNoExp) return;

    const filas = procesosTerminados.map(p => {
        const turnaround = p.tiempoFin - p.tiempoLlegada;
        const rafagaChars = Math.ceil(p.rafaga / 100); // TH=100ms por char
        const prioridad = p.esExpulsivo ? 1 : 0; // mapeo simple
        return {
            html: `<tr>
                <td>${p.nombre}</td>
                <td>${p.tiempoLlegada}</td>
                <td>${rafagaChars}</td>
                <td>${prioridad}</td>
                <td>${turnaround}</td>
                <td>${p.tiempoFin}</td>
            </tr>`,
            esExpulsivo: p.esExpulsivo
        };
    });

    bodyEjec.innerHTML = filas.map(f => f.html).join('');
    bodyNoExp.innerHTML = filas.filter(f => !f.esExpulsivo).map(f => f.html).join('');
}

function generarGrafica() {
    const canvas = document.getElementById('chart');
    const ctx = canvas.getContext('2d');
    canvas.width = canvas.offsetWidth;
    canvas.height = 400;

    const datos = procesosTerminados.map((p, i) => ({
        nombre: p.nombre || `p${i+1}`,
        turnaround: p.tiempoFin - p.tiempoLlegada
    }));
    if (datos.length === 0) { ctx.clearRect(0,0,canvas.width,canvas.height); return; }

    const padding = 50;
    const width = canvas.width - padding * 2;
    const height = canvas.height - padding * 2;
    const maxY = Math.max(...datos.map(d => d.turnaround)) || 1;
    const stepX = width / Math.max(1, datos.length - 1);
    const scaleY = height / maxY;

    ctx.clearRect(0, 0, canvas.width, canvas.height);

    // Ejes
    ctx.strokeStyle = '#333';
    ctx.lineWidth = 2;
    ctx.beginPath();
    ctx.moveTo(padding, padding);
    ctx.lineTo(padding, canvas.height - padding);
    ctx.lineTo(canvas.width - padding, canvas.height - padding);
    ctx.stroke();

    // Línea
    ctx.strokeStyle = '#4f46e5';
    ctx.fillStyle = '#4f46e5';
    ctx.lineWidth = 2;
    ctx.beginPath();
    datos.forEach((d, i) => {
        const x = padding + i * stepX;
        const y = canvas.height - padding - d.turnaround * scaleY;
        if (i === 0) ctx.moveTo(x, y); else ctx.lineTo(x, y);
    });
    ctx.stroke();

    // Puntos y etiquetas
    ctx.font = '12px Arial';
    datos.forEach((d, i) => {
        const x = padding + i * stepX;
        const y = canvas.height - padding - d.turnaround * scaleY;
        ctx.beginPath();
        ctx.arc(x, y, 3, 0, Math.PI * 2);
        ctx.fill();
        ctx.fillStyle = '#111827';
        ctx.fillText(d.nombre, x - 15, canvas.height - padding + 15);
        ctx.fillText(d.turnaround, x - 10, y - 8);
        ctx.fillStyle = '#4f46e5';
    });

    ctx.fillStyle = '#333';
    ctx.fillText('Turnaround (ms)', 10, 20);
}

// Inicializar
let logsTimer = null;

cargarCatalogos();
const refreshBtn = document.getElementById('refreshLogs');
if (refreshBtn) refreshBtn.addEventListener('click', () => cargarLogs());
const autoLogs = document.getElementById('autoLogs');
if (autoLogs) autoLogs.addEventListener('change', () => {
    if (autoLogs.checked) startLogsAuto(); else stopLogsAuto();
});

function startLogsAuto() {
    stopLogsAuto();
    logsTimer = setInterval(() => cargarLogs(), 1000);
}

function stopLogsAuto() {
    if (logsTimer) { clearInterval(logsTimer); logsTimer = null; }
}

async function cargarLogs() {
    try {
        const res = await fetch(`${LOG_API}`);
        const data = await res.json();
        const tbody = document.getElementById('logsBody');
        if (!tbody) return;
        const rows = (data.files || []).sort((a,b)=> b.mtime - a.mtime).map(f => {
            const date = new Date(f.mtime);
            const url = `${LOG_API}/download?file=${encodeURIComponent(f.name)}`;
            const sizeKB = Math.max(1, Math.round(f.size/1024));
            return `<tr>
                <td>${f.name}</td>
                <td>${sizeKB} KB</td>
                <td>${date.toLocaleString()}</td>
                <td><button onclick="window.__viewLog && window.__viewLog('${f.name.replace(/'/g,"\'")}')">Ver</button></td>
                <td><a href="${url}" download>Descargar</a></td>
            </tr>`;
        }).join('');
        tbody.innerHTML = rows || '<tr><td colspan="4">Sin archivos aún</td></tr>';
    } catch (e) {
        const tbody = document.getElementById('logsBody');
        if (tbody) tbody.innerHTML = '<tr><td colspan="4">Error cargando logs</td></tr>';
    }
}

// Exponer visor simple al scope global para botones inline
window.__viewLog = async function(name) {
    try {
        const res = await fetch(`/logs/${encodeURIComponent(name)}`);
        const text = await res.text();
        const pre = document.getElementById('logPreview');
        if (pre) { pre.textContent = text; pre.scrollTop = pre.scrollHeight; }
    } catch (e) {
        const pre = document.getElementById('logPreview');
        if (pre) pre.textContent = 'Error cargando contenido';
    }
}
