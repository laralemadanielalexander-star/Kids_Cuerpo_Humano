<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:if test="${empty sessionScope.usuarioPerfil}"><c:redirect url="/vistas/login.jsp"/></c:if>
<%
    int usuarioId   = 0;
    int pctGeneral  = 0;
    int pctCat1     = 0;
    int pctCat2     = 0;
    int pctCat3     = 0;
    int totalPuntos = 0;
    String nivel    = "🌱 Principiante";

    try {
        Object uid = session.getAttribute("usuarioId");
        if(uid != null){
            usuarioId = (int) uid;

            // Total de puntos
            try(java.sql.Connection con = util.Conexion.get();
                java.sql.PreparedStatement ps = con.prepareStatement(
                    "SELECT COALESCE(SUM(puntos),0) FROM puntajes WHERE usuario_id=?")){
                ps.setInt(1, usuarioId);
                java.sql.ResultSet rs = ps.executeQuery();
                if(rs.next()) totalPuntos = rs.getInt(1);
            }

            // Porcentaje general — max 1200 pts (12 temas x 10 preguntas x 10pts)
            pctGeneral = Math.min(100, (totalPuntos * 100) / 1200);

            // Porcentaje por categoría
            // Cat 1 max=400, Cat 2 max=300, Cat 3 max=500
            int[] maxCat = {0, 400, 300, 500};
            for(int cat=1; cat<=3; cat++){
                try(java.sql.Connection con = util.Conexion.get();
                    java.sql.PreparedStatement ps = con.prepareStatement(
                        "SELECT COALESCE(SUM(puntos),0) FROM puntajes WHERE usuario_id=? AND categoria_id=?")){
                    ps.setInt(1, usuarioId);
                    ps.setInt(2, cat);
                    java.sql.ResultSet rs = ps.executeQuery();
                    if(rs.next()){
                        int p = rs.getInt(1);
                        int pct = Math.min(100, (p*100)/maxCat[cat]);
                        if(cat==1) pctCat1=pct;
                        if(cat==2) pctCat2=pct;
                        if(cat==3) pctCat3=pct;
                    }
                }
            }

            if(totalPuntos>=500)      nivel="🏆 Maestro";
            else if(totalPuntos>=200) nivel="🌟 Explorador";
            else if(totalPuntos>=50)  nivel="📚 Aprendiz";
        }
    } catch(Exception ex){ ex.printStackTrace(); }

    request.setAttribute("pctGeneral",  pctGeneral);
    request.setAttribute("pctCat1",     pctCat1);
    request.setAttribute("pctCat2",     pctCat2);
    request.setAttribute("pctCat3",     pctCat3);
    request.setAttribute("totalPuntos", totalPuntos);
    request.setAttribute("nivel",       nivel);
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Mi Progreso — Kids Cuerpo Humano</title>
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
      <div><span class="logo-nombre">Kids Cuerpo Humano</span></div>
    </a>
    <div class="header-usuario">
      <span>⭐ ${totalPuntos} pts</span>
      <span>👤 ${sessionScope.usuarioNombre}</span>
      <a href="${pageContext.request.contextPath}/logout" class="btn-salir">🚪 Salir</a>
    </div>
  </div>
</header>

<nav class="site-nav" aria-label="Menú">
  <div class="nav-inner">
    <a href="${pageContext.request.contextPath}/vistas/estudiante/categorias.jsp" class="nav-link">📚 Categorías</a>
    <a href="${pageContext.request.contextPath}/vistas/estudiante/quiz.jsp?cat=1"  class="nav-link">🎮 Juegos</a>
    <a href="${pageContext.request.contextPath}/vistas/estudiante/progreso.jsp"    class="nav-link activo">📊 Mi Progreso</a>
  </div>
</nav>

