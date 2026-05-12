<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="Modelo.*, java.util.ArrayList" %>
<%
    Tecnico tecnicoSesion = (Tecnico) session.getAttribute("tecnicoLogueado");
    if (tecnicoSesion == null) { response.sendRedirect("login.jsp"); return; }

    GestionarTecnicos gt = new GestionarTecnicos(application.getRealPath("/data/usuarios.txt"));
    GestionarSistemas gs = new GestionarSistemas(application.getRealPath("/data/sistemas.txt"));
    GestionarInstalaciones gi = new GestionarInstalaciones(application.getRealPath("/data/reporte.txt"));

    ArrayList<Tecnico> tecnicos       = gt.getTecnicos();
    ArrayList<SistemaSolar> sistemas  = gs.getSistemas();
    ArrayList<Instalacion> reporte    = gi.getInstalaciones();

    // Enriquecer con objetos
    for (Instalacion inst : reporte) {
        inst.setTecnico(gt.buscar(inst.getIdTecnico()));
        inst.setSistema(gs.buscar(inst.getIdSistema()));
    }
    double totalCosto = reporte.stream().mapToDouble(Instalacion::getCosto).sum();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Instalaciones | SolarAndes Nariño</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        body { background:#f0f4f8; }
        .topbar { background:linear-gradient(90deg,#0f2027,#2c5364); color:#fff; padding:14px 28px; }
        .page-header { background:linear-gradient(90deg,#6a1b9a,#8e24aa); color:#fff;
                       border-radius:16px; padding:22px 30px; margin-bottom:24px; }
        .card-form { border:none; border-radius:16px; box-shadow:0 4px 24px rgba(0,0,0,0.10); }
        .header-form { background:linear-gradient(90deg,#6a1b9a,#8e24aa); color:#fff;
                       border-radius:16px 16px 0 0; padding:22px 30px; }
        label { font-weight:600; color:#6a1b9a; }
        .table th { background:#6a1b9a; color:#fff; }
    </style>
</head>
<body>
<div class="topbar d-flex justify-content-between align-items-center">
    <div><i class="bi bi-sun-fill text-warning me-2"></i><strong>SolarAndes Nariño</strong></div>
    <div class="d-flex gap-2">
        <a href="index.jsp" class="btn btn-sm btn-outline-light"><i class="bi bi-house"></i> Inicio</a>
        <a href="logout" class="btn btn-sm btn-outline-light"><i class="bi bi-box-arrow-right"></i></a>
    </div>
</div>

<div class="container-fluid py-4 px-4">

    <% String suc = request.getParameter("success"); %>
    <% if ("true".equals(suc)) { %><div class="alert alert-success alert-dismissible fade show"><i class="bi bi-check-circle-fill me-1"></i>Instalación registrada y guardada en reporte.txt.<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div><% } %>
    <% if ("eliminado".equals(suc)) { %><div class="alert alert-warning alert-dismissible fade show"><i class="bi bi-trash-fill me-1"></i>Instalación eliminada.<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div><% } %>
    <% if ("duplicado".equals(request.getParameter("error"))) { %><div class="alert alert-danger alert-dismissible fade show"><i class="bi bi-exclamation-triangle-fill me-1"></i>El ID de instalación ya existe.<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div><% } %>

    <div class="row g-4">
        <!-- Formulario nuevo registro -->
        <div class="col-lg-5">
            <div class="card card-form">
                <div class="header-form">
                    <h5 class="mb-0"><i class="bi bi-file-earmark-plus me-2"></i>Nueva Instalación</h5>
                    <small class="opacity-75">Asocia un técnico con un sistema solar</small>
                </div>
                <div class="card-body p-4">
                    <form action="instalaciones" method="post">
                        <input type="hidden" name="accion" value="crear">
                        <div class="mb-3">
                            <label>ID Instalación *</label>
                            <input type="text" name="idInstalacion" class="form-control"
                                   placeholder="Ej: INST-001" required pattern="[A-Za-z0-9\-]+">
                        </div>
                        <div class="mb-3">
                            <label>Técnico Responsable *</label>
                            <select name="idTecnico" class="form-select" required>
                                <option value="" disabled selected>Seleccione técnico…</option>
                                <% for (Tecnico t : tecnicos) { %>
                                <option value="<%= t.getId() %>"><%= t.getId() %> – <%= t.getNombreCompleto() %></option>
                                <% } %>
                            </select>
                            <% if (tecnicos.isEmpty()) { %><div class="form-text text-danger">No hay técnicos. <a href="registroUsers.jsp">Registrar uno</a></div><% } %>
                        </div>
                        <div class="mb-3">
                            <label>Sistema Solar *</label>
                            <select name="idSistema" class="form-select" required>
                                <option value="" disabled selected>Seleccione sistema…</option>
                                <% for (SistemaSolar s : sistemas) { %>
                                <option value="<%= s.getId() %>"><%= s.getId() %> – <%= s.getComunidad() %> (<%= s.getZona() %>)</option>
                                <% } %>
                            </select>
                            <% if (sistemas.isEmpty()) { %><div class="form-text text-danger">No hay sistemas. <a href="registroItems.jsp">Registrar uno</a></div><% } %>
                        </div>
                        <div class="mb-3">
                            <label>Fecha de Instalación *</label>
                            <input type="date" name="fecha" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label>Costo (COP) *</label>
                            <div class="input-group">
                                <span class="input-group-text">$</span>
                                <input type="number" name="costo" class="form-control"
                                       step="0.01" min="0" placeholder="Ej: 4500000" required>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label>Observaciones</label>
                            <textarea name="observaciones" class="form-control" rows="3"
                                      placeholder="Descripción del trabajo realizado…"></textarea>
                        </div>
                        <button type="submit" class="btn btn-purple w-100"
                                style="background:#8e24aa;color:#fff;border:none;">
                            <i class="bi bi-floppy me-1"></i>Guardar en reporte.txt
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Reporte de instalaciones -->
        <div class="col-lg-7">
            <div class="page-header d-flex justify-content-between align-items-center">
                <div>
                    <h5 class="mb-0"><i class="bi bi-file-earmark-text me-2"></i>Reporte de Instalaciones</h5>
                    <small class="opacity-75">Historial guardado en reporte.txt</small>
                </div>
                <div class="d-flex gap-2">
                    <span class="badge bg-light text-dark fs-6"><%= reporte.size() %> registros</span>
                    <span class="badge bg-light text-success fs-6">$ <%= String.format("%,.0f", totalCosto) %></span>
                </div>
            </div>

            <% if (reporte.isEmpty()) { %>
            <div class="text-center text-muted py-5">
                <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                No hay instalaciones registradas aún.
            </div>
            <% } else { %>
            <div class="table-responsive">
                <table class="table table-bordered table-hover align-middle">
                    <thead>
                        <tr><th>ID</th><th>Técnico</th><th>Sistema</th><th>Zona</th><th>Fecha</th><th>Costo</th><th></th></tr>
                    </thead>
                    <tbody>
                    <% for (Instalacion inst : reporte) {
                        String nomTec = inst.getTecnico() != null ? inst.getTecnico().getNombreCompleto() : inst.getIdTecnico();
                        String nomSis = inst.getSistema() != null ? inst.getSistema().getComunidad() : inst.getIdSistema();
                        String zona   = inst.getSistema() != null ? inst.getSistema().getZona() : "-";
                    %>
                    <tr>
                        <td><code><%= inst.getIdInstalacion() %></code></td>
                        <td><small><%= nomTec %></small></td>
                        <td><small><%= nomSis %></small></td>
                        <td><small><%= zona %></small></td>
                        <td><small><%= inst.getFecha() %></small></td>
                        <td><small>$ <%= String.format("%,.0f", inst.getCosto()) %></small></td>
                        <td>
                            <form action="instalaciones" method="post"
                                  onsubmit="return confirm('¿Eliminar instalación <%= inst.getIdInstalacion() %>?')">
                                <input type="hidden" name="accion" value="eliminar">
                                <input type="hidden" name="idInstalacion" value="<%= inst.getIdInstalacion() %>">
                                <button class="btn btn-danger btn-sm"><i class="bi bi-trash"></i></button>
                            </form>
                        </td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
            <% } %>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
