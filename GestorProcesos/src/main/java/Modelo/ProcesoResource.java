
package Modelo;


import static Modelo.conexion.getConexion;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.PathParam;
import jakarta.ws.rs.core.MediaType;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.List;
import java.util.ArrayList;

@Path("/procesos")
public class  ProcesoResource{

    @GET
    @Path("/catalogo/{nombre}")
    @Produces(MediaType.APPLICATION_XML)
    public ListaProceso getProcesosPorCatalogo(@PathParam("nombre") String nombreCatalogo) {
        List<tablaProceso> procesos = new ArrayList<>();
        try {
  
            PreparedStatement ps = getConexion().prepareStatement(
                "SELECT * FROM procesos WHERE catalogo = ?"
            );
            ps.setString(1, nombreCatalogo);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                tablaProceso p = new tablaProceso();
                p.id = rs.getString("id");
                p.pid = rs.getString("pid");
                p.nombre = rs.getString("nombre");
                p.usuario = rs.getString("usuario");
                p.descripcion = rs.getString("descripcion");
                p.prioridad = rs.getString("prioridad");
                p.memoria_mb = rs.getString("memoria_mb");
                p.cpu_porcentaje = rs.getString("cpu_porcentaje");
                p.catalogo = rs.getString("catalogo");
                p.codigo = rs.getString("codigo");
                procesos.add(p);
            }
            rs.close();
            ps.close();
            getConexion().close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return new ListaProceso(procesos);
    }
}