package Modelo;

import static Modelo.conexion.getConexion;
import javax.swing.*;
import javax.swing.table.DefaultTableModel;
import java.io.*;
import java.sql.PreparedStatement;
import java.text.DecimalFormat;
import java.util.*;

public class GestorProceso {

// Obtiene los procesos desde PowerShell
    public List<Proceso> obtenerProcesos() {
        List<Proceso> lista = new ArrayList<>();
        try {
            // PowerShell: obtener Id, Nombre, CPU, Memoria, Usuario y Descripción
            String comando = "powershell -Command \"Get-WmiObject Win32_Process | "
                    + "ForEach-Object { "
                    + "$u='Desconocido'; "
                    + "try { $owner = $_.GetOwner(); if ($owner) { $u=$owner.User } } catch {} "
                    + "$cpu=0; try { $cpu=(Get-Process -Id $_.ProcessId -ErrorAction SilentlyContinue).CPU } catch {} "
                    + "Write-Output \\\"$($_.ProcessId) $($_.Name) $cpu $($_.WorkingSetSize) $u $($_.Description)\\\" }\"";

            Process p = Runtime.getRuntime().exec(comando);
            BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream(), "UTF-8"));

            String linea;
            int contadorTotal = 0;
            int contadorNoExpulsivos = 0;
            while ((linea = br.readLine()) != null) {
                linea = linea.trim();
                if (linea.isEmpty() || !linea.matches(".*\\d+.*")) {
                    continue;
                }

                try {
                    // Dividir en máximo 6 partes 
                    String[] partes = linea.split("\\s+", 6);
                    if (partes.length >= 5) {
                        int pid = Integer.parseInt(partes[0]);
                        String nombre = partes[1];
                        double cpu = 0.0;
                        try {
                            cpu = Double.parseDouble(partes[2]);
                        } catch (Exception ignored) {
                        }
                        long memoria = Long.parseLong(partes[3]);
                        String usuario = partes[4];
                        String descripcion = (partes.length >= 6) ? partes[5] : "Sin descripción";

                        // --- Detección de prioridad mixta (real o heurística) ---
                        String prioridad;
                        String nombreLower = nombre.toLowerCase();

                        if (usuario.equalsIgnoreCase("SYSTEM")
                                || usuario.equalsIgnoreCase("LOCAL SERVICE")
                                || usuario.equalsIgnoreCase("NETWORK SERVICE")
                                || usuario.equalsIgnoreCase("Memory")
                                || nombreLower.startsWith("svchost")
                                || nombreLower.contains("system")
                                || nombreLower.contains("secure")
                                || nombreLower.contains("service")
                                || nombreLower.contains("runtimebroker")
                                || nombreLower.equals("wininit.exe")
                                || nombreLower.equals("smss.exe")
                                || nombreLower.equals("csrss.exe")
                                || nombreLower.equals("winlogon.exe")) {
                            prioridad = "No expulsivo"; // Proceso del sistema
                        } else {
                            prioridad = "Expulsivo"; // Proceso de usuario
                        }

                        // Evitar agregar procesos con el mismo nombre
                        boolean existe = false;
                        for (Proceso pr : lista) {
                            if (pr.getNombre().equalsIgnoreCase(nombre)) {
                                existe = true;
                                break;
                            }
                        }

                        if (!existe) {
                            if (contadorTotal == 10) {
                                contadorTotal = 0;
                                contadorNoExpulsivos = 0;
                            }

                            boolean puedeAgregar = true;

                            if (prioridad.equals("No expulsivo")) {
                                if (contadorNoExpulsivos >= 3) {
                                    puedeAgregar = false;
                                }
                            }
                            if (puedeAgregar) {
                                lista.add(new Proceso(pid, nombre, usuario, descripcion, prioridad, memoria, cpu));
                                contadorTotal++;
                                if (prioridad.equals("No expulsivo")) {
                                    contadorNoExpulsivos++;
                                }
                            }
                        }
                    }
                } catch (Exception ignored) {
                }
            }

            br.close();
        } catch (IOException e) {
            e.printStackTrace();
        }

        return lista;
    }

    // Lista los N procesos con más uso de CPU
    public void llenarTablaPorCPU(DefaultTableModel modelo, int n) {
        modelo.setRowCount(0);
        List<Proceso> procesos = obtenerProcesos();
        procesos.sort((a, b) -> Double.compare(b.getCpuPorc(), a.getCpuPorc()));
        llenarTabla(modelo, procesos, n);
    }

    // Lista los N procesos con más uso de memoria
    public void llenarTablaPorMemoria(DefaultTableModel modelo, int n) {
        modelo.setRowCount(0);
        List<Proceso> procesos = obtenerProcesos();
        procesos.sort((a, b) -> Long.compare(b.getMemoriaBytes(), a.getMemoriaBytes()));
        llenarTabla(modelo, procesos, n);
    }

    // Método auxiliar para colocar en tablas los valores
    private void llenarTabla(DefaultTableModel modelo, List<Proceso> procesos, int n) {
        int limite = Math.min(n, procesos.size());
        DecimalFormat df = new DecimalFormat("#0.0");
        for (int i = 0; i < limite; i++) {
            Proceso p = procesos.get(i);
            modelo.addRow(new Object[]{
                p.getPid(),
                p.getNombre(),
                p.getUsuario(),
                p.getDescripcion(),
                p.getPrioridad(),
                df.format(p.getCpuPorc()),
                df.format(p.getMemoriaMB())
            });
        }
    }

    //guardar en mysql
    public void insertarProcesosDesdeTabla(DefaultTableModel modelo, String catalogo, String codigo) {
        String sql = "INSERT INTO procesos (pid, nombre, usuario, descripcion, prioridad, memoria_mb, cpu_porcentaje, catalogo, codigo) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (PreparedStatement ps = getConexion().prepareStatement(sql)) {

            int filas = modelo.getRowCount();
            for (int i = 0; i < filas; i++) {

                // ?Obtener datos de la tabla
                int pid = Integer.parseInt(modelo.getValueAt(i, 0).toString());
                String nombre = modelo.getValueAt(i, 1).toString();
                String usuario = modelo.getValueAt(i, 2).toString();
                String descripcion = modelo.getValueAt(i, 3).toString();
                String prioridad = modelo.getValueAt(i, 4).toString();

                // Quitar el " %" o " MB" si existen
                String cpu = modelo.getValueAt(i, 5).toString();
                String memoria = modelo.getValueAt(i, 6).toString();

                // Insertar en la base de datos
                ps.setInt(1, pid);
                ps.setString(2, nombre);
                ps.setString(3, usuario);
                ps.setString(4, descripcion);
                ps.setString(5, prioridad);
                ps.setString(6, memoria);
                ps.setString(7, cpu);
                ps.setString(8, catalogo);
                ps.setString(9, codigo);

                ps.addBatch();

            }

            ps.executeBatch();
            if (filas > 0) {
                JOptionPane.showMessageDialog(null, "Se guardaron los procesos visibles en la tabla correctamente.");
            } else {
                JOptionPane.showMessageDialog(null, "No hay datos....");

            }
        } catch (Exception e) {
            e.printStackTrace();
            JOptionPane.showMessageDialog(null, "Error al guardar procesos: " + e.getMessage());
        }
    }

}
