<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="description" content="Aprende sobre el cuerpo humano de forma divertida con juegos, modelos 3D y realidad aumentada. ODS 4 - Educación de Calidad.">
  <title>Kids Cuerpo Humano — Aprende tu cuerpo</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;700;800;900&family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>

<a href="#main" class="skip-link">Saltar al contenido principal</a>

<!-- HEADER -->
<header class="site-header">
  <div class="header-inner">
    <a href="${pageContext.request.contextPath}/" class="logo-area" aria-label="Kids Cuerpo Humano - Inicio">
      <span style="font-size:45px;" aria-hidden="true">🧠</span>
      <div>
        <span class="logo-nombre">Kids Cuerpo Humano</span>
        <span class="logo-slogan">¡Aprende tu cuerpo de forma divertida!</span>
      </div>
    </a>
    <div class="header-usuario">
      <c:if test="${not empty sessionScope.usuarioNombre}">
        <span>👤 ${sessionScope.usuarioNombre}</span>
      </c:if>
    </div>
  </div>
</header>

<!-- NAVBAR -->
<nav class="site-nav" aria-label="Menú principal">
  <div class="nav-inner">
    <a href="${pageContext.request.contextPath}/"                            class="nav-link activo">🏠 Inicio</a>
    <a href="#categorias"                                                    class="nav-link">📚 Categorías</a>
    <a href="${pageContext.request.contextPath}/vistas/login.jsp"            class="nav-link">🔑 Ingresar</a>
    <a href="${pageContext.request.contextPath}/vistas/registro.jsp"         class="nav-link">✏️ Registrarse</a>
  </div>
</nav>

