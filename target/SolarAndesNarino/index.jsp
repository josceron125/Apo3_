<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>SolarAndes Nariño</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <style>
        body { background: linear-gradient(135deg, #0f2027, #203a43, #2c5364); min-height: 100vh; }
        .hero-card {
            background: rgba(255,255,255,0.08);
            border: 1px solid rgba(255,255,255,0.15);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            color: #fff;
        }
        .solar-icon { font-size: 5rem; color: #ffd700; }
        .stat-box {
            background: rgba(255,255,255,0.1);
            border-radius: 12px;
            padding: 16px;
            text-align: center;
            color: #fff;
        }
        .stat-box .num { font-size: 2rem; font-weight: 700; color: #ffd700; }
    </style>
</head>
<body class="d-flex align-items-center justify-content-center">
    <div class="container py-5">
        <div class="hero-card p-5 text-center mx-auto" style="max-width:650px;">
            <i class="bi bi-sun-fill solar-icon"></i>
            <h1 class="mt-3 fw-bold">SolarAndes Nariño</h1>
            <h5 class="text-warning mb-1">Gestión de Sistemas Solares Rurales</h5>
            <p class="text-light mb-4">
                Registra, lista, actualiza y elimina sistemas solares fotovoltaicos<br>
                instalados en juntas comunales rurales del departamento de Nariño.
            </p>

            <%-- Estadísticas en tiempo real --%>
            <%
                Modelo.GestionarSistemas g = new Modelo.GestionarSistemas(
                    application.getRealPath("/data/sistemas.txt"));
                java.util.ArrayList<Modelo.SistemaSolar> todos = g.getSistemas();
                long activos = todos.stream().filter(s -> "Activo".equals(s.getEstado())).count();
            %>
            <div class="row g-3 mb-4">
                <div class="col-4">
                    <div class="stat-box">
                        <div class="num"><%= todos.size() %></div>
                        <small>Sistemas totales</small>
                    </div>
                </div>
                <div class="col-4">
                    <div class="stat-box">
                        <div class="num"><%= activos %></div>
                        <small>Activos</small>
                    </div>
                </div>
                <div class="col-4">
                    <div class="stat-box">
                        <div class="num"><%= todos.stream().mapToDouble(Modelo.SistemaSolar::getCapacidadKW).sum() %></div>
                        <small>KW instalados</small>
                    </div>
                </div>
            </div>

            <div class="d-grid gap-3 d-sm-flex justify-content-sm-center">
                <a href="adminSistemas.jsp" class="btn btn-warning btn-lg px-4">
                    <i class="bi bi-plus-circle me-2"></i>Registrar Sistema
                </a>
                <a href="listSistemas.jsp" class="btn btn-outline-light btn-lg px-4">
                    <i class="bi bi-list-ul me-2"></i>Ver Instalaciones
                </a>
            </div>
        </div>

    </div>
</body>
</html>
