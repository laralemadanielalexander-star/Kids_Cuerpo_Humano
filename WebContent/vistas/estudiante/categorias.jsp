<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:if test="${empty sessionScope.usuarioPerfil}"><c:redirect url="/vistas/login.jsp"/></c:if>
<%
    // Calcular progreso real del usuario desde la BD
    int usuarioId  = (int) session.getAttribute("usuarioId");
    dao.ProgresoDAO progDao = new dao.ProgresoDAO();
    int pctGeneral = progDao.getPorcentaje(usuarioId);
    int pctCat1    = progDao.getPorcentajeCategoria(usuarioId, 1);
    int pctCat2    = progDao.getPorcentajeCategoria(usuarioId, 2);
    int pctCat3    = progDao.getPorcentajeCategoria(usuarioId, 3);
    int totalPuntos= progDao.getTotalPuntos(usuarioId);

    request.setAttribute("pctGeneral",  pctGeneral);
    request.setAttribute("pctCat1",     pctCat1);
    request.setAttribute("pctCat2",     pctCat2);
    request.setAttribute("pctCat3",     pctCat3);
    request.setAttribute("totalPuntos", totalPuntos);
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Categorías — Kids Cuerpo Humano</title>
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
      <div>
        <span class="logo-nombre">Kids Cuerpo Humano</span>
        <span class="logo-slogan">¡Aprende tu cuerpo!</span>
      </div>
    </a>
    <div class="header-usuario">
      <span>🏆 ${totalPuntos} pts</span>
      <span>👤 ${sessionScope.usuarioNombre}</span>
      <a href="${pageContext.request.contextPath}/logout" class="btn-salir">🚪 Salir</a>
    </div>
  </div>
</header>

<nav class="site-nav" aria-label="Menú del estudiante">
  <div class="nav-inner">
    <a href="${pageContext.request.contextPath}/vistas/estudiante/categorias.jsp" class="nav-link activo">📚 Categorías</a>
    <a href="${pageContext.request.contextPath}/vistas/estudiante/quiz.jsp?cat=1"  class="nav-link">🎮 Juegos</a>
    <a href="${pageContext.request.contextPath}/vistas/estudiante/progreso.jsp"    class="nav-link">📊 Mi Progreso</a>
  </div>
</nav>

