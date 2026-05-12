<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="Modelo.*" %>
<%
    Tecnico tecnico = (Tecnico) session.getAttribute("tecnicoLogueado");
    if (tecnico == null) { response.sendRedirect("login.jsp"); return; }
    GestionarSistemas gs = new GestionarSistemas(application.getRealPath("/data/sistemas.txt"));
    GestionarTecnicos gt = new GestionarTecnicos(application.getRealPath("/data/usuarios.txt"));
    GestionarInstalaciones gi = new GestionarInstalaciones(application.getRealPath("/data/reporte.txt"));
    java.util.ArrayList<SistemaSolar> sistemas = gs.getSistemas();
    java.util.ArrayList<Tecnico> tecnicos = gt.getTecnicos();
    java.util.ArrayList<Instalacion> instalaciones = gi.getInstalaciones();
    long activos = sistemas.stream().filter(s -> "Activo".equals(s.getEstado())).count();
    double totalKW = sistemas.stream().mapToDouble(SistemaSolar::getCapacidadKW).sum();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Inicio | SolarAndes Nariño</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        body { background:#f0f4f8; }
        .topbar { background:linear-gradient(90deg,#0f2027,#2c5364); color:#fff; padding:14px 28px; }
        .stat-card { border:none; border-radius:16px; box-shadow:0 2px 16px rgba(0,0,0,0.08); }
        .stat-num { font-size:2.4rem; font-weight:800; }
        .menu-card { border:none; border-radius:16px; box-shadow:0 2px 16px rgba(0,0,0,0.08);
                     transition:transform .2s; cursor:pointer; text-decoration:none; color:inherit; }
        .menu-card:hover { transform:translateY(-4px); }
        .icon-big { font-size:2.8rem; }
    </style>
</head>
<body>
<!-- Barra superior -->
<div class="topbar d-flex justify-content-between align-items-center">
    <div>
        <i class="bi bi-sun-fill text-warning me-2"></i>
        <strong>SolarAndes Nariño</strong>
        <span class="ms-2 opacity-75 small">Gestión de Sistemas Solares Rurales</span>
    </div>
    <div class="d-flex align-items-center gap-3">
        <span class="small"><i class="bi bi-person-circle me-1"></i><%= tecnico.getNombreCompleto() %></span>
        <a href="logout" class="btn btn-sm btn-outline-light">
            <i class="bi bi-box-arrow-right me-1"></i>Salir
        </a>
    </div>
</div>

<div class="container py-5">
    <h4 class="mb-1">Bienvenido, <strong><%= tecnico.getNombre() %></strong> 👋</h4>
    <p class="text-muted mb-4">Panel de control · <%= tecnico.getEspecialidad() %></p>

    <!-- Estadísticas -->
    <div class="row g-3 mb-5">
        <div class="col-sm-6 col-lg-3">
            <div class="stat-card card p-4 text-center">
                <div class="stat-num text-warning"><%= sistemas.size() %></div>
                <div class="text-muted">Sistemas registrados</div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-3">
            <div class="stat-card card p-4 text-center">
                <div class="stat-num text-success"><%= activos %></div>
                <div class="text-muted">Sistemas activos</div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-3">
            <div class="stat-card card p-4 text-center">
                <div class="stat-num text-primary"><%= tecnicos.size() %></div>
                <div class="text-muted">Técnicos registrados</div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-3">
            <div class="stat-card card p-4 text-center">
                <div class="stat-num text-danger"><%= instalaciones.size() %></div>
                <div class="text-muted">Instalaciones realizadas</div>
            </div>
        </div>
    </div>

    <!-- Menú principal -->
    <h5 class="mb-3 text-muted">Módulos del sistema</h5>
    <div class="row g-3">
        <div class="col-md-4">
            <a href="registroUsers.jsp" class="menu-card card p-4 d-block">
                <i class="bi bi-person-plus-fill icon-big text-primary"></i>
                <h6 class="mt-3 mb-1">Registrar Técnico</h6>
                <small class="text-muted">Agregar nuevo técnico al sistema</small>
            </a>
        </div>
        <div class="col-md-4">
            <a href="adminUsers.jsp" class="menu-card card p-4 d-block">
                <i class="bi bi-people-fill icon-big text-info"></i>
                <h6 class="mt-3 mb-1">Gestionar Técnicos</h6>
                <small class="text-muted">Listar, editar y eliminar técnicos</small>
            </a>
        </div>
        <div class="col-md-4">
            <a href="registroItems.jsp" class="menu-card card p-4 d-block">
                <i class="bi bi-sun-fill icon-big text-warning"></i>
                <h6 class="mt-3 mb-1">Registrar Sistema Solar</h6>
                <small class="text-muted">Agregar nuevo sistema fotovoltaico</small>
            </a>
        </div>
        <div class="col-md-4">
            <a href="adminItems.jsp" class="menu-card card p-4 d-block">
                <i class="bi bi-grid-fill icon-big text-success"></i>
                <h6 class="mt-3 mb-1">Gestionar Sistemas</h6>
                <small class="text-muted">Listar, editar y eliminar sistemas</small>
            </a>
        </div>
        <div class="col-md-4">
            <a href="instalacion.jsp" class="menu-card card p-4 d-block">
                <i class="bi bi-file-earmark-text-fill icon-big text-danger"></i>
                <h6 class="mt-3 mb-1">Registrar Instalación</h6>
                <small class="text-muted">Asociar técnico con sistema solar</small>
            </a>
        </div>
        <div class="col-md-4">
            <div class="stat-card card p-4 text-center bg-light">
                <div class="stat-num text-dark"><%= String.format("%.1f", totalKW) %></div>
                <div class="text-muted">KW totales instalados</div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
