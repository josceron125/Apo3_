<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if (session.getAttribute("tecnicoLogueado") != null) {
        response.sendRedirect("index.jsp"); return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Iniciar Sesión | SolarAndes Nariño</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg,#0f2027,#203a43,#2c5364); min-height:100vh;
               display:flex; align-items:center; justify-content:center; }
        .login-card { background:#fff; border-radius:20px; padding:40px;
                      box-shadow:0 8px 40px rgba(0,0,0,0.3); width:100%; max-width:420px; }
        .solar-logo { font-size:3.5rem; color:#f0a500; }
    </style>
</head>
<body>
<div class="login-card">
    <div class="text-center mb-4">
        <i class="bi bi-sun-fill solar-logo"></i>
        <h4 class="fw-bold mt-2" style="color:#2c5364;">SolarAndes Nariño</h4>
        <p class="text-muted small">Gestión de Sistemas Solares Rurales</p>
    </div>

    <% if ("true".equals(request.getParameter("error"))) { %>
    <div class="alert alert-danger py-2">
        <i class="bi bi-x-circle me-1"></i> Correo o contraseña incorrectos.
    </div>
    <% } %>

    <form action="login" method="post">
        <div class="mb-3">
            <label class="form-label fw-semibold">Correo electrónico</label>
            <div class="input-group">
                <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                <input type="email" name="email" class="form-control"
                       placeholder="tecnico@solarandes.co" required>
            </div>
        </div>
        <div class="mb-4">
            <label class="form-label fw-semibold">Contraseña</label>
            <div class="input-group">
                <span class="input-group-text"><i class="bi bi-lock"></i></span>
                <input type="password" name="password" id="pwd" class="form-control"
                       placeholder="••••••••" required>
                <button class="btn btn-outline-secondary" type="button"
                        onclick="togglePwd()">
                    <i class="bi bi-eye" id="eyeIcon"></i>
                </button>
            </div>
        </div>
        <div class="d-grid">
            <button class="btn btn-warning fw-bold" type="submit">
                <i class="bi bi-box-arrow-in-right me-1"></i>Ingresar
            </button>
        </div>
    </form>
    <hr>
    <p class="text-center text-muted small mb-0">
        ¿No tienes cuenta?
        <a href="registroUsers.jsp" class="text-decoration-none">Regístrate aquí</a>
    </p>
</div>
<script>
function togglePwd() {
    const p = document.getElementById('pwd');
    const i = document.getElementById('eyeIcon');
    if (p.type === 'password') { p.type = 'text'; i.className = 'bi bi-eye-slash'; }
    else { p.type = 'password'; i.className = 'bi bi-eye'; }
}
</script>
</body>
</html>
