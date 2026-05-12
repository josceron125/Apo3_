package Modelo;

import java.io.*;
import java.util.ArrayList;

/**
 * GestionarInstalaciones
 * CRUD sobre reporte.txt usando File, FileReader, BufferedReader, FileWriter, PrintWriter.
 */
public class GestionarInstalaciones {

    private final String rutaArchivo;

    public GestionarInstalaciones(String rutaArchivo) {
        this.rutaArchivo = rutaArchivo;
        File f = new File(rutaArchivo);
        if (!f.exists()) {
            try { f.getParentFile().mkdirs(); f.createNewFile(); }
            catch (IOException e) { e.printStackTrace(); }
        }
    }

    public ArrayList<Instalacion> getInstalaciones() {
        ArrayList<Instalacion> lista = new ArrayList<>();
        File archivo = null; FileReader reader = null; BufferedReader buffer = null;
        try {
            archivo = new File(rutaArchivo);
            reader  = new FileReader(archivo);
            buffer  = new BufferedReader(reader);
            String linea;
            while ((linea = buffer.readLine()) != null) {
                if (!linea.trim().isEmpty()) {
                    Instalacion i = Instalacion.fromLinea(linea);
                    if (i != null) lista.add(i);
                }
            }
        } catch (FileNotFoundException e) {
            System.err.println("Archivo no encontrado: " + rutaArchivo);
        } catch (IOException e) {
            System.err.println("Error leyendo: " + e.getMessage());
        } finally {
            try { if (buffer != null) buffer.close(); if (reader != null) reader.close(); }
            catch (IOException e2) { e2.printStackTrace(); }
        }
        return lista;
    }

    private void guardarTodo(ArrayList<Instalacion> lista) {
        File archivo = null; FileWriter fw = null; PrintWriter pw = null;
        try {
            archivo = new File(rutaArchivo);
            fw = new FileWriter(archivo, false);
            pw = new PrintWriter(fw);
            for (Instalacion i : lista) pw.println(i.toString());
        } catch (IOException e) {
            System.err.println("Error escribiendo: " + e.getMessage());
        } finally {
            try { if (pw != null) pw.close(); if (fw != null) fw.close(); }
            catch (IOException e2) { e2.printStackTrace(); }
        }
    }

    public void agregar(Instalacion inst) {
        File archivo = null; FileWriter fw = null; PrintWriter pw = null;
        try {
            archivo = new File(rutaArchivo);
            fw = new FileWriter(archivo, true);
            pw = new PrintWriter(fw);
            pw.println(inst.toString());
        } catch (IOException e) {
            System.err.println("Error agregando: " + e.getMessage());
        } finally {
            try { if (pw != null) pw.close(); if (fw != null) fw.close(); }
            catch (IOException e2) { e2.printStackTrace(); }
        }
    }

    public Instalacion buscar(String id) {
        for (Instalacion i : getInstalaciones())
            if (i.getIdInstalacion().equalsIgnoreCase(id)) return i;
        return null;
    }

    public ArrayList<Instalacion> buscarPorTecnico(String idTecnico) {
        ArrayList<Instalacion> res = new ArrayList<>();
        for (Instalacion i : getInstalaciones())
            if (i.getIdTecnico().equalsIgnoreCase(idTecnico)) res.add(i);
        return res;
    }

    public void actualizar(Instalacion actualizada) {
        ArrayList<Instalacion> lista = getInstalaciones();
        for (int i = 0; i < lista.size(); i++)
            if (lista.get(i).getIdInstalacion().equalsIgnoreCase(actualizada.getIdInstalacion())) {
                lista.set(i, actualizada); break;
            }
        guardarTodo(lista);
    }

    public void eliminar(String id) {
        ArrayList<Instalacion> lista = getInstalaciones();
        lista.removeIf(i -> i.getIdInstalacion().equalsIgnoreCase(id));
        guardarTodo(lista);
    }
}
