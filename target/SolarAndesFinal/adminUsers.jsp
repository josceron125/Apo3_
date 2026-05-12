<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="Modelo.*, java.util.ArrayList" %>
<%
    Tecnico tecnicoSesion = (Tecnico) session.getAttribute("tecnicoLogueado");
    if (tecnicoSesion == null) { response.sendRedirect("login.jsp"); return; }
    GestionarTecnicos gestor = new GestionarTecnicos(application.getRealPath("/data/usuarios.txt"));
    ArrayList<Tecnico> lista = gestor.getTecnicos();
    String filtro = request.getParameter("filtro");
    if (filtro != null && !filtro.trim().isEmpty()) {
        final String f = filtro.trim().toLowerCase();
        lista.removeIf(t -> !t.getId().toLowerCase().contains(f)
                         && !t.getNombre().toLowerCase().contains(f)
                         && !t.getApellido().toLowerCase().contains(f));
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Técnicos | SolarAndes Nariño</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        body { background:#f0f4f8; }
        .topbar { background:linear-gradient(90deg,#0f2027,#2c5364); color:#fff; padding:14px 28px; }
        .page-header { background:linear-gradient(90deg,#1565c0,#1976d2); color:#fff;
                       border-radius:16px; padding:22px 30px; margin-bottom:24px; }
        .table th { background:#1565c0; color:#fff; }
    </style>
</head>
<body>
<div class="topbar d-flex justify-content-between align-items-center">
    <div><i class="bi bi-sun-fill text-warning me-2"></i><strong>SolarAndes Nariño</strong></div>
    <div class="d-flex gap-2">
        <a href="index.jsp" class="btn btn-sm btn-outline-light"><i class="bi bi-house"></i> Inicio</a>
        <a href="registroUsers.jsp" class="btn btn-sm btn-warning"><i class="bi bi-plus-circle me-1"></i>Nuevo Técnico</a>
        <a href="logout" class="btn btn-sm btn-outline-light"><i class="bi bi-box-arrow-right"></i></a>
    </div>
</div>

<div class="container-fluid py-4 px-4">
    <div class="page-header d-flex justify-content-between align-items-center">
        <div>
            <h4 class="mb-0"><i class="bi bi-people-fill me-2"></i>Técnicos Instaladores</h4>
            <small class="opacity-75">Gestión de usuarios del sistema</small>
        </div>
        <span class="badge bg-light text-dark fs-6"><%= lista.size() %> registros</span>
    </div>

    <% String suc = request.getParameter("success"); %>
    <% if ("editado".equals(suc)) { %><div class="alert alert-success alert-dismissible fade show"><i class="bi bi-check-circle-fill me-1"></i>Técnico actualizado.<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div><% } %>
    <% if ("eliminado".equals(suc)) { %><div class="alert alert-warning alert-dismissible fade show"><i class="bi bi-trash-fill me-1"></i>Técnico eliminado.<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div><% } %>

    <!-- Filtro -->
    <form method="get" class="row g-2 mb-3">
        <div class="col-sm-4">
            <div class="input-group">
                <span class="input-group-text"><i class="bi bi-search"></i></span>
                <input type="text" name="filtro" class="form-control" placeholder="Buscar por ID, nombre o apellido…"
                       value="<%= filtro != null ? filtro : "" %>">
            </div>
        </div>
        <div class="col-auto d-flex gap-2">
            <button class="btn btn-primary" type="submit"><i class="bi bi-funnel me-1"></i>Filtrar</button>
            <a href="adminUsers.jsp" class="btn btn-outline-secondary"><i class="bi bi-x-circle me-1"></i>Limpiar</a>
        </div>
    </form>

    <div class="table-responsive">
        <table class="table table-bordered table-hover align-middle">
            <thead>
                <tr><th>ID</th><th>Nombre completo</th><th>Especialidad</th><th>Teléfono</th><th>Email</th><th>Acciones</th></tr>
            </thead>
            <tbody>
            <% if (lista.isEmpty()) { %>
                <tr><td colspan="6" class="text-center text-muted py-4"><i class="bi bi-inbox fs-2 d-block mb-2"></i>No hay técnicos registrados. <a href="registroUsers.jsp">Registrar el primero</a></td></tr>
            <% } else { for (Tecnico t : lista) { %>
                <tr>
                    <td><code><%= t.getId() %></code></td>
                    <td><%= t.getNombreCompleto() %></td>
                    <td><%= t.getEspecialidad() %></td>
                    <td><%= t.getTelefono() %></td>
                    <td><%= t.getEmail() %></td>
                    <td>
                        <form action="tecnicos" method="post" style="display:inline;"
                              onsubmit="return confirm('¿Eliminar a <%= t.getNombreCompleto() %>?')">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="id" value="<%= t.getId() %>">
                            <button class="btn btn-danger btn-sm mb-1"><i class="bi bi-trash"></i></button>
                        </form>
                        <button class="btn btn-warning btn-sm mb-1"
                                data-bs-toggle="modal"
                                data-bs-target="#editar<%= t.getId().replace("-","_") %>">
                            <i class="bi bi-pencil"></i>
                        </button>

                        <!-- Modal editar -->
                        <div class="modal fade" id="editar<%= t.getId().replace("-","_") %>" tabindex="-1" aria-hidden="true">
                            <div class="modal-dialog">
                                <div class="modal-content">
                                    <form action="tecnicos" method="post">
                                        <div class="modal-header bg-warning">
                                            <h5 class="modal-title"><i class="bi bi-pencil-square me-1"></i>Editar: <code><%= t.getId() %></code></h5>
                                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                        </div>
                                        <div class="modal-body">
                                            <input type="hidden" name="accion" value="editar">
                                            <input type="hidden" name="id" value="<%= t.getId() %>">
                                            <div class="row g-3">
                                                <div class="col-6">
                                                    <label class="form-label fw-bold">Nombre</label>
                                                    <input class="form-control" name="nombre" value="<%= t.getNombre() %>" required>
                                                </div>
                                                <div class="col-6">
                                                    <label class="form-label fw-bold">Apellido</label>
                                                    <input class="form-control" name="apellido" value="<%= t.getApellido() %>" required>
                                                </div>
                                                <div class="col-12">
                                                    <label class="form-label fw-bold">Especialidad</label>
                                                    <select name="especialidad" class="form-select">
                                                        <% for (String esp : new String[]{"Instalación fotovoltaica","Mantenimiento eléctrico","Ingeniería solar","Supervisión técnica","Otra"}) { %>
                                                        <option value="<%= esp %>" <%= esp.equals(t.getEspecialidad()) ? "selected" : "" %>><%= esp %></option>
                                                        <% } %>
                                                    </select>
                                                </div>
                                                <div class="col-6">
                                                    <label class="form-label fw-bold">Teléfono</label>
                                                    <input class="form-control" name="telefono" value="<%= t.getTelefono() %>" required>
                                                </div>
                                                <div class="col-6">
                                                    <label class="form-label fw-bold">Email</label>
                                                    <input type="email" class="form-control" name="email" value="<%= t.getEmail() %>" required>
                                                </div>
                                                <div class="col-12">
                                                    <label class="form-label fw-bold">Nueva contraseña <small class="text-muted fw-normal">(dejar vacío para no cambiar)</small></label>
                                                    <input type="password" class="form-control" name="password" placeholder="••••••••">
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
