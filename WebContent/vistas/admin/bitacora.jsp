<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:if test="${empty sessionScope.usuarioPerfil or sessionScope.usuarioPerfil!='admin'}"><c:redirect url="/vistas/login.jsp"/></c:if>
<% request.setAttribute("bitacora", new dao.BitacoraDAO().listar()); %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Bitácora — Kids Cuerpo Humano</title>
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
      <div><span class="logo-nombre">Kids Cuerpo Humano</span><span class="logo-slogan">Administración</span></div>
    </a>
    <div class="header-usuario">
      <span>👤 ${sessionScope.usuarioNombre}</span>
      <a href="${pageContext.request.contextPath}/logout" class="btn-salir">🚪 Salir</a>
    </div>
  </div>
</header>

<div class="admin-layout" id="main">
  <aside class="sidebar" aria-label="Menú">
    <div class="menu-lbl">Menú Admin</div>
    <a href="${pageContext.request.contextPath}/vistas/admin/dashboard.jsp" class="sidebar-link">📊 Dashboard</a>
    <a href="${pageContext.request.contextPath}/admin"                       class="sidebar-link">👥 Usuarios</a>
    <a href="${pageContext.request.contextPath}/vistas/admin/bitacora.jsp"   class="sidebar-link activo">📋 Bitácora</a>
  </aside>

  <section class="admin-main">
    <nav class="bc" aria-label="Ubicación">
      <a href="${pageContext.request.contextPath}/vistas/admin/dashboard.jsp">🏠 Dashboard</a>
      <span class="sep">›</span><span class="actual">Bitácora</span>
    </nav>

    <div class="flex jb ac mb-16">
      <h2 style="color:var(--azul-adm);">📋 Bitácora de Actividad</h2>
      <input type="text" placeholder="🔍 Filtrar..." style="padding:8px 14px;border:1px solid var(--gris-brd);border-radius:20px;font-size:13px;width:220px;"
             oninput="filtrarTabla('t-bit',this.value)" aria-label="Filtrar registros">
    </div>

    <div style="overflow-x:auto;">
      <table class="tabla" id="t-bit" aria-label="Registros de bitácora">
        <thead>
          <tr>
            <th>#</th><th>Fecha</th><th>Usuario</th><th>Acción</th><th>Detalle</th><th>IP</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="f" items="${bitacora}">
            <tr>
              <td>${f.id}</td>
              <td style="font-size:12px;white-space:nowrap;">${f.fecha}</td>
              <td style="color:var(--azul);font-size:13px;">${f.correo}</td>
              <td>
                <span class="badge ${f.accion=='login'?'activo':f.accion.contains('bloquear')?'bloqueado':'estudiante'}">
                  ${f.accion}
                </span>
              </td>
              <td style="font-size:12px;">${f.detalle}</td>
              <td style="font-size:11px;color:#95A5A6;">${f.ip}</td>
            </tr>
          </c:forEach>
          <c:if test="${empty bitacora}">
            <tr><td colspan="6" class="tc c-gris" style="padding:24px;">Sin registros aún.</td></tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </section>
</div>

<footer class="site-footer"><p>© 2025 Kids Cuerpo Humano &nbsp;|&nbsp; Administración</p></footer>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
