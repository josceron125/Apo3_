<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Registrar Sistema Solar | SolarAndes Nariño</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        body { background-color: #f0f4f8; }
        .card-form {
            border: none;
            border-radius: 16px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.10);
        }
        .header-solar {
            background: linear-gradient(90deg, #203a43, #2c5364);
            color: #fff;
            border-radius: 16px 16px 0 0;
            padding: 24px 32px;
        }
        .preview-img { max-height: 140px; border-radius: 8px; display:none; margin-top:8px; }
        label { font-weight: 600; color: #2c5364; }
    </style>
</head>
<body>
<div class="container py-5" style="max-width:720px;">

    <!-- Barra de navegación sencilla -->
    <nav class="mb-4">
        <a href="index.jsp" class="btn btn-sm btn-outline-secondary me-2">
            <i class="bi bi-house"></i> Inicio
        </a>
        <a href="listSistemas.jsp" class="btn btn-sm btn-outline-secondary">
            <i class="bi bi-list-ul"></i> Ver instalaciones
        </a>
    </nav>

    <div class="card card-form">
        <div class="header-solar">
            <h4 class="mb-0"><i class="bi bi-plus-circle me-2"></i>Registrar Sistema Solar</h4>
            <small class="opacity-75">Complete todos los campos del sistema fotovoltaico</small>
        </div>
        <div class="card-body p-4">

            <%-- Alertas de resultado --%>
            <% if ("true".equals(request.getParameter("success"))) { %>
            <div class="alert alert-success d-flex align-items-center" role="alert">
                <i class="bi bi-check-circle-fill me-2"></i>
                Sistema registrado exitosamente en el archivo de datos.
            </div>
            <% } else if ("duplicado".equals(request.getParameter("error"))) { %>
            <div class="alert alert-danger d-flex align-items-center" role="alert">
                <i class="bi bi-exclamation-triangle-fill me-2"></i>
                El ID ingresado ya existe. Por favor use un código diferente.
            </div>
            <% } %>

            <form action="sistemas" method="post" enctype="multipart/form-data" id="formSolar">
                <input type="hidden" name="accion" value="crear">

                <div class="row g-3">
                    <!-- ID -->
                    <div class="col-md-6">
                        <label for="id">ID del Sistema <span class="text-danger">*</span></label>
                        <input type="text" id="id" name="id" class="form-control"
                               placeholder="Ej: SS-001" required
                               pattern="[A-Za-z0-9\-]+"
                               title="Solo letras, números y guiones">
                        <div class="form-text">Código único. Ej: SS-001, SA-TUM-01</div>
                    </div>

                    <!-- Zona -->
                    <div class="col-md-6">
                        <label for="zona">Zona Geográfica <span class="text-danger">*</span></label>
                        <select id="zona" name="zona" class="form-select" required>
                            <option value="" disabled selected>Seleccione zona…</option>
                            <option>Tumaco</option>
                            <option>Pasto</option>
                            <option>Ipiales</option>
                            <option>Samaniego</option>
                            <option>Barbacoas</option>
                            <option>La Unión</option>
                            <option>Cumbal</option>
                            <option>Ricaurte</option>
                            <option>Otra</option>
                        </select>
                    </div>

                    <!-- Comunidad -->
                    <div class="col-12">
                        <label for="comunidad">Nombre de la Comunidad / Junta Comunal <span class="text-danger">*</span></label>
                        <input type="text" id="comunidad" name="comunidad" class="form-control"
                               placeholder="Ej: Junta Comunal Vereda El Progreso" required>
                    </div>

                    <!-- Capacidad KW -->
                    <div class="col-md-4">
                        <label for="capacidadKW">Capacidad (KW) <span class="text-danger">*</span></label>
                        <input type="number" id="capacidadKW" name="capacidadKW"
                               class="form-control" step="0.01" min="0.01"
                               placeholder="Ej: 5.50" required>
                    </div>

                    <!-- Estado -->
                    <div class="col-md-4">
                        <label for="estado">Estado Operativo <span class="text-danger">*</span></label>
                        <select id="estado" name="estado" class="form-select" required>
                            <option value="" disabled selected>Seleccione…</option>
                            <option>Activo</option>
                            <option>En mantenimiento</option>
                            <option>Inactivo</option>
                        </select>
                    </div>

                    <!-- Fecha instalación -->
                    <div class="col-md-4">
                        <label for="fechaInstalacion">Fecha de Instalación <span class="text-danger">*</span></label>
                        <input type="date" id="fechaInstalacion" name="fechaInstalacion"
                               class="form-control" required>
                    </div>

                    <!-- Imagen -->
                    <div class="col-12">
                        <label for="imagen">Imagen del Sistema (JPG/PNG) <span class="text-danger">*</span></label>
                        <input type="file" id="imagen" name="imagen"
                               class="form-control" accept="image/*" required
                               onchange="previsualizarImagen(this)">
                        <img id="preview" class="preview-img" alt="Vista previa">
                        <div class="form-text">Tamaño máximo: 5 MB</div>
                    </div>
                </div>

                <hr class="my-4">
                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-success px-4">
                        <i class="bi bi-floppy me-1"></i>Guardar en archivo
                    </button>
                    <button type="reset" class="btn btn-outline-secondary"
                            onclick="document.getElementById('preview').style.display='none'">
                        <i class="bi bi-arrow-counterclockwise me-1"></i>Limpiar
                    </button>
                    <a href="listSistemas.jsp" class="btn btn-outline-primary ms-auto">
                        <i class="bi bi-list-ul me-1"></i>Ver todos los sistemas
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
        const reader = new FileReader();
        reader.onload = e => {
            preview.src = e.target.result;
            preview.style.display = 'block';
        };
        reader.readAsDataURL(input.files[0]);
    }
}
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
