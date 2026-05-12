package Modelo;

/**
 * Clase Tecnico
 * Representa un técnico instalador de sistemas solares.
 * Persistencia: usuarios.txt  (separador |)
 * Campos: id|nombre|apellido|especialidad|telefono|email|password
 */
public class Tecnico {

    private String id;
    private String nombre;
    private String apellido;
    private String especialidad;
    private String telefono;
    private String email;
    private String password;

    public Tecnico(String id, String nombre, String apellido,
                   String especialidad, String telefono,
                   String email, String password) {
        this.id           = id;
        this.nombre       = nombre;
        this.apellido     = apellido;
        this.especialidad = especialidad;
        this.telefono     = telefono;
        this.email        = email;
        this.password     = password;
    }

    public String getId()           { return id; }
    public String getNombre()       { return nombre; }
    public String getApellido()     { return apellido; }
    public String getEspecialidad() { return especialidad; }
    public String getTelefono()     { return telefono; }
    public String getEmail()        { return email; }
    public String getPassword()     { return password; }

    public void setNombre(String nombre)           { this.nombre = nombre; }
    public void setApellido(String apellido)       { this.apellido = apellido; }
    public void setEspecialidad(String e)          { this.especialidad = e; }
    public void setTelefono(String telefono)       { this.telefono = telefono; }
    public void setEmail(String email)             { this.email = email; }
    public void setPassword(String password)       { this.password = password; }

    public String getNombreCompleto() { return nombre + " " + apellido; }

    @Override
    public String toString() {
        return id + "|" + nombre + "|" + apellido + "|" +
               especialidad + "|" + telefono + "|" + email + "|" + password;
    }

    public static Tecnico fromLinea(String linea) {
        String[] p = linea.split("\\|");
        if (p.length < 7) return null;
        return new Tecnico(p[0].trim(), p[1].trim(), p[2].trim(),
                p[3].trim(), p[4].trim(), p[5].trim(), p[6].trim());
    }
}
