package Modelo;

/**
 * Clase Instalacion
 * Asociación entre Tecnico y SistemaSolar.
 * Representa la orden de instalación realizada por un técnico sobre un sistema.
 * Persistencia: reporte.txt  (separador |)
 * Campos: idInstalacion|idTecnico|idSistema|fecha|observaciones|costo
 */
public class Instalacion {

    private String idInstalacion;
    private String idTecnico;
    private String idSistema;
    private String fecha;
    private String observaciones;
    private double costo;

    // Datos enriquecidos (no se persisten, se cargan en memoria para reportes)
    private transient Tecnico tecnico;
    private transient SistemaSolar sistema;

    public Instalacion(String idInstalacion, String idTecnico, String idSistema,
                       String fecha, String observaciones, double costo) {
        this.idInstalacion = idInstalacion;
        this.idTecnico     = idTecnico;
        this.idSistema     = idSistema;
        this.fecha         = fecha;
        this.observaciones = observaciones;
        this.costo         = costo;
    }

    public String getIdInstalacion() { return idInstalacion; }
    public String getIdTecnico()     { return idTecnico; }
    public String getIdSistema()     { return idSistema; }
    public String getFecha()         { return fecha; }
    public String getObservaciones() { return observaciones; }
    public double getCosto()         { return costo; }
    public Tecnico getTecnico()      { return tecnico; }
    public SistemaSolar getSistema() { return sistema; }

    public void setFecha(String fecha)               { this.fecha = fecha; }
    public void setObservaciones(String obs)         { this.observaciones = obs; }
    public void setCosto(double costo)               { this.costo = costo; }
    public void setTecnico(Tecnico tecnico)          { this.tecnico = tecnico; }
    public void setSistema(SistemaSolar sistema)     { this.sistema = sistema; }

    @Override
    public String toString() {
        return idInstalacion + "|" + idTecnico + "|" + idSistema + "|" +
               fecha + "|" + observaciones + "|" + costo;
    }

    public static Instalacion fromLinea(String linea) {
        String[] p = linea.split("\\|");
        if (p.length < 6) return null;
        return new Instalacion(p[0].trim(), p[1].trim(), p[2].trim(),
                p[3].trim(), p[4].trim(), Double.parseDouble(p[5].trim()));
    }
}
