<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:if test="${empty sessionScope.usuarioPerfil or sessionScope.usuarioPerfil!='admin'}"><c:redirect url="/vistas/login.jsp"/></c:if>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Dashboard — Kids Cuerpo Humano</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;700;800;900&family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
<a href="#main" class="skip-link">Ir al contenido</a>
<header class="site-header">
  <div class="header-inner">
    <a href="${pageContext.request.contextPath}/" class="logo-area">
      <span style="font-size:40px;" aria-hidden="true">🧠</span>
      <div><span class="logo-nombre">Kids Cuerpo Humano</span><span class="logo-slogan">Panel de Administración</span></div>
    </a>
    <div class="header-usuario">
      <span>👤 ${sessionScope.usuarioNombre}</span>
      <a href="${pageContext.request.contextPath}/logout" class="btn-salir">🚪 Salir</a>
    </div>
  </div>
</header>

<div class="admin-layout" id="main">
  <aside class="sidebar" aria-label="Menú de administración">
    <div class="menu-lbl">Menú Admin</div>
    <a href="${pageContext.request.contextPath}/vistas/admin/dashboard.jsp" class="sidebar-link activo">📊 Dashboard</a>
    <a href="${pageContext.request.contextPath}/admin"                       class="sidebar-link">👥 Usuarios</a>
    <a href="${pageContext.request.contextPath}/vistas/admin/bitacora.jsp"   class="sidebar-link">📋 Bitácora</a>
  </aside>

  <section class="admin-main">
    <nav class="bc" aria-label="Ubicación">
      <a href="${pageContext.request.contextPath}/">🏠 Inicio</a>
      <span class="sep">›</span><span class="actual">Dashboard</span>
    </nav>

    <c:if test="${not empty sessionScope.msg}">
      <div class="alerta exito" role="alert">✅ ${sessionScope.msg}</div>
      <c:remove var="msg" scope="session"/>
    </c:if>

    <h2 style="color:var(--azul-adm);margin-bottom:20px;">📊 Dashboard</h2>

    <div class="grid-kpi" aria-label="Estadísticas">
      <div class="kpi verde">
        <div class="kpi-num" id="k1" data-kpi="128">128</div>
        <div class="kpi-lbl">Total Usuarios</div>
      </div>
      <div class="kpi azul">
        <div class="kpi-num" id="k2" data-kpi="95">95</div>
        <div class="kpi-lbl">Estudiantes Activos</div>
      </div>
      <div class="kpi rojo">
        <div class="kpi-num" id="k3" data-kpi="7">7</div>
        <div class="kpi-lbl">Bloqueados</div>
      </div>
      <div class="kpi naranja">
        <div class="kpi-num" id="k4" data-kpi="342">342</div>
        <div class="kpi-lbl">Actividades Hoy</div>
      </div>
    </div>

    <div style="background:#fff;border-radius:16px;padding:22px;box-shadow:var(--sombra);margin-bottom:22px;">
      <h3 style="color:var(--azul-adm);margin-bottom:16px;">📈 Participación por Categoría</h3>
      <p class="fw7 mb-8">🧍 Partes Externas</p>
      <div class="prog-barra" role="progressbar" aria-valuenow="75" aria-valuemin="0" aria-valuemax="100" aria-label="Partes Externas 75%">
        <div class="prog-fill verde" data-pct="75">75%</div>
      </div>
      <p class="fw7 mb-8" style="margin-top:12px;">🫀 Sistemas del Cuerpo</p>
      <div class="prog-barra" role="progressbar" aria-valuenow="55" aria-valuemin="0" aria-valuemax="100" aria-label="Sistemas 55%">
        <div class="prog-fill rojo" data-pct="55">55%</div>
      </div>
      <p class="fw7 mb-8" style="margin-top:12px;">👁️ Los 5 Sentidos</p>
      <div class="prog-barra" role="progressbar" aria-valuenow="68" aria-valuemin="0" aria-valuemax="100" aria-label="Sentidos 68%">
        <div class="prog-fill morado" data-pct="68">68%</div>
      </div>
    </div>

    <div style="background:#fff;border-radius:16px;padding:22px;box-shadow:var(--sombra);">
      <h3 style="color:var(--azul-adm);margin-bottom:14px;">🕐 Actividad Reciente</h3>
      <div class="log-box" aria-label="Registro de actividad reciente">
        <span><span class="log-fecha">25/05/2025 10:02</span> | <span class="log-user">ana@mail.com</span> | Ingresó al sistema</span><br>
        <span><span class="log-fecha">25/05/2025 10:15</span> | <span class="log-user">carlos@mail.com</span> | Quiz completado — 90 pts</span><br>
        <span class="log-err"><span class="log-fecha">25/05/2025 10:22</span> | pedro@mail.com | Intento de login — BLOQUEADO</span>
      </div>
      <div class="mt-12">
        <a href="${pageContext.request.contextPath}/vistas/admin/bitacora.jsp" class="btn btn-azul btn-sm">📋 Ver bitácora completa</a>
      </div>
    </div>
  </section>
</div>

<footer class="site-footer"><p>© 2025 Kids Cuerpo Humano &nbsp;|&nbsp; Administración</p></footer>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
