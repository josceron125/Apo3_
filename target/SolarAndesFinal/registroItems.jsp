<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="Modelo.*" %>
<%
    Tecnico tecnicoSesion = (Tecnico) session.getAttribute("tecnicoLogueado");
    if (tecnicoSesion == null) { response.sendRedirect("login.jsp"); return; }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Registrar Sistema Solar | SolarAndes Nariño</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        body { background:#f0f4f8; }
        .topbar { background:linear-gradient(90deg,#0f2027,#2c5364); color:#fff; padding:14px 28px; }
        .card-form { border:none; border-radius:16px; box-shadow:0 4px 24px rgba(0,0,0,0.10); }
        .header-form { background:linear-gradient(90deg,#e65100,#f57c00); color:#fff;
                       border-radius:16px 16px 0 0; padding:22px 30px; }
        label { font-weight:600; color:#e65100; }
        .preview-img { max-height:140px; border-radius:8px; display:none; margin-top:8px; }
    </style>
</head>
<body>
<div class="topbar d-flex justify-content-between align-items-center">
    <div><i class="bi bi-sun-fill text-warning me-2"></i><strong>SolarAndes Nariño</strong></div>
    <div class="d-flex gap-2">
        <a href="index.jsp" class="btn btn-sm btn-outline-light"><i class="bi bi-house"></i> Inicio</a>
        <a href="adminItems.jsp" class="btn btn-sm btn-outline-light"><i class="bi bi-grid"></i> Sistemas</a>
        <a href="logout" class="btn btn-sm btn-outline-light"><i class="bi bi-box-arrow-right"></i></a>
    </div>
</div>

<div class="container py-5" style="max-width:720px;">
    <div class="card card-form">
        <div class="header-form">
            <h5 class="mb-0"><i class="bi bi-sun me-2"></i>Registrar Sistema Solar</h5>
            <small class="opacity-75">Complete los datos del sistema fotovoltaico</small>
        </div>
        <div class="card-body p-4">
            <% if ("true".equals(request.getParameter("success"))) { %>
            <div class="alert alert-success"><i class="bi bi-check-circle-fill me-2"></i>Sistema registrado exitosamente.</div>
            <% } else if ("duplicado".equals(request.getParameter("error"))) { %>
            <div class="alert alert-danger"><i class="bi bi-exclamation-triangle-fill me-2"></i>El ID ya existe. Use un código diferente.</div>
            <% } %>

            <form action="sistemas" method="post" enctype="multipart/form-data">
                <input type="hidden" name="accion" value="crear">
                <div class="row g-3">
                    <div class="col-md-6">
                        <label>ID del Sistema *</label>
                        <input type="text" name="id" class="form-control" placeholder="Ej: SS-001" required
                               pattern="[A-Za-z0-9\-]+" title="Solo letras, números y guiones">
                        <div class="form-text">Código único. Ej: SS-001</div>
                    </div>
                    <div class="col-md-6">
                        <label>Zona Geográfica *</label>
                        <select name="zona" class="form-select" required>
                            <option value="" disabled selected>Seleccione zona…</option>
                            <option>Tumaco</option><option>Pasto</option><option>Ipiales</option>
                            <option>Samaniego</option><option>Barbacoas</option>
                            <option>La Unión</option><option>Cumbal</option>
                            <option>Ricaurte</option><option>Otra</option>
                        </select>
                    </div>
                    <div class="col-12">
                        <label>Nombre de la Comunidad / Junta Comunal *</label>
                        <input type="text" name="comunidad" class="form-control"
                               placeholder="Ej: Junta Comunal Vereda El Progreso" required>
                    </div>
                    <div class="col-md-4">
                        <label>Capacidad (KW) *</label>
                        <input type="number" name="capacidadKW" class="form-control"
                               step="0.01" min="0.01" placeholder="Ej: 5.50" required>
                    </div>
                    <div class="col-md-4">
                        <label>Estado Operativo *</label>
                        <select name="estado" class="form-select" required>
                            <option value="" disabled selected>Seleccione…</option>
                            <option>Activo</option>
                            <option>En mantenimiento</option>
                            <option>Inactivo</option>
                        </select>
                    </div>
                    <div class="col-md-4">
                        <label>Fecha de Instalación *</label>
                        <input type="date" name="fechaInstalacion" class="form-control" required>
                    </div>
                    <div class="col-12">
                        <label>Imagen del Sistema (JPG/PNG) *</label>
                        <input type="file" name="imagen" class="form-control" accept="image/*" required
                               onchange="previsualizarImagen(this)">
                        <img id="preview" class="preview-img" alt="Vista previa">
                        <div class="form-text">Tamaño máximo: 5 MB</div>
                    </div>
                </div>
                <hr class="my-4">
                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-warning px-4">
                        <i class="bi bi-floppy me-1"></i>Guardar
                    </button>
                    <button type="reset" class="btn btn-outline-secondary"
                            onclick="document.getElementById('preview').style.display='none'">
                        <i class="bi bi-arrow-counterclockwise me-1"></i>Limpiar
                    </button>
                    <a href="adminItems.jsp" class="btn btn-outline-primary ms-auto">
                        <i class="bi bi-grid me-1"></i>Ver sistemas
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>
<script>
function previsualizarImagen(input) {
    const preview = document.getElementById('preview');
    if (input.files && input.files[0]) {
        const r = new FileReader();
        r.onload = e => { preview.src = e.target.result; preview.style.display = 'block'; };
        r.readAsDataURL(input.files[0]);
    }
}
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
