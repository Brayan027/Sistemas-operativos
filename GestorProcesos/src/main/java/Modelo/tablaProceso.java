
package Modelo;

import javax.xml.bind.annotation.XmlRootElement;

@XmlRootElement
public class tablaProceso {
    public String id;
    public String pid;
    public String nombre;
    public String usuario;
    public String descripcion;
    public String prioridad;
    public String memoria_mb;
    public String cpu_porcentaje;
    public String catalogo;
    public String codigo;

    public tablaProceso() {
    }
}
