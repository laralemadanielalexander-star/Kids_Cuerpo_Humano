<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:if test="${not empty sessionScope.usuarioPerfil}">
  <c:choose>
    <c:when test="${sessionScope.usuarioPerfil=='admin'}"><c:redirect url="/vistas/admin/dashboard.jsp"/></c:when>
    <c:otherwise><c:redirect url="/vistas/estudiante/categorias.jsp"/></c:otherwise>
  </c:choose>
</c:if>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Iniciar Sesión — Kids Cuerpo Humano</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;700;800;900&family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
<a href="#form" class="skip-link">Ir al formulario de acceso</a>

<header class="site-header">
  <div class="header-inner">
    <a href="${pageContext.request.contextPath}/" class="logo-area">
      <span style="font-size:40px;" aria-hidden="true">🧠</span>
      <div><span class="logo-nombre">Kids Cuerpo Humano</span><span class="logo-slogan">¡Aprende tu cuerpo!</span></div>
    </a>
  </div>
</header>
<nav class="site-nav" aria-label="Menú principal">
  <div class="nav-inner">
    <a href="${pageContext.request.contextPath}/"            class="nav-link">🏠 Inicio</a>
    <a href="${pageContext.request.contextPath}/vistas/login.jsp"     class="nav-link activo">🔑 Ingresar</a>
    <a href="${pageContext.request.contextPath}/vistas/registro.jsp"  class="nav-link">✏️ Registrarse</a>
  </div>
</nav>

<main id="contenido">
<div class="form-wrap" id="form">
  <div class="form-titulo">
    <span class="ico" aria-hidden="true">🔐</span>
    <h2>Iniciar Sesión</h2>
    <p>Ingresa tus datos para acceder</p>
  </div>

  <c:if test="${not empty exito}">
    <div class="alerta exito" role="alert" aria-live="polite">✅ ${exito}</div>
  </c:if>
  <c:if test="${not empty error}">
    <div class="alerta error" role="alert" aria-live="assertive">❌ ${error}</div>
  </c:if>

  <form action="${pageContext.request.contextPath}/login" method="post" novalidate>

    <div class="campo">
      <label for="correo">Correo electrónico *</label>
      <div class="campo-ico">
        <span class="ico-campo" aria-hidden="true">📧</span>
        <input type="email" id="correo" name="correo"
               placeholder="ejemplo@correo.com"
               value="${correoAnterior}"
               autocomplete="email"
               aria-required="true"
               aria-describedby="hint-correo"
               required>
      </div>
      <span id="hint-correo" class="hint" style="color:#7F8C8D;font-size:12px;">Usa el correo con que te registraste</span>
    </div>

    <div class="campo">
      <label for="clave">Contraseña *</label>
      <div class="campo-pass">
        <input type="password" id="clave" name="clave"
               placeholder="Tu contraseña"
               autocomplete="current-password"
               aria-required="true"
               required>
        <button type="button" class="btn-verpass" id="btn-ver"
                data-inp="clave"
                title="Mostrar u ocultar contraseña"
                aria-label="Mostrar u ocultar contraseña">👁️</button>
      </div>
    </div>

    <div class="chk">
      <input type="checkbox" id="recordar" name="recordar" aria-label="Recordarme en este equipo">
      <label for="recordar">Recordarme</label>
    </div>

    <button type="submit" class="btn btn-verde btn-bloque mb-8">🔑 INGRESAR</button>
  </form>

  <div class="divider">o</div>
  <a href="${pageContext.request.contextPath}/vistas/registro.jsp" class="btn btn-azul btn-bloque">✏️ Crear cuenta nueva</a>
  <p class="tc mt-12" style="font-size:13px;color:#95A5A6;">¿Problemas? Contacta al administrador.</p>
</div>
</main>

<footer class="site-footer"><p>© 2025 Kids Cuerpo Humano &nbsp;|&nbsp; ODS 4</p></footer>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
