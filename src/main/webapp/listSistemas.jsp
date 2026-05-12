<%@page import="java.util.ArrayList"%>
<%@page import="Modelo.*"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Instalaciones Solares | SolarAndes Nariño</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        body { background-color: #f0f4f8; }
        .page-header {
            background: linear-gradient(90deg, #203a43, #2c5364);
            color: #fff;
            border-radius: 16px;
            padding: 24px 32px;
            margin-bottom: 24px;
        }
        .badge-activo          { background-color: #198754; }
        .badge-mantenimiento   { background-color: #fd7e14; }
        .badge-inactivo        { background-color: #dc3545; }
        .table th { background-color: #2c5364; color: #fff; }
        .img-solar { width: 70px; height: 55px; object-fit: cover; border-radius: 6px; }
        .img-solar-err { background:#eee; display:flex; align-items:center;
                         justify-content:center; width:70px; height:55px;
                         border-radius:6px; font-size:1.5rem; color:#aaa; }
    </style>
</head>
<body>
<div class="container-fluid py-4 px-4">

    <!-- Encabezado -->
    <div class="page-header d-flex flex-wrap align-items-center justify-content-between gap-3">
        <div>
            <h3 class="mb-0"><i class="bi bi-sun me-2"></i>Instalaciones Solares Rurales</h3>
            <small class="opacity-75">SolarAndes Nariño · Nariño, Colombia</small>
        </div>
        <div class="d-flex gap-2">
            <a href="index.jsp" class="btn btn-outline-light btn-sm">
                <i class="bi bi-house"></i> Inicio
            </a>
            <a href="adminSistemas.jsp" class="btn btn-warning btn-sm">
                <i class="bi bi-plus-circle me-1"></i>Registrar Sistema
            </a>
        </div>
    </div>

    <%-- Alertas de acciones previas --%>
    <% String suc = request.getParameter("success"); %>
    <% if ("editado".equals(suc)) { %>
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        <i class="bi bi-check-circle-fill me-1"></i> Sistema actualizado correctamente.
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    <% } else if ("eliminado".equals(suc)) { %>
    <div class="alert alert-warning alert-dismissible fade show" role="alert">
        <i class="bi bi-trash-fill me-1"></i> Sistema eliminado del archivo.
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    <% } %>

    <%-- Carga de datos --%>
    <%
        GestionarSistemas gestor = new GestionarSistemas(
            application.getRealPath("/data/sistemas.txt"));
        ArrayList<SistemaSolar> lista = gestor.getSistemas();

        // Filtros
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

    <!-- Barra de búsqueda y filtros -->
    <form method="get" action="listSistemas.jsp" class="row g-2 mb-3">
        <div class="col-sm-4">
            <div class="input-group">
                <span class="input-group-text"><i class="bi bi-search"></i></span>
                <input type="text" name="codigo" class="form-control"
                       placeholder="Buscar por ID…"
                       value="<%= filtroCodigo != null ? filtroCodigo : "" %>">
            </div>
        </div>
        <div class="col-sm-3">
            <select name="zona" class="form-select">
                <option value="Todas">Todas las zonas</option>
                <% for (String z : new String[]{"Tumaco","Pasto","Ipiales","Samaniego",
                         "Barbacoas","La Unión","Cumbal","Ricaurte","Otra"}) { %>
                <option value="<%= z %>"
                    <%= z.equals(filtroZona) ? "selected" : "" %>><%= z %></option>
                <% } %>
            </select>
        </div>
        <div class="col-auto d-flex gap-2">
            <button class="btn btn-primary" type="submit">
                <i class="bi bi-funnel me-1"></i>Filtrar
            </button>
            <a href="listSistemas.jsp" class="btn btn-outline-secondary">
                <i class="bi bi-x-circle me-1"></i>Limpiar
            </a>
        </div>
        <!-- Resumen -->
        <div class="col-sm-auto ms-auto d-flex gap-2 align-items-center">
            <span class="badge bg-success fs-6"><%= activos %> activos</span>
            <span class="badge bg-secondary fs-6"><%= String.format("%.2f", totalKW) %> KW</span>
            <span class="badge bg-dark fs-6"><%= lista.size() %> registros</span>
        </div>
    </form>

    <!-- Tabla principal -->
    <div class="table-responsive">
        <table class="table table-bordered table-hover align-middle">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Zona</th>
                    <th>Comunidad</th>
                    <th>Cap. (KW)</th>
                    <th>Estado</th>
                    <th>Instalación</th>
                    <th>Imagen</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
            <% if (lista.isEmpty()) { %>
                <tr>
                    <td colspan="8" class="text-center text-muted py-4">
                        <i class="bi bi-inbox fs-2 d-block mb-2"></i>
                        No hay sistemas registrados aún.
                        <a href="adminSistemas.jsp">Registrar el primero</a>
                    </td>
                </tr>
            <% } else {
                for (SistemaSolar s : lista) {
                    String badgeClass = "activo".equals(s.getEstado().toLowerCase()) ? "badge-activo"
                                      : s.getEstado().toLowerCase().contains("mant") ? "badge-mantenimiento"
                                      : "badge-inactivo";
            %>
                <tr>
                    <td><code><%= s.getId() %></code></td>
                    <td><%= s.getZona() %></td>
                    <td><%= s.getComunidad() %></td>
                    <td class="text-center"><strong><%= s.getCapacidadKW() %></strong></td>
                    <td class="text-center">
                        <span class="badge <%= badgeClass %>"><%= s.getEstado() %></span>
                    </td>
                    <td><%= s.getFechaInstalacion() %></td>
                    <td>
                        <img src="<%= s.getImagen() %>"
                             class="img-solar"
                             alt="img sistema"
                             onerror="this.outerHTML='<div class=\'img-solar-err\'>☀️</div>'">
                    </td>
                    <td>
                        <!-- Eliminar -->
                        <form action="sistemas" method="post" style="display:inline;"
                              onsubmit="return confirm('¿Eliminar el sistema <%= s.getId() %>?\nEsta acción no se puede deshacer.')">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="id" value="<%= s.getId() %>">
                            <button class="btn btn-danger btn-sm mb-1">
                                <i class="bi bi-trash"></i>
                            </button>
                        </form>
                        <!-- Editar (abre modal) -->
                        <button class="btn btn-warning btn-sm mb-1"
                                data-bs-toggle="modal"
                                data-bs-target="#editar<%= s.getId().replace("-","_") %>">
                            <i class="bi bi-pencil"></i>
                        </button>

                        <!-- ── Modal de edición ───────────────────────── -->
                        <div class="modal fade" id="editar<%= s.getId().replace("-","_") %>"
                             tabindex="-1" aria-hidden="true">
                            <div class="modal-dialog modal-lg">
                                <div class="modal-content">
                                    <form action="sistemas" method="post" enctype="multipart/form-data">
                                        <div class="modal-header bg-warning">
                                            <h5 class="modal-title">
                                                <i class="bi bi-pencil-square me-1"></i>
                                                Editar Sistema: <code><%= s.getId() %></code>
                                            </h5>
                                            <button type="button" class="btn-close"
                                                    data-bs-dismiss="modal"></button>
                                        </div>
                                        <div class="modal-body">
                                            <input type="hidden" name="accion" value="editar">
                                            <input type="hidden" name="id" value="<%= s.getId() %>">

                                            <div class="row g-3">
                                                <div class="col-md-6">
                                                    <label class="form-label fw-bold">Zona</label>
                                                    <select name="zona" class="form-select">
                                                        <% for (String z : new String[]{"Tumaco","Pasto","Ipiales",
                                                               "Samaniego","Barbacoas","La Unión","Cumbal","Ricaurte","Otra"}) { %>
                                                        <option value="<%= z %>"
                                                            <%= z.equals(s.getZona()) ? "selected" : "" %>><%= z %></option>
                                                        <% } %>
                                                    </select>
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label fw-bold">Estado</label>
                                                    <select name="estado" class="form-select">
                                                        <% for (String e : new String[]{"Activo","En mantenimiento","Inactivo"}) { %>
                                                        <option value="<%= e %>"
                                                            <%= e.equals(s.getEstado()) ? "selected" : "" %>><%= e %></option>
                                                        <% } %>
                                                    </select>
                                                </div>
                                                <div class="col-12">
                                                    <label class="form-label fw-bold">Comunidad</label>
                                                    <input class="form-control" name="comunidad"
                                                           value="<%= s.getComunidad() %>" required>
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label fw-bold">Capacidad (KW)</label>
                                                    <input type="number" step="0.01" min="0.01"
                                                           class="form-control" name="capacidadKW"
                                                           value="<%= s.getCapacidadKW() %>" required>
                                                </div>
                                                <div class="col-md-6">
                                                    <label class="form-label fw-bold">Fecha Instalación</label>
                                                    <input type="date" class="form-control"
                                                           name="fechaInstalacion"
                                                           value="<%= s.getFechaInstalacion() %>" required>
                                                </div>
                                                <div class="col-12">
                                                    <label class="form-label fw-bold">Nueva Imagen (opcional)</label>
                                                    <input type="file" class="form-control"
                                                           name="imagen" accept="image/*">
                                                    <p class="form-text">
                                                        Actual:
                                                        <img src="<%= s.getImagen() %>" width="60"
                                                             style="border-radius:4px; margin-left:8px;"
                                                             onerror="this.style.display='none'">
                                                    </p>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="modal-footer">
                                            <button class="btn btn-primary">
                                                <i class="bi bi-floppy me-1"></i>Guardar cambios
                                            </button>
                                            <button type="button" class="btn btn-secondary"
                                                    data-bs-dismiss="modal">Cancelar</button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                        <!-- ── Fin modal ────────────────────────────── -->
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