<main id="main">

  <!-- Avatar -->
  <div style="background:linear-gradient(135deg,#D5F5E3,#EBF5FB);border-radius:16px;padding:26px;margin-bottom:22px;display:flex;align-items:center;gap:22px;flex-wrap:wrap;">
    <div style="background:#D5F5E3;border-radius:50%;width:90px;height:90px;display:flex;align-items:center;justify-content:center;font-size:50px;flex-shrink:0;">🧒</div>
    <div style="flex:1;">
      <h2 style="color:var(--azul-adm);margin-bottom:6px;">${sessionScope.usuarioNombre}</h2>
      <p style="color:#7F8C8D;font-size:14px;margin-bottom:10px;">${nivel} &nbsp;|&nbsp; ⭐ ${totalPuntos} puntos totales</p>
      <div style="font-size:22px;">
        <c:choose>
          <c:when test="${totalPuntos == 0}">
            <span style="font-size:13px;color:#95A5A6;">🎯 Completa quizzes para ganar medallas y puntos</span>
          </c:when>
          <c:otherwise>
           <c:if test="${totalPuntos >= 10}">
  <span style="background:#CD7F32;color:#fff;padding:4px 10px;border-radius:20px;font-size:13px;font-weight:700;margin:2px;">&#x1F949; Bronce</span>
</c:if>
<c:if test="${totalPuntos >= 100}">
  <span style="background:#C0C0C0;color:#fff;padding:4px 10px;border-radius:20px;font-size:13px;font-weight:700;margin:2px;">&#x1F948; Plata</span>
</c:if>
<c:if test="${totalPuntos >= 300}">
  <span style="background:#FFD700;color:#fff;padding:4px 10px;border-radius:20px;font-size:13px;font-weight:700;margin:2px;">&#x1F947; Oro</span>
</c:if>
<c:if test="${totalPuntos >= 500}">
  <span style="background:#8E44AD;color:#fff;padding:4px 10px;border-radius:20px;font-size:13px;font-weight:700;margin:2px;">&#x1F3C6; Maestro</span>
