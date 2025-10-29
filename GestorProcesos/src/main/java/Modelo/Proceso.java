
package Modelo;


public class Proceso {
    private final int pid;
    private final String nombre;
    private final String usuario;
    private final String descripcion;
    private final String prioridad; // "Expulsivo" / "No expulsivo"
    private final long memoriaBytes; // RAM en bytes
    private final double cpuPorc;    // % CPU

    public Proceso() {
        pid=0;
        nombre="";
        usuario="";
        descripcion="";
        prioridad="";
        memoriaBytes=0;
        cpuPorc=0;
    }

    public Proceso(int pid, String nombre, String usuario, String descripcion,
                   String prioridad, long memoriaBytes, double cpuPorc) {
        this.pid = pid;
        this.nombre = nombre;
        this.usuario = usuario;
        this.descripcion = descripcion;
        this.prioridad = prioridad;
        this.memoriaBytes = memoriaBytes;
        this.cpuPorc = cpuPorc;
    }
    
    

    public int getPid() { return pid; }
    public String getNombre() { return nombre; }
    public String getUsuario() { return usuario; }
    public String getDescripcion() { return descripcion; }
    public String getPrioridad() { return prioridad; }
    public long getMemoriaBytes() { return memoriaBytes; }
    public double getCpuPorc() { return cpuPorc; }
    public double getMemoriaMB() { return memoriaBytes / 1024.0 / 1024.0; }
}
