package Modelo;


public class SistemaSolar {

    private String id;
    private String zona;
    private String comunidad;
    private double capacidadKW;
    private String estado;
    private String fechaInstalacion;
    private String imagen;

    public SistemaSolar(String id, String zona, String comunidad,
                        double capacidadKW, String estado,
                        String fechaInstalacion, String imagen) {
        this.id               = id;
        this.zona             = zona;
        this.comunidad        = comunidad;
        this.capacidadKW      = capacidadKW;
        this.estado           = estado;
        this.fechaInstalacion = fechaInstalacion;
        this.imagen           = imagen;
    }

    public String getId()               { return id; }
    public String getZona()             { return zona; }
    public String getComunidad()        { return comunidad; }
    public double getCapacidadKW()      { return capacidadKW; }
    public String getEstado()           { return estado; }
    public String getFechaInstalacion() { return fechaInstalacion; }
    public String getImagen()           { return imagen; }

    public void setZona(String zona)               { this.zona = zona; }
    public void setComunidad(String c)             { this.comunidad = c; }
    public void setCapacidadKW(double kw)          { this.capacidadKW = kw; }
    public void setEstado(String estado)           { this.estado = estado; }
    public void setFechaInstalacion(String f)      { this.fechaInstalacion = f; }
    public void setImagen(String imagen)           { this.imagen = imagen; }

    @Override
    public String toString() {
        return id + "|" + zona + "|" + comunidad + "|" +
               capacidadKW + "|" + estado + "|" + fechaInstalacion + "|" + imagen;
    }

    public static SistemaSolar fromLinea(String linea) {
        String[] p = linea.split("\\|");
        if (p.length < 7) return null;
        return new SistemaSolar(p[0].trim(), p[1].trim(), p[2].trim(),
                Double.parseDouble(p[3].trim()), p[4].trim(), p[5].trim(), p[6].trim());
    }
}
