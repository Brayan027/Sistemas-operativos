package Servidor;

import static Modelo.conexion.getConexion;
import static spark.Spark.*;
import java.sql.*;

public class ApiServer {
    private int port;

    public ApiServer(int port) {
        this.port = port;
    }

    public void start() {
        port(port);

        // Configurar CORS
        options("/*", (request, response) -> {
            String accessControlRequestHeaders = request.headers("Access-Control-Request-Headers");
            if (accessControlRequestHeaders != null) {
                response.header("Access-Control-Allow-Headers", accessControlRequestHeaders);
            }

            String accessControlRequestMethod = request.headers("Access-Control-Request-Method");
            if (accessControlRequestMethod != null) {
                response.header("Access-Control-Allow-Methods", accessControlRequestMethod);
            }

            return "OK";
        });

        before((request, response) -> {
            response.header("Access-Control-Allow-Origin", "*");
            response.header("Access-Control-Allow-Methods", "GET,POST,PUT,DELETE,OPTIONS");
            response.header("Access-Control-Allow-Headers", "Content-Type,Authorization");
        });

        // Ruta 1: Obtener catálogos en XML
        get("/api/catalogos", (req, res) -> {
            res.type("application/xml");
            StringBuilder xml = new StringBuilder();
            xml.append("<catalogos>");

            try (Connection con = getConexion();
                 Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT DISTINCT catalogo FROM procesos")) {

                while (rs.next()) {
                    xml.append("<catalogo>");
                    xml.append("<nombre>").append(escapeXml(rs.getString("catalogo"))).append("</nombre>");
                    xml.append("</catalogo>");
                }
            } catch (Exception e) {
                e.printStackTrace();
                res.status(500);
                return "<error>Error obteniendo catálogos</error>";
            }

            xml.append("</catalogos>");
            return xml.toString();
        });

        // Ruta 2: Obtener registros por catálogo en XML
        get("/api/catalogos/:nombre", (req, res) -> {
            res.type("application/xml");
            String nombreCatalogo = req.params(":nombre");
            StringBuilder xml = new StringBuilder();
            xml.append("<procesos>");

            String sql = "SELECT id, pid, nombre, usuario, descripcion, prioridad, memoria_mb, cpu_porcentaje, catalogo, codigo "
                       + "FROM procesos WHERE catalogo = ?";

            try (Connection con = getConexion();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, nombreCatalogo);
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
                    xml.append("<proceso>");
                    xml.append("<id>").append(escapeXml(rs.getString("id"))).append("</id>");
                    xml.append("<pid>").append(escapeXml(rs.getString("pid"))).append("</pid>");
                    xml.append("<nombre>").append(escapeXml(rs.getString("nombre"))).append("</nombre>");
                    xml.append("<usuario>").append(escapeXml(rs.getString("usuario"))).append("</usuario>");
                    xml.append("<descripcion>").append(escapeXml(rs.getString("descripcion"))).append("</descripcion>");
                    xml.append("<prioridad>").append(escapeXml(rs.getString("prioridad"))).append("</prioridad>");
                    xml.append("<memoria_mb>").append(escapeXml(rs.getString("memoria_mb"))).append("</memoria_mb>");
                    xml.append("<cpu_porcentaje>").append(escapeXml(rs.getString("cpu_porcentaje"))).append("</cpu_porcentaje>");
                    xml.append("<catalogo>").append(escapeXml(rs.getString("catalogo"))).append("</catalogo>");
                    xml.append("<codigo>").append(escapeXml(rs.getString("codigo"))).append("</codigo>");
                    xml.append("</proceso>");
                }

            } catch (Exception e) {
                e.printStackTrace();
                res.status(500);
                return "<error>Error obteniendo registros</error>";
            }

            xml.append("</procesos>");
            return xml.toString();
        });

        System.out.println("Servidor API iniciado en http://localhost:" + port);
    }

    /**
     * Escapa caracteres especiales para XML
     */
    private String escapeXml(String text) {
        if (text == null) return "";
        return text.replace("&", "&amp;")
                   .replace("<", "&lt;")
                   .replace(">", "&gt;")
                   .replace("\"", "&quot;")
                   .replace("'", "&apos;");
    }
}
