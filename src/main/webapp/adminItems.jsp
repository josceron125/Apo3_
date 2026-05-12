<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="Modelo.*, java.util.ArrayList" %>
<%
    Tecnico tecnicoSesion = (Tecnico) session.getAttribute("tecnicoLogueado");
    if (tecnicoSesion == null) { response.sendRedirect("login.jsp"); return; }
    GestionarSistemas gestor = new GestionarSistemas(application.getRealPath("/data/sistemas.txt"));
    ArrayList<SistemaSolar> lista = gestor.getSistemas();
    String filtroCodigo = request.getParameter("codigo");
    String filtroZona   = request.getParameter("zona");
    if (filtroCodigo != null && !filtroCodigo.trim().isEmpty()) {
        final String fc = filtroCodigo.trim().toLowerCase();
        lista.removeIf(s -> !s.getId().toLowerCase().contains(fc));
    }
    if (filtroZona != null && !filtroZona.trim().isEmpty() && !"Todas".equals(filtroZona)) {
        final String fz = filtroZona;
        lista.removeIf(s -> !s.getZona().equals(fz));
    }
    long activos = lista.stream().filter(s -> "Activo".equals(s.getEstado())).count();
    double totalKW = lista.stream().mapToDouble(SistemaSolar::getCapacidadKW).sum();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sistemas Solares | SolarAndes Nariño</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        body { background:#f0f4f8; }
        .topbar { background:linear-gradient(90deg,#0f2027,#2c5364); color:#fff; padding:14px 28px; }
        .page-header { background:linear-gradient(90deg,#e65100,#f57c00); color:#fff;
                       border-radius:16px; padding:22px 30px; margin-bottom:24px; }
        .table th { background:#e65100; color:#fff; }
        .badge-activo { background:#198754; } .badge-mantenimiento { background:#fd7e14; } .badge-inactivo { background:#dc3545; }
        .img-solar { width:70px; height:55px; object-fit:cover; border-radius:6px; }
    </style>
</head>
<body>
<div class="topbar d-flex justify-content-between align-items-center">
    <div><i class="bi bi-sun-fill text-warning me-2"></i><strong>SolarAndes Nariño</strong></div>
    <div class="d-flex gap-2">
        <a href="index.jsp" class="btn btn-sm btn-outline-light"><i class="bi bi-house"></i> Inicio</a>
        <a href="registroItems.jsp" class="btn btn-sm btn-warning"><i class="bi bi-plus-circle me-1"></i>Nuevo Sistema</a>
        <a href="logout" class="btn btn-sm btn-outline-light"><i class="bi bi-box-arrow-right"></i></a>
    </div>
</div>

<div class="container-fluid py-4 px-4">
    <div class="page-header d-flex justify-content-between align-items-center flex-wrap gap-2">
        <div>
            <h4 class="mb-0"><i class="bi bi-sun me-2"></i>Sistemas Solares Rurales</h4>
            <small class="opacity-75">Instalaciones fotovoltaicas en Nariño</small>
        </div>
        <div class="d-flex gap-2">
            <span class="badge bg-light text-success fs-6"><%= activos %> activos</span>
            <span class="badge bg-light text-dark fs-6"><%= String.format("%.1f",totalKW) %> KW</span>
            <span class="badge bg-light text-dark fs-6"><%= lista.size() %> registros</span>
        </div>
    </div>

    <% String suc = request.getParameter("success"); %>
    <% if ("editado".equals(suc)) { %><div class="alert alert-success alert-dismissible fade show"><i class="bi bi-check-circle-fill me-1"></i>Sistema actualizado.<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div><% } %>
    <% if ("eliminado".equals(suc)) { %><div class="alert alert-warning alert-dismissible fade show"><i class="bi bi-trash-fill me-1"></i>Sistema eliminado.<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div><% } %>

    <form method="get" class="row g-2 mb-3">
        <div class="col-sm-3">
            <div class="input-group">
                <span class="input-group-text"><i class="bi bi-search"></i></span>
                <input type="text" name="codigo" class="form-control" placeholder="Buscar por ID…"
                       value="<%= filtroCodigo != null ? filtroCodigo : "" %>">
            </div>
        </div>
        <div class="col-sm-3">
            <select name="zona" class="form-select">
                <option value="Todas">Todas las zonas</option>
                <% for (String z : new String[]{"Tumaco","Pasto","Ipiales","Samaniego","Barbacoas","La Unión","Cumbal","Ricaurte","Otra"}) { %>
                <option value="<%= z %>" <%= z.equals(filtroZona) ? "selected" : "" %>><%= z %></option>
                <% } %>
            </select>
        </div>
        <div class="col-auto d-flex gap-2">
            <button class="btn btn-warning" type="submit"><i class="bi bi-funnel me-1"></i>Filtrar</button>
            <a href="adminItems.jsp" class="btn btn-outline-secondary"><i class="bi bi-x-circle me-1"></i>Limpiar</a>
        </div>
    </form>

    <div class="table-responsive">
        <table class="table table-bordered table-hover align-middle">
            <thead>
                <tr><th>ID</th><th>Zona</th><th>Comunidad</th><th>KW</th><th>Estado</th><th>Instalación</th><th>Imagen</th><th>Acciones</th></tr>
            </thead>
            <tbody>
            <% if (lista.isEmpty()) { %>
                <tr><td colspan="8" class="text-center text-muted py-4"><i class="bi bi-inbox fs-2 d-block mb-2"></i>No hay sistemas. <a href="registroItems.jsp">Registrar uno</a></td></tr>
            <% } else { for (SistemaSolar s : lista) {
                String bc = "Activo".equals(s.getEstado()) ? "badge-activo" : s.getEstado().contains("mant") ? "badge-mantenimiento" : "badge-inactivo"; %>
                <tr>
                    <td><code><%= s.getId() %></code></td>
                    <td><%= s.getZona() %></td>
                    <td><%= s.getComunidad() %></td>
                    <td class="text-center"><strong><%= s.getCapacidadKW() %></strong></td>
                    <td class="text-center"><span class="badge <%= bc %>"><%= s.getEstado() %></span></td>
                    <td><%= s.getFechaInstalacion() %></td>
                    <td><img src="<%= s.getImagen() %>" class="img-solar" alt="img"
                             onerror="this.outerHTML='<div style=\'width:70px;height:55px;background:#eee;border-radius:6px;display:flex;align-items:center;justify-content:center;font-size:1.5rem\'>☀️</div>'"></td>
                    <td>
                        <form action="sistemas" method="post" style="display:inline;"
                              onsubmit="return confirm('¿Eliminar <%= s.getId() %>?')">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="id" value="<%= s.getId() %>">
                            <button class="btn btn-danger btn-sm mb-1"><i class="bi bi-trash"></i></button>
                        </form>
                        <button class="btn btn-warning btn-sm mb-1"
                                data-bs-toggle="modal" data-bs-target="#editSis<%= s.getId().replace("-","_") %>">
                            <i class="bi bi-pencil"></i>
                        </button>

                        <div class="modal fade" id="editSis<%= s.getId().replace("-","_") %>" tabindex="-1" aria-hidden="true">
                            <div class="modal-dialog modal-lg">
                                <div class="modal-content">
                                    <form action="sistemas" method="post" enctype="multipart/form-data">
                                        <div class="modal-header bg-warning">
                                            <h5 class="modal-title"><i class="bi bi-pencil-square me-1"></i>Editar: <code><%= s.getId() %></code></h5>
                                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                        </div>
                                        <div class="modal-body">
                                            <input type="hidden" name="accion" value="editar">
                                            <input type="hidden" name="id" value="<%= s.getId() %>">
                                            <div class="row g-3">
                                                <div class="col-md-6">
                                                    <label class="form-label fw-bold">Zona</label>
                                                    <select name="zona" class="form-select">
                                                        <% for (String z : new String[]{"Tumaco","Pasto","Ipiales","Samaniego","Barbacoas","La Unión","Cumbal","Ricaurte","Otra"}) { %>
                                                        <option value="<%= z %>" <%= z.equals(s.getZona()) ? "selected" : "" %>><%= z %></option>
                                                        <% } %>
                                                    </select>
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label fw-bold">Estado</label>
                                                    <select name="estado" class="form-select">
                                                        <% for (String e : new String[]{"Activo","En mantenimiento","Inactivo"}) { %>
                                                        <option value="<%= e %>" <%= e.equals(s.getEstado()) ? "selected" : "" %>><%= e %></option>
                                                        <% } %>
                                                    </select>
                                                </div>
                                                <div class="col-12">
                                                    <label class="form-label fw-bold">Comunidad</label>
                                                    <input class="form-control" name="comunidad" value="<%= s.getComunidad() %>" required>
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label fw-bold">Capacidad (KW)</label>
                                                    <input type="number" step="0.01" class="form-control" name="capacidadKW" value="<%= s.getCapacidadKW() %>" required>
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label fw-bold">Fecha Instalación</label>
                                                    <input type="date" class="form-control" name="fechaInstalacion" value="<%= s.getFechaInstalacion() %>" required>
                                                </div>
                                                <div class="col-12">
                                                    <label class="form-label fw-bold">Nueva imagen (opcional)</label>
                                                    <input type="file" class="form-control" name="imagen" accept="image/*">
                                                    <img src="<%= s.getImagen() %>" width="70" style="border-radius:6px;margin-top:6px;" onerror="this.style.display='none'">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="modal-footer">
                                            <button class="btn btn-primary"><i class="bi bi-floppy me-1"></i>Guardar</button>
                                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </td>
                </tr>
            <% } } %>
            </tbody>
        </table>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
