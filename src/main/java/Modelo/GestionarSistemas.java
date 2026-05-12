package Modelo;

import java.io.*;
import java.util.ArrayList;


public class GestionarSistemas {

    private final String rutaArchivo;

    public GestionarSistemas(String rutaArchivo) {
        this.rutaArchivo = rutaArchivo;
        File f = new File(rutaArchivo);
        if (!f.exists()) {
            try { f.getParentFile().mkdirs(); f.createNewFile(); }
            catch (IOException e) { e.printStackTrace(); }
        }
    }

    
    public ArrayList<SistemaSolar> getSistemas() {
        ArrayList<SistemaSolar> lista = new ArrayList<>();
        File archivo = null; FileReader reader = null; BufferedReader buffer = null;
        try {
            archivo = new File(rutaArchivo);
            reader  = new FileReader(archivo);
            buffer  = new BufferedReader(reader);
            String linea;
            while ((linea = buffer.readLine()) != null) {
                if (!linea.trim().isEmpty()) {
                    SistemaSolar s = SistemaSolar.fromLinea(linea);
                    if (s != null) lista.add(s);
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

    
    private void guardarTodo(ArrayList<SistemaSolar> lista) {
        File archivo = null; FileWriter fw = null; PrintWriter pw = null;
        try {
            archivo = new File(rutaArchivo);
            fw = new FileWriter(archivo, false);
            pw = new PrintWriter(fw);
            for (SistemaSolar s : lista) pw.println(s.toString());
        } catch (IOException e) {
            System.err.println("Error escribiendo: " + e.getMessage());
        } finally {
            try { if (pw != null) pw.close(); if (fw != null) fw.close(); }
            catch (IOException e2) { e2.printStackTrace(); }
        }
    }


    public void agregar(SistemaSolar s) {
        File archivo = null; FileWriter fw = null; PrintWriter pw = null;
        try {
            archivo = new File(rutaArchivo);
            fw = new FileWriter(archivo, true);
            pw = new PrintWriter(fw);
            pw.println(s.toString());
        } catch (IOException e) {
            System.err.println("Error agregando: " + e.getMessage());
        } finally {
            try { if (pw != null) pw.close(); if (fw != null) fw.close(); }
            catch (IOException e2) { e2.printStackTrace(); }
        }
    }

    public SistemaSolar buscar(String id) {
        for (SistemaSolar s : getSistemas())
            if (s.getId().equalsIgnoreCase(id)) return s;
        return null;
    }

    public ArrayList<SistemaSolar> buscarPorZona(String zona) {
        ArrayList<SistemaSolar> res = new ArrayList<>();
        for (SistemaSolar s : getSistemas())
            if (s.getZona().toLowerCase().contains(zona.toLowerCase())) res.add(s);
        return res;
    }

    public void actualizar(SistemaSolar actualizado) {
        ArrayList<SistemaSolar> lista = getSistemas();
        for (int i = 0; i < lista.size(); i++)
            if (lista.get(i).getId().equalsIgnoreCase(actualizado.getId())) {
                lista.set(i, actualizado); break;
            }
        guardarTodo(lista);
    }

 
    public void eliminar(String id) {
        ArrayList<SistemaSolar> lista = getSistemas();
        lista.removeIf(s -> s.getId().equalsIgnoreCase(id));
        guardarTodo(lista);
    }
}
