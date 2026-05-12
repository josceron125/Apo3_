package Modelo;

import java.io.*;
import java.util.ArrayList;

/**
 * GestionarTecnicos
 * CRUD sobre usuarios.txt usando File, FileReader, BufferedReader, FileWriter, PrintWriter.
 */
public class GestionarTecnicos {

    private final String rutaArchivo;

    public GestionarTecnicos(String rutaArchivo) {
        this.rutaArchivo = rutaArchivo;
        File f = new File(rutaArchivo);
        if (!f.exists()) {
            try { f.getParentFile().mkdirs(); f.createNewFile(); }
            catch (IOException e) { e.printStackTrace(); }
        }
    }

    // ── LEER TODOS ──────────────────────────────────────────────────────
    public ArrayList<Tecnico> getTecnicos() {
        ArrayList<Tecnico> lista = new ArrayList<>();
        File archivo = null; FileReader reader = null; BufferedReader buffer = null;
        try {
            archivo = new File(rutaArchivo);
            reader  = new FileReader(archivo);
            buffer  = new BufferedReader(reader);
            String linea;
            while ((linea = buffer.readLine()) != null) {
                if (!linea.trim().isEmpty()) {
                    Tecnico t = Tecnico.fromLinea(linea);
                    if (t != null) lista.add(t);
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

    // ── GUARDAR TODO ─────────────────────────────────────────────────────
    private void guardarTodo(ArrayList<Tecnico> lista) {
        File archivo = null; FileWriter fw = null; PrintWriter pw = null;
        try {
            archivo = new File(rutaArchivo);
            fw = new FileWriter(archivo, false);
            pw = new PrintWriter(fw);
            for (Tecnico t : lista) pw.println(t.toString());
        } catch (IOException e) {
            System.err.println("Error escribiendo: " + e.getMessage());
        } finally {
            try { if (pw != null) pw.close(); if (fw != null) fw.close(); }
            catch (IOException e2) { e2.printStackTrace(); }
        }
    }

    // ── AGREGAR ──────────────────────────────────────────────────────────
    public void agregar(Tecnico t) {
        File archivo = null; FileWriter fw = null; PrintWriter pw = null;
        try {
            archivo = new File(rutaArchivo);
            fw = new FileWriter(archivo, true);
            pw = new PrintWriter(fw);
            pw.println(t.toString());
        } catch (IOException e) {
            System.err.println("Error agregando: " + e.getMessage());
        } finally {
            try { if (pw != null) pw.close(); if (fw != null) fw.close(); }
            catch (IOException e2) { e2.printStackTrace(); }
        }
    }

    // ── BUSCAR POR ID ────────────────────────────────────────────────────
    public Tecnico buscar(String id) {
        for (Tecnico t : getTecnicos())
            if (t.getId().equalsIgnoreCase(id)) return t;
        return null;
    }

    // ── BUSCAR POR EMAIL (para login) ─────────────────────────────────────
    public Tecnico buscarPorEmail(String email) {
        for (Tecnico t : getTecnicos())
            if (t.getEmail().equalsIgnoreCase(email)) return t;
        return null;
    }

    // ── VALIDAR LOGIN ─────────────────────────────────────────────────────
    public Tecnico login(String email, String password) {
        Tecnico t = buscarPorEmail(email);
        if (t != null && t.getPassword().equals(password)) return t;
        return null;
    }

    // ── ACTUALIZAR ────────────────────────────────────────────────────────
    public void actualizar(Tecnico actualizado) {
        ArrayList<Tecnico> lista = getTecnicos();
        for (int i = 0; i < lista.size(); i++)
            if (lista.get(i).getId().equalsIgnoreCase(actualizado.getId())) {
                lista.set(i, actualizado); break;
            }
        guardarTodo(lista);
    }

    // ── ELIMINAR ──────────────────────────────────────────────────────────
    public void eliminar(String id) {
        ArrayList<Tecnico> lista = getTecnicos();
        lista.removeIf(t -> t.getId().equalsIgnoreCase(id));
        guardarTodo(lista);
    }
}
