<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="Modelo.*" %>
<%
    // Página accesible sin sesión para permitir el primer registro
    Tecnico tecnicoSesion = (Tecnico) session.getAttribute("tecnicoLogueado");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Registrar Técnico | SolarAndes Nariño</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        body { background:#f0f4f8; }
        .topbar { background:linear-gradient(90deg,#0f2027,#2c5364); color:#fff; padding:14px 28px; }
        .card-form { border:none; border-radius:16px; box-shadow:0 4px 24px rgba(0,0,0,0.10); }
        .header-form { background:linear-gradient(90deg,#1565c0,#1976d2); color:#fff;
                       border-radius:16px 16px 0 0; padding:22px 30px; }
        label { font-weight:600; color:#1565c0; }
    </style>
</head>
<body>
<div class="topbar d-flex justify-content-between align-items-center">
    <div><i class="bi bi-sun-fill text-warning me-2"></i><strong>SolarAndes Nariño</strong></div>
    <div class="d-flex gap-2">
        <% if (tecnicoSesion != null) { %>
        <a href="index.jsp" class="btn btn-sm btn-outline-light"><i class="bi bi-house"></i> Inicio</a>
        <a href="adminUsers.jsp" class="btn btn-sm btn-outline-light"><i class="bi bi-people"></i> Técnicos</a>
        <a href="logout" class="btn btn-sm btn-outline-light"><i class="bi bi-box-arrow-right"></i></a>
        <% } else { %>
        <a href="login.jsp" class="btn btn-sm btn-outline-light"><i class="bi bi-box-arrow-in-right me-1"></i>Iniciar sesión</a>
        <% } %>
    </div>
</div>

<div class="container py-5" style="max-width:700px;">
    <div class="card card-form">
        <div class="header-form">
            <h5 class="mb-0"><i class="bi bi-person-plus me-2"></i>Registrar Técnico</h5>
            <small class="opacity-75">Complete los datos del técnico instalador</small>
        </div>
        <div class="card-body p-4">
            <% if ("true".equals(request.getParameter("success"))) { %>
            <div class="alert alert-success">
                <i class="bi bi-check-circle-fill me-2"></i>Técnico registrado exitosamente.
                <% if (tecnicoSesion == null) { %>
                <a href="login.jsp" class="btn btn-success btn-sm ms-3">
                    <i class="bi bi-box-arrow-in-right me-1"></i>Iniciar sesión ahora
                </a>
                <% } %>
            </div>
            <% } else if ("duplicado".equals(request.getParameter("error"))) { %>
            <div class="alert alert-danger"><i class="bi bi-exclamation-triangle-fill me-2"></i>El ID ya existe. Use un código diferente.</div>
            <% } %>

            <form action="tecnicos" method="post" id="formTecnico">
                <input type="hidden" name="accion" value="crear">
                <div class="row g-3">
                    <div class="col-md-4">
                        <label>ID del Técnico *</label>
                        <input type="text" name="id" class="form-control" placeholder="TEC-001" required
                               pattern="[A-Za-z0-9\-]+" title="Solo letras, números y guiones">
                    </div>
                    <div class="col-md-4">
                        <label>Nombre *</label>
                        <input type="text" name="nombre" class="form-control" placeholder="Ej: Carlos" required>
                    </div>
                    <div class="col-md-4">
                        <label>Apellido *</label>
                        <input type="text" name="apellido" class="form-control" placeholder="Ej: Muñoz" required>
                    </div>
                    <div class="col-md-6">
                        <label>Especialidad *</label>
                        <select name="especialidad" class="form-select" required>
                            <option value="" disabled selected>Seleccione…</option>
                            <option>Instalación fotovoltaica</option>
                            <option>Mantenimiento eléctrico</option>
                            <option>Ingeniería solar</option>
                            <option>Supervisión técnica</option>
                            <option>Otra</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label>Teléfono *</label>
                        <input type="tel" name="telefono" class="form-control"
                               placeholder="Ej: 3001234567" required pattern="[0-9]{7,10}">
                    </div>
                    <div class="col-md-6">
                        <label>Correo electrónico *</label>
                        <input type="email" name="email" class="form-control"
                               placeholder="tecnico@solarandes.co" required>
                    </div>
                    <div class="col-md-6">
                        <label>Contraseña *</label>
                        <div class="input-group">
                            <input type="password" name="password" id="pwd" class="form-control"
                                   placeholder="Mínimo 6 caracteres" required minlength="6">
                            <button class="btn btn-outline-secondary" type="button" onclick="togglePwd()">
                                <i class="bi bi-eye" id="eyeIcon"></i>
                            </button>
                        </div>
                    </div>
                </div>
                <hr class="my-4">
                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-primary px-4">
                        <i class="bi bi-floppy me-1"></i>Guardar
                    </button>
                    <button type="reset" class="btn btn-outline-secondary">
                        <i class="bi bi-arrow-counterclockwise me-1"></i>Limpiar
                    </button>
                    <a href="adminUsers.jsp" class="btn btn-outline-info ms-auto">
                        <i class="bi bi-people me-1"></i>Ver técnicos
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>
<script>
function togglePwd() {
    const p = document.getElementById('pwd');
    const i = document.getElementById('eyeIcon');
    p.type = p.type === 'password' ? 'text' : 'password';
    i.className = p.type === 'text' ? 'bi bi-eye-slash' : 'bi bi-eye';
}
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