<main id="main">
  <nav class="bc" aria-label="Ubicación">
    <a href="${pageContext.request.contextPath}/">🏠 Inicio</a>
    <span class="sep">›</span><span class="actual">Categorías</span>
  </nav>

  <!-- Barra progreso general — REAL desde BD -->
  <div style="background:#fff;border-radius:14px;padding:18px 22px;margin-bottom:26px;box-shadow:var(--sombra);">
    <div class="flex jb ac mb-8">
      <span class="fw7" style="color:var(--azul-adm);">📈 Mi progreso general</span>
      <span style="color:var(--verde);font-weight:700;">${pctGeneral}%</span>
    </div>
    <div class="prog-barra" role="progressbar"
         aria-valuenow="${pctGeneral}" aria-valuemin="0" aria-valuemax="100"
         aria-label="${pctGeneral}% de progreso general">
      <div class="prog-fill verde" data-pct="${pctGeneral}">${pctGeneral}%</div>
    </div>
    <c:if test="${pctGeneral == 0}">
      <p style="font-size:12px;color:#95A5A6;margin-top:8px;">
        🎯 ¡Completa tu primer quiz para ver tu progreso!
      </p>
    </c:if>
  </div>

  <!-- ══ CATEGORÍA 1: PARTES EXTERNAS ══ -->
  <section aria-labelledby="c1">
    <div style="background:var(--verde);border-radius:12px 12px 0 0;padding:14px 20px;display:flex;align-items:center;justify-content:space-between;">
      <h2 id="c1" style="color:#fff;font-size:1.2rem;margin:0;">Categoría 1: Partes Externas del Cuerpo</h2>
      <span style="color:#D5F5E3;font-size:13px;font-weight:700;">${pctCat1}% completado</span>
    </div>
    <div style="border:2px solid var(--verde);border-top:none;border-radius:0 0 12px 12px;padding:20px;margin-bottom:26px;">
      <div class="grid-cats" style="grid-template-columns:repeat(auto-fit,minmax(170px,1fr));">

        <article class="card-cat verde" style="padding:20px 14px;">
          <div class="card-icono verde" style="font-size:34px;" aria-hidden="true">👤</div>
          <h3 style="font-size:1rem;">La Cabeza</h3>
          <p style="font-size:0.82rem;">Ojos, nariz, boca, orejas, cerebro</p>
          <div class="card-acciones">
            <a href="${pageContext.request.contextPath}/vistas/estudiante/quiz.jsp?cat=1&sub=cabeza"
               class="btn btn-verde btn-sm">🎮 Quiz</a>
            <a href="${pageContext.request.contextPath}/vistas/estudiante/visor3d.jsp?p=cabeza"
               class="btn btn-azul btn-sm">🥽 3D</a>
          </div>
        </article>

        <article class="card-cat verde" style="padding:20px 14px;">
          <div class="card-icono verde" style="font-size:34px;" aria-hidden="true">💪</div>
          <h3 style="font-size:1rem;">Extremidades</h3>
          <p style="font-size:0.82rem;">Brazos, piernas, manos, pies</p>
          <div class="card-acciones">
            <a href="${pageContext.request.contextPath}/vistas/estudiante/quiz.jsp?cat=1&sub=extremidades"
               class="btn btn-verde btn-sm">🎮 Quiz</a>
            <a href="${pageContext.request.contextPath}/vistas/estudiante/visor3d.jsp?p=extremidades"
               class="btn btn-azul btn-sm">🥽 3D</a>
          </div>
        </article>

        <article class="card-cat verde" style="padding:20px 14px;">
          <div class="card-icono verde" style="font-size:34px;" aria-hidden="true">🦺</div>
          <h3 style="font-size:1rem;">El Torso</h3>
          <p style="font-size:0.82rem;">Pecho, abdomen, espalda</p>
          <div class="card-acciones">
            <a href="${pageContext.request.contextPath}/vistas/estudiante/quiz.jsp?cat=1&sub=torso"
               class="btn btn-verde btn-sm">🎮 Quiz</a>
            <a href="${pageContext.request.contextPath}/vistas/estudiante/visor3d.jsp?p=torso"
               class="btn btn-azul btn-sm">🥽 3D</a>
          </div>
        </article>

        <article class="card-cat verde" style="padding:20px 14px;">
          <div class="card-icono verde" style="font-size:34px;" aria-hidden="true">🦴</div>
          <h3 style="font-size:1rem;">El Esqueleto</h3>
          <p style="font-size:0.82rem;">Huesos y articulaciones</p>
          <div class="card-acciones">
            <a href="${pageContext.request.contextPath}/vistas/estudiante/quiz.jsp?cat=1&sub=esqueleto"
               class="btn btn-verde btn-sm">🎮 Quiz</a>
            <a href="${pageContext.request.contextPath}/vistas/estudiante/visor3d.jsp?p=esqueleto"
               class="btn btn-azul btn-sm">🥽 3D</a>
          </div>
        </article>

      </div>
    </div>
  </section>

  <!-- ══ CATEGORÍA 2: SISTEMAS DEL CUERPO ══ -->
  <section aria-labelledby="c2">
    <div style="background:var(--rojo);border-radius:12px 12px 0 0;padding:14px 20px;display:flex;align-items:center;justify-content:space-between;">
      <h2 id="c2" style="color:#fff;font-size:1.2rem;margin:0;"> Categoría 2: Sistemas del Cuerpo</h2>
      <span style="color:#FADBD8;font-size:13px;font-weight:700;">${pctCat2}% completado</span>
    </div>
    <div style="border:2px solid var(--rojo);border-top:none;border-radius:0 0 12px 12px;padding:20px;margin-bottom:26px;">
      <div class="grid-cats" style="grid-template-columns:repeat(auto-fit,minmax(170px,1fr));">

        <article class="card-cat rojo" style="padding:20px 14px;">
          <div class="card-icono rojo" style="font-size:34px;" aria-hidden="true">❤️</div>
          <h3 style="font-size:1rem;">Circulatorio</h3>
          <p style="font-size:0.82rem;">Corazón, sangre, venas</p>
          <div class="card-acciones">
            <a href="${pageContext.request.contextPath}/vistas/estudiante/quiz.jsp?cat=2&sub=circulatorio"
               class="btn btn-rojo btn-sm">🎮 Quiz</a>
            <a href="${pageContext.request.contextPath}/vistas/estudiante/visor3d.jsp?p=corazon"
               class="btn btn-azul btn-sm">🥽 3D</a>
          </div>
        </article>

        <article class="card-cat rojo" style="padding:20px 14px;">
          <div class="card-icono rojo" style="font-size:34px;" aria-hidden="true">🩺</div>
          <h3 style="font-size:1rem;">Respiratorio</h3>
          <p style="font-size:0.82rem;">Pulmones, tráquea</p>
          <div class="card-acciones">
            <a href="${pageContext.request.contextPath}/vistas/estudiante/quiz.jsp?cat=2&sub=respiratorio"
               class="btn btn-rojo btn-sm">🎮 Quiz</a>
            <a href="${pageContext.request.contextPath}/vistas/estudiante/visor3d.jsp?p=pulmones"
               class="btn btn-azul btn-sm">🥽 3D</a>
          </div>
        </article>

        <article class="card-cat rojo" style="padding:20px 14px;">
          <div class="card-icono rojo" style="font-size:34px;" aria-hidden="true">🍎</div>
          <h3 style="font-size:1rem;">Digestivo</h3>
          <p style="font-size:0.82rem;">Estómago, intestinos</p>
          <div class="card-acciones">
            <a href="${pageContext.request.contextPath}/vistas/estudiante/quiz.jsp?cat=2&sub=digestivo"
               class="btn btn-rojo btn-sm">🎮 Quiz</a>
            <a href="${pageContext.request.contextPath}/vistas/estudiante/visor3d.jsp?p=digestivo"
               class="btn btn-azul btn-sm">🥽 3D</a>
          </div>
        </article>

      </div>
    </div>
  </section>

  <!-- ══ CATEGORÍA 3: LOS 5 SENTIDOS ══ -->
  <section aria-labelledby="c3">
    <div style="background:var(--morado);border-radius:12px 12px 0 0;padding:14px 20px;display:flex;align-items:center;justify-content:space-between;">
      <h2 id="c3" style="color:#fff;font-size:1.2rem;margin:0;">Categoría 3: Los 5 Sentidos</h2>
      <span style="color:#F4ECF7;font-size:13px;font-weight:700;">${pctCat3}% completado</span>
    </div>
    <div style="border:2px solid var(--morado);border-top:none;border-radius:0 0 12px 12px;padding:20px;margin-bottom:26px;">
      <div class="grid-cats" style="grid-template-columns:repeat(auto-fit,minmax(150px,1fr));">

        <article class="card-cat morado" style="padding:18px 12px;">
          <div class="card-icono morado" style="font-size:32px;" aria-hidden="true">👁️</div>
          <h3 style="font-size:0.95rem;">La Vista</h3>
          <p style="font-size:0.8rem;">Los ojos y cómo vemos</p>
          <div class="card-acciones">
            <a href="${pageContext.request.contextPath}/vistas/estudiante/quiz.jsp?cat=3&sub=vista"
               class="btn btn-morado btn-sm">🎮 Quiz</a>
            <a href="${pageContext.request.contextPath}/vistas/estudiante/visor3d.jsp?p=vista"
               class="btn btn-azul btn-sm">🥽 3D</a>
          </div>
        </article>

        <article class="card-cat morado" style="padding:18px 12px;">
          <div class="card-icono morado" style="font-size:32px;" aria-hidden="true">👂</div>
          <h3 style="font-size:0.95rem;">El Oído</h3>
          <p style="font-size:0.8rem;">Las orejas y cómo escuchamos</p>
          <div class="card-acciones">
            <a href="${pageContext.request.contextPath}/vistas/estudiante/quiz.jsp?cat=3&sub=oido"
               class="btn btn-morado btn-sm">🎮 Quiz</a>
            <a href="${pageContext.request.contextPath}/vistas/estudiante/visor3d.jsp?p=oido"
               class="btn btn-azul btn-sm">🥽 3D</a>
          </div>
        </article>

        <article class="card-cat morado" style="padding:18px 12px;">
          <div class="card-icono morado" style="font-size:32px;" aria-hidden="true">👅</div>
          <h3 style="font-size:0.95rem;">El Gusto</h3>
          <p style="font-size:0.8rem;">La lengua y los sabores</p>
          <div class="card-acciones">
            <a href="${pageContext.request.contextPath}/vistas/estudiante/quiz.jsp?cat=3&sub=gusto"
               class="btn btn-morado btn-sm">🎮 Quiz</a>
            <a href="${pageContext.request.contextPath}/vistas/estudiante/visor3d.jsp?p=gusto"
               class="btn btn-azul btn-sm">🥽 3D</a>
          </div>
        </article>

        <article class="card-cat morado" style="padding:18px 12px;">
          <div class="card-icono morado" style="font-size:32px;" aria-hidden="true">👃</div>
          <h3 style="font-size:0.95rem;">El Olfato</h3>
          <p style="font-size:0.8rem;">La nariz y los olores</p>
          <div class="card-acciones">
            <a href="${pageContext.request.contextPath}/vistas/estudiante/quiz.jsp?cat=3&sub=olfato"
               class="btn btn-morado btn-sm">🎮 Quiz</a>
            <a href="${pageContext.request.contextPath}/vistas/estudiante/visor3d.jsp?p=olfato"
               class="btn btn-azul btn-sm">🥽 3D</a>
          </div>
        </article>

        <article class="card-cat morado" style="padding:18px 12px;">
          <div class="card-icono morado" style="font-size:32px;" aria-hidden="true">🖐️</div>
          <h3 style="font-size:0.95rem;">El Tacto</h3>
          <p style="font-size:0.8rem;">La piel y lo que sentimos</p>
          <div class="card-acciones">
            <a href="${pageContext.request.contextPath}/vistas/estudiante/quiz.jsp?cat=3&sub=tacto"
               class="btn btn-morado btn-sm">🎮 Quiz</a>
            <a href="${pageContext.request.contextPath}/vistas/estudiante/visor3d.jsp?p=tacto"
               class="btn btn-azul btn-sm">🥽 3D</a>
          </div>
        </article>

      </div>
    </div>
  </section>

</main>

<footer class="site-footer">
  <p>© 2025 Kids Cuerpo Humano &nbsp;|&nbsp; ODS 4 — Educación de Calidad</p>
</footer>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
