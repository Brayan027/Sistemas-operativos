
package Modelo;

import java.util.List;
import javax.xml.bind.annotation.XmlRootElement;

@XmlRootElement
public class ListaProceso {
    public List<tablaProceso> procesos;
    public ListaProceso() {}
    
    public ListaProceso(List<tablaProceso> procesos) { this.procesos = procesos; }
}