<!-- MAIN -->
<main id="main">

  <!-- HERO -->
  <section class="hero" aria-labelledby="h-titulo">
    <div class="hero-texto">
      <h1 class="hero-titulo" id="h-titulo">¡Descubre tu <span>cuerpo humano</span>!</h1>
      <p class="hero-desc">Juegos interactivos, modelos 3D, realidad aumentada y audio para que aprendas de forma divertida. Diseñado para niños y jóvenes.</p>
      <div class="hero-botones">
        <a href="${pageContext.request.contextPath}/vistas/registro.jsp" class="btn btn-verde btn-lg">🚀 ¡Empezar gratis!</a>
        <a href="#categorias" class="btn btn-outline">📚 Ver categorías</a>
      </div>
    </div>
    <div class="hero-imagen" aria-hidden="true">
      <img src="${pageContext.request.contextPath}/images/hero.png" alt="Cuerpo humano ilustración"
           onerror="this.parentElement.innerHTML='<span style=\'font-size:130px\'>🧬</span>'">
    </div>
  </section>

  <!-- BENEFICIOS -->
  <div class="flex jc gap-16 mb-24" style="flex-wrap:wrap;text-align:center;">
    <div style="background:#D5F5E3;border-radius:14px;padding:14px 22px;" role="img" aria-label="ODS 4 Educación de Calidad">
      <div style="font-size:30px;">🎓</div><div style="font-size:12px;color:#1E8449;font-weight:700;">ODS 4 — Educación de Calidad</div>
    </div>
    <div style="background:#EBF5FB;border-radius:14px;padding:14px 22px;" role="img" aria-label="Realidad Aumentada">
      <div style="font-size:30px;">🥽</div><div style="font-size:12px;color:#1A5276;font-weight:700;">Realidad Aumentada</div>
    </div>
    <div style="background:#F4ECF7;border-radius:14px;padding:14px 22px;" role="img" aria-label="Juegos interactivos">
      <div style="font-size:30px;">🎮</div><div style="font-size:12px;color:#6C3483;font-weight:700;">Juegos Interactivos</div>
    </div>
    <div style="background:#FEF9E7;border-radius:14px;padding:14px 22px;" role="img" aria-label="Modelos 3D">
      <div style="font-size:30px;">🔬</div><div style="font-size:12px;color:#D35400;font-weight:700;">Modelos 3D</div>
    </div>
    <div style="background:#FADBD8;border-radius:14px;padding:14px 22px;" role="img" aria-label="Audio educativo">
      <div style="font-size:30px;">🔊</div><div style="font-size:12px;color:#922B21;font-weight:700;">Audio Educativo</div>
    </div>
  </div>

  <!-- CATEGORÍAS -->
  <section id="categorias" aria-labelledby="tit-cats">
    <div class="sec-titulo">
      <h2 id="tit-cats">Nuestras 3 Categorías</h2>
      <p>Elige el tema que quieres explorar hoy</p>
    </div>
    <div class="grid-cats">

      <article class="card-cat verde">
        <span class="badge-dif badge-facil" aria-label="Dificultad: Fácil">⭐ Fácil</span>
        <div class="card-icono verde" aria-hidden="true">🧍</div>
        <h3>Partes Externas</h3>
        <p>Cabeza, torso, extremidades y esqueleto. ¡Conócete a ti mismo!</p>
        <div class="card-acciones">
          <a href="vistas/login.jsp" class="btn btn-verde btn-sm">🎮 Jugar</a>
          <a href="vistas/login.jsp" class="btn btn-azul btn-sm">🥽 AR</a>
          <a href="vistas/login.jsp" class="btn btn-outline btn-sm">📖 Leer</a>
        </div>
      </article>

      <article class="card-cat rojo">
        <span class="badge-dif badge-facil" aria-label="Dificultad: Fácil">⭐ Fácil</span>
        <div class="card-icono rojo" aria-hidden="true">🩺</div>
        <h3>Sistemas del Cuerpo</h3>
        <p>Circulatorio, respiratorio y digestivo con videos y modelos 3D.</p>
        <div class="card-acciones">
          <a href="vistas/login.jsp" class="btn btn-rojo btn-sm">🎮 Jugar</a>
          <a href="vistas/login.jsp" class="btn btn-azul btn-sm">▶ Video</a>
          <a href="vistas/login.jsp" class="btn btn-outline btn-sm">📖 Leer</a>
        </div>
      </article>

      <article class="card-cat morado">
        <span class="badge-dif badge-facil" aria-label="Dificultad: Fácil">⭐ Fácil</span>
        <div class="card-icono morado" aria-hidden="true">👁️</div>
        <h3>Los 5 Sentidos</h3>
        <p>Vista, oído, gusto, olfato y tacto con actividades con audio.</p>
        <div class="card-acciones">
          <a href="vistas/login.jsp" class="btn btn-morado btn-sm">🎮 Jugar</a>
          <a href="vistas/login.jsp" class="btn btn-azul btn-sm">🔊 Audio</a>
          <a href="vistas/login.jsp" class="btn btn-outline btn-sm">📖 Leer</a>
        </div>
      </article>

    </div>
  </section>

  <!-- VIDEO INTRODUCTORIO -->
  <section style="margin-bottom:36px;" aria-labelledby="tit-video">
    <div class="sec-titulo">
      <h2 id="tit-video">▶ Video Introductorio</h2>
      <p>Mira cómo funciona nuestra plataforma</p>
    </div>
 <div style="background:#0A0E27;border-radius:16px;overflow:hidden;position:relative;padding-bottom:52%;height:0;">
  <iframe
    style="position:absolute;top:0;left:0;width:100%;height:100%;border:none;"
    src="https://www.youtube.com/embed/UroGSIOyUdI"
    title="Video introductorio Kids Cuerpo Humano"
    frameborder="0"
    allowfullscreen
    allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture">
  </iframe>
</div>
</section>

  <!-- CTA -->
  <section style="background:linear-gradient(135deg,#D5F5E3,#EBF5FB);border-radius:16px;padding:44px;text-align:center;margin-bottom:30px;">
    <h2 style="color:var(--azul-adm);margin-bottom:12px;">¿Listo para comenzar?</h2>
    <p style="color:#555;margin-bottom:24px;font-size:1.05rem;">Crea tu cuenta gratuita y accede a todos los juegos, modelos 3D y actividades.</p>
    <a href="vistas/registro.jsp" class="btn btn-verde btn-lg">✏️ Crear cuenta gratis</a>
    &nbsp;&nbsp;
    <a href="vistas/login.jsp"    class="btn btn-outline">🔑 Ya tengo cuenta</a>
  </section>

</main>

<footer class="site-footer">
  <p>© 2025 Kids Cuerpo Humano &nbsp;|&nbsp; ODS 4 — Educación de Calidad &nbsp;|&nbsp; Desarrollado con ❤️</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
