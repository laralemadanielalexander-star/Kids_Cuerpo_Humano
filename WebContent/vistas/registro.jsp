<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Crear Cuenta — Kids Cuerpo Humano</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;700;800;900&family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
<a href="#form" class="skip-link">Ir al formulario de registro</a>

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
    <a href="${pageContext.request.contextPath}/"                    class="nav-link">🏠 Inicio</a>
    <a href="${pageContext.request.contextPath}/vistas/login.jsp"    class="nav-link">🔑 Ingresar</a>
    <a href="${pageContext.request.contextPath}/vistas/registro.jsp" class="nav-link activo">✏️ Registrarse</a>
  </div>
</nav>

<main id="contenido">
<div class="form-wrap" id="form" style="max-width:510px;">
  <div class="form-titulo">
    <span class="ico" aria-hidden="true">✏️</span>
    <h2>Crear Cuenta</h2>
    <p>Completa el formulario para registrarte gratis</p>
  </div>

  <c:if test="${not empty error}">
    <div class="alerta error" role="alert" aria-live="assertive">❌ ${error}</div>
  </c:if>

  <form action="${pageContext.request.contextPath}/registro" method="post"
        onsubmit="return validarRegistro()" novalidate>

    <div class="campo">
      <label for="nombre">Nombre completo *</label>
      <div class="campo-ico">
        <span class="ico-campo" aria-hidden="true">👤</span>
        <input type="text" id="nombre" name="nombre"
               placeholder="Ej: Juan Pérez"
               autocomplete="name"
               aria-required="true" required>
      </div>
    </div>

    <div class="campo">
      <label for="correo">Correo electrónico * <small style="color:#7F8C8D;">(debe ser válido)</small></label>
      <div class="campo-ico">
        <span class="ico-campo" aria-hidden="true">📧</span>
        <input type="email" id="correo" name="correo"
               placeholder="usuario@ejemplo.com"
               value="${correoAnterior}"
               autocomplete="email"
               oninput="validarCorreoTR(this)"
               aria-required="true" required>
      </div>
    </div>

    <div class="campo">
      <label for="clave">Contraseña * <small style="color:#7F8C8D;">(mínimo 8 caracteres)</small></label>
      <div class="campo-pass">
        <input type="password" id="clave" name="clave"
               placeholder="Mínimo 8 caracteres"
               autocomplete="new-password"
               oninput="evaluarFortaleza(this.value)"
               aria-required="true" required>
        <button type="button" class="btn-verpass" id="btn-p1"
                data-inp="clave"
                title="Mostrar u ocultar contraseña"
                aria-label="Mostrar u ocultar contraseña">👁️</button>
      </div>
      <div class="fort-barras" aria-hidden="true">
        <div class="fort-seg"></div>
        <div class="fort-seg"></div>
        <div class="fort-seg"></div>
      </div>
      <span class="fort-txt" style="font-size:12px;"></span>
    </div>

    <div class="campo">
      <label for="clave2">Confirmar contraseña *</label>
      <div class="campo-pass">
        <input type="password" id="clave2" name="clave2"
               placeholder="Repite tu contraseña"
               autocomplete="new-password"
               aria-required="true" required>
        <button type="button" class="btn-verpass" id="btn-p2"
                data-inp="clave2"
                title="Mostrar u ocultar contraseña"
                aria-label="Mostrar u ocultar contraseña">👁️</button>
      </div>
    </div>

    <div class="chk">
      <input type="checkbox" id="terminos" name="terminos" aria-required="true" required>
      <label for="terminos">Acepto los <a href="#" style="color:var(--verde);">Términos y Condiciones</a></label>
    </div>

    <button type="submit" class="btn btn-verde btn-bloque mb-8">✅ CREAR MI CUENTA</button>
  </form>

  <div class="divider">¿ya tienes cuenta?</div>
  <a href="${pageContext.request.contextPath}/vistas/login.jsp" class="btn btn-azul btn-bloque">🔑 Iniciar Sesión</a>
</div>
</main>

<footer class="site-footer"><p>© 2025 Kids Cuerpo Humano &nbsp;|&nbsp; ODS 4</p></footer>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