</c:if>
          </c:otherwise>
        </c:choose>
      </div>
    </div>
    <!-- Progreso general -->
    <div style="flex:1;min-width:220px;">
      <div class="flex jb mb-8">
        <span class="fw7" style="color:var(--azul-adm);">📈 Progreso general</span>
        <span style="color:var(--verde);font-weight:700;">${pctGeneral}%</span>
      </div>
      <div class="prog-barra" role="progressbar" aria-valuenow="${pctGeneral}" aria-valuemin="0" aria-valuemax="100">
        <div class="prog-fill verde" data-pct="${pctGeneral}">
          <c:if test="${pctGeneral > 10}">${pctGeneral}%</c:if>
        </div>
      </div>
      <c:if test="${pctGeneral == 0}">
        <p style="font-size:12px;color:#95A5A6;margin-top:6px;">¡Juega un quiz para comenzar!</p>
      </c:if>
    </div>
  </div>

  <!-- Progreso por categoría -->
  <div style="background:#fff;border-radius:16px;padding:22px;box-shadow:var(--sombra);margin-bottom:22px;">
    <h3 style="color:var(--azul-adm);margin-bottom:18px;">📊 Progreso por Categoría</h3>

    <div class="flex jb mb-8"><span class="fw7">🧍 Partes Externas</span><span class="c-verde fw7">${pctCat1}%</span></div>
    <div class="prog-barra" role="progressbar" aria-valuenow="${pctCat1}" aria-valuemin="0" aria-valuemax="100">
      <div class="prog-fill verde" data-pct="${pctCat1}"><c:if test="${pctCat1>10}">${pctCat1}%</c:if></div>
    </div>

    <div class="flex jb mb-8" style="margin-top:14px;"><span class="fw7">🫀 Sistemas del Cuerpo</span><span style="color:var(--rojo);" class="fw7">${pctCat2}%</span></div>
    <div class="prog-barra" role="progressbar" aria-valuenow="${pctCat2}" aria-valuemin="0" aria-valuemax="100">
      <div class="prog-fill rojo" data-pct="${pctCat2}"><c:if test="${pctCat2>10}">${pctCat2}%</c:if></div>
    </div>

    <div class="flex jb mb-8" style="margin-top:14px;"><span class="fw7">👁️ Los 5 Sentidos</span><span style="color:var(--morado);" class="fw7">${pctCat3}%</span></div>
    <div class="prog-barra" role="progressbar" aria-valuenow="${pctCat3}" aria-valuemin="0" aria-valuemax="100">
      <div class="prog-fill morado" data-pct="${pctCat3}"><c:if test="${pctCat3>10}">${pctCat3}%</c:if></div>
    </div>
  </div>

  <!-- Ranking -->
  <div style="background:#fff;border-radius:16px;padding:22px;box-shadow:var(--sombra);">
    <h3 style="color:var(--azul-adm);margin-bottom:16px;">🏆 Tabla de Líderes</h3>
    <%
        java.util.List<java.util.Map<String,Object>> ranking = new java.util.ArrayList<>();
        try(java.sql.Connection con = util.Conexion.get();
            java.sql.PreparedStatement ps = con.prepareStatement(
                "SELECT u.nombre, COALESCE(SUM(p.puntos),0) AS total " +
                "FROM usuarios u LEFT JOIN puntajes p ON u.id=p.usuario_id " +
                "WHERE u.perfil='estudiante' " +
                "GROUP BY u.id,u.nombre ORDER BY total DESC LIMIT 10")){
            java.sql.ResultSet rs = ps.executeQuery();
            while(rs.next()){
                java.util.Map<String,Object> f = new java.util.LinkedHashMap<>();
                f.put("nombre", rs.getString("nombre"));
                f.put("puntos", rs.getInt("total"));
                ranking.add(f);
            }
        } catch(Exception ex){ ex.printStackTrace(); }
        request.setAttribute("ranking",  ranking);
        request.setAttribute("miNombre", session.getAttribute("usuarioNombre"));
    %>
    <div style="overflow-x:auto;">
      <table class="ranking" aria-label="Tabla de clasificación">
        <thead><tr><th>#</th><th>Estudiante</th><th>Puntos</th><th>Nivel</th></tr></thead>
        <tbody>
          <c:forEach var="f" items="${ranking}" varStatus="st">
            <tr class="${f.nombre == miNombre ? 'yo' : ''}">
              <td class="pos">
                <c:choose>
                  <c:when test="${st.index==0}">🥇 1</c:when>
                  <c:when test="${st.index==1}">🥈 2</c:when>
                  <c:when test="${st.index==2}">🥉 3</c:when>
                  <c:otherwise>${st.index+1}</c:otherwise>
                </c:choose>
                <c:if test="${f.nombre == miNombre}"> ← Tú</c:if>
              </td>
              <td><strong>${f.nombre}</strong></td>
              <td>⭐ ${f.puntos}</td>
              <td>
                <c:choose>
                  <c:when test="${f.puntos>=500}">🏆 Maestro</c:when>
                  <c:when test="${f.puntos>=200}">🌟 Explorador</c:when>
                  <c:when test="${f.puntos>=50}">📚 Aprendiz</c:when>
                  <c:otherwise>🌱 Principiante</c:otherwise>
                </c:choose>
              </td>
            </tr>
          </c:forEach>
          <c:if test="${empty ranking}">
            <tr><td colspan="4" class="tc c-gris" style="padding:24px;">¡Sé el primero! Completa un quiz.</td></tr>
          </c:if>
        </tbody>
      </table>
    </div>
    <div class="tc mt-20">
      <a href="${pageContext.request.contextPath}/vistas/estudiante/categorias.jsp" class="btn btn-verde">📚 Seguir aprendiendo</a>
    </div>
  </div>

</main>

<footer class="site-footer"><p>© 2025 Kids Cuerpo Humano &nbsp;|&nbsp; ODS 4</p></footer>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
</body>
</html>
