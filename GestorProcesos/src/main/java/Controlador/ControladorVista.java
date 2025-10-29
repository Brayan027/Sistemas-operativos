package Controlador;

import Modelo.GestorProceso;
import Modelo.Proceso;
import Vista.Vista;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.util.Random;
import javax.swing.SpinnerNumberModel;
import javax.swing.table.DefaultTableModel;

public class ControladorVista implements ActionListener {

    private Vista vistaGesto;
    private Proceso proceso;
    private GestorProceso gestorproceso;
    private DefaultTableModel tabmode;

    public ControladorVista() {
        //se crean las instancias
        vistaGesto = new Vista();
        proceso = new Proceso();
        gestorproceso = new GestorProceso();
        tabmode = new DefaultTableModel();

        //se ponen en escucha los botenes
        vistaGesto.getFiltroCpu().addActionListener(this);
        vistaGesto.getFiltroMemoria().addActionListener(this);
        vistaGesto.getBtMostrar().addActionListener(this);
        vistaGesto.getBtGuardar().addActionListener(this);
        SpinnerNumberModel model = new SpinnerNumberModel(1, 1, 100, 1);
        vistaGesto.getNumeroProcesos().setModel(model);

        //cargar titulos
        titulosTabla();

        //cargar datos
        generarNumeroCategoria();
        generarNombreCatalogo();
    }

    public void mostrarVista() {
        vistaGesto.setTitle("Gestor de procesos");
        vistaGesto.setLayout(null);
        vistaGesto.setLocationRelativeTo(null);
        vistaGesto.setVisible(true);
    }

    private void titulosTabla() {
        String titulos[] = {"Pid", "Nombre", "Usuario", "Descripcion", "Prioridad", "Cpu %", "Memoria MB"};
        tabmode.setColumnIdentifiers(titulos);
        vistaGesto.getTablaProcesos().setModel(tabmode);
    }

    // Método para generar número aleatorio de 10 dígitos
    private void generarNumeroCategoria() {
        Random random = new Random();
        StringBuilder numero = new StringBuilder();
        for (int i = 0; i < 10; i++) {
            numero.append(random.nextInt(10));
        }
        vistaGesto.getNumeroCategoria().setText(numero.toString());
    }

    private void generarNombreCatalogo() {
        String letras = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
        String numeros = "0123456789";
        Random random = new Random();
        StringBuilder nombre = new StringBuilder("prueba#");
        // Añadimos 3 letras aleatorias
        for (int i = 0; i < 3; i++) {
            nombre.append(letras.charAt(random.nextInt(letras.length())));
        }
        // Añadimos 3 números aleatorios
        for (int i = 0; i < 3; i++) {
            nombre.append(numeros.charAt(random.nextInt(numeros.length())));
        }
        // Añadimos un asterisco al final
        nombre.append("*");
        vistaGesto.getNombreCatalago().setText(nombre.toString());
    }

    @Override
    public void actionPerformed(ActionEvent e) {
        if (e.getSource() == vistaGesto.getBtMostrar()) {
            int numero = (int) vistaGesto.getNumeroProcesos().getValue();
            if (vistaGesto.getFiltroCpu().isSelected()) {
                gestorproceso.llenarTablaPorCPU(tabmode, numero);
            } else if (vistaGesto.getFiltroMemoria().isSelected()) {
                gestorproceso.llenarTablaPorMemoria(tabmode, numero);
            }
        } else if (e.getSource() == vistaGesto.getBtGuardar()) {
            String catalogo = vistaGesto.getNombreCatalago().getText();
            String numeroC = vistaGesto.getNumeroCategoria().getText();
            int numero = (int) vistaGesto.getNumeroProcesos().getValue();

            if (!"".equals(catalogo) && !"".equals(numeroC)) {
                gestorproceso.insertarProcesosDesdeTabla(tabmode, catalogo, numeroC);

                //cargar datos
                generarNumeroCategoria();
                generarNombreCatalogo();
            }
        }
    }
}
