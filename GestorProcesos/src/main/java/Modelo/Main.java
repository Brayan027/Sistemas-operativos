package Modelo;

import Controlador.ControladorVista;
import Servidor.ApiServer;
public class Main {
 
    public static void main(String[] args) {
        ControladorVista controlador=new ControladorVista();
        controlador.mostrarVista();
        //levantar el serve
        ApiServer serve=new ApiServer(8081);
        serve.start();
    }
}