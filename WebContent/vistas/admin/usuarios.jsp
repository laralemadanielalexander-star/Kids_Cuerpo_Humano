<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:if test="${empty sessionScope.usuarioPerfil or sessionScope.usuarioPerfil!='admin'}"><c:redirect url="/vistas/login.jsp"/></c:if>
<%
  if(request.getAttribute("listaUsuarios")==null){
    request.setAttribute("listaUsuarios", new dao.UsuarioDAO().listar());
  }
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Gestión Usuarios — Kids Cuerpo Humano</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;700;800;900&family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
  <style>
    /* Modal propio — no depende de main.js */
    .mi-overlay {
      position: fixed;
      inset: 0;
      background: rgba(0,0,0,0.6);
      display: flex;
      align-items: center;
      justify-content: center;
      z-index: 9999;
      padding: 20px;
    }
    .mi-modal {
      background: #fff;
      border-radius: 14px;
      padding: 30px;
      max-width: 460px;
      width: 100%;
      box-shadow: 0 20px 60px rgba(0,0,0,0.3);
      animation: aparecer .25s ease;
    }
    @keyframes aparecer {
      from { transform: scale(0.92); opacity: 0; }
      to   { transform: scale(1);    opacity: 1; }
    }
    .mi-modal h3 { margin-bottom: 14px; color: #1A5276; }
    .mi-modal p  { margin-bottom: 20px; color: #7F8C8D; font-size:14px; }
    .mi-pie { display: flex; gap: 12px; justify-content: flex-end; margin-top: 20px; }
    .mi-campo { margin-bottom: 16px; }
    .mi-campo label { display: block; font-weight: 700; font-size: 14px; margin-bottom: 6px; color: #2C3E50; }
    .mi-campo input, .mi-campo select {
      width: 100%; padding: 10px 14px;
      border: 2px solid #BDC3C7; border-radius: 10px;
      font-size: 14px; font-family: 'Poppins', sans-serif;
    }
    .mi-campo input:focus, .mi-campo select:focus {
      outline: none; border-color: #27AE60;
      box-shadow: 0 0 0 3px rgba(39,174,96,0.15);
    }
  </style>
</head>
<body>
<a href="#main" class="skip-link">Ir al contenido</a>

<header class="site-header">
  <div class="header-inner">
    <a href="${pageContext.request.contextPath}/" class="logo-area">
      <span style="font-size:40px;" aria-hidden="true">🧠</span>
      <div>
        <span class="logo-nombre">Kids Cuerpo Humano</span>
        <span class="logo-slogan">Administración</span>
      </div>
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
    <a href="${pageContext.request.contextPath}/admin"                       class="sidebar-link activo">👥 Usuarios</a>
    <a href="${pageContext.request.contextPath}/vistas/admin/bitacora.jsp"   class="sidebar-link">📋 Bitácora</a>
  </aside>

  <section class="admin-main">
    <nav class="bc" aria-label="Ubicación">
      <a href="${pageContext.request.contextPath}/vistas/admin/dashboard.jsp">🏠 Dashboard</a>
      <span class="sep">›</span>
      <span class="actual">Gestión de Usuarios</span>
    </nav>

    <!-- Mensaje flash -->
    <c:if test="${not empty sessionScope.msg}">
      <div class="alerta exito" role="alert">${sessionScope.msg}</div>
      <c:remove var="msg" scope="session"/>
    </c:if>

    <div class="flex jb ac mb-16">
      <h2 style="color:var(--azul-adm);">👥 Gestión de Usuarios</h2>
      <!-- Botón abre modal directamente con onclick inline -->
      <button class="btn btn-verde btn-sm"
              onclick="document.getElementById('m-nuevo').style.display='flex'"
              aria-label="Agregar nuevo usuario">
        ➕ Nuevo Usuario
      </button>
    </div>

    <!-- Buscador -->
    <div style="max-width:380px;margin-bottom:14px;">
      <input type="text"
             placeholder="🔍 Buscar usuario..."
             oninput="filtrar(this.value)"
             aria-label="Buscar usuario"
             style="width:100%;padding:9px 14px;border:2px solid var(--gris-brd);border-radius:20px;font-size:13px;">
    </div>

    <!-- Tabla -->
    <div style="overflow-x:auto;">
      <table class="tabla" id="t-usuarios" aria-label="Lista de usuarios">
        <thead>
          <tr>
            <th>#</th>
            <th>Nombre</th>
            <th>Correo</th>
            <th>Perfil</th>
            <th>Estado</th>
            <th>Registro</th>
            <th>Acciones</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="u" items="${listaUsuarios}">
            <tr class="${u.estado=='bloqueado'?'bloqueado':''}">
              <td>${u.id}</td>
              <td><strong>${u.nombre}</strong></td>
              <td>${u.correo}</td>
              <td>
                <c:choose>
                  <c:when test="${u.perfil=='admin'}">
                    <span class="badge admin">🔑 Admin</span>
                  </c:when>
                  <c:otherwise>
                    <span class="badge estudiante">🎓 Estudiante</span>
                  </c:otherwise>
                </c:choose>
              </td>
              <td>
                <c:choose>
                  <c:when test="${u.estado=='activo'}">
                    <span class="badge activo">✅ Activo</span>
                  </c:when>
                  <c:otherwise>
                    <span class="badge bloqueado">🔴 Bloqueado</span>
                  </c:otherwise>
                </c:choose>
              </td>
              <td style="font-size:12px;">${u.fechaRegistro}</td>
              <td>
                <div class="acciones">
                  <!-- Editar -->
                  <button class="btn btn-azul btn-sm"
                          onclick="abrirEditar(${u.id},'${u.nombre}','${u.correo}','${u.perfil}')"
                          aria-label="Editar a ${u.nombre}">✏️</button>
                  <!-- Bloquear / Activar -->
                  <c:choose>
                    <c:when test="${u.estado=='activo'}">
                      <button class="btn btn-naranja btn-sm"
                              onclick="confirmar('bloquear',${u.id},'${u.nombre}')"
                              aria-label="Bloquear a ${u.nombre}">🔒</button>
                    </c:when>
                    <c:otherwise>
                      <button class="btn btn-verde btn-sm"
                              onclick="confirmar('activar',${u.id},'${u.nombre}')"
                              aria-label="Activar a ${u.nombre}">🔓</button>
                    </c:otherwise>
                  </c:choose>
                  <!-- Eliminar -->
                  <button class="btn btn-rojo btn-sm"
                          onclick="confirmar('eliminar',${u.id},'${u.nombre}')"
                          aria-label="Eliminar a ${u.nombre}">🗑️</button>
                </div>
              </td>
            </tr>
          </c:forEach>
          <c:if test="${empty listaUsuarios}">
            <tr>
              <td colspan="7" class="tc c-gris" style="padding:24px;">
                No hay usuarios registrados.
              </td>
            </tr>
          </c:if>
        </tbody>
      </table>
    </div>
  </section>
</div>

<!-- ══════════════════════════════════════════
     MODAL: NUEVO USUARIO
     ══════════════════════════════════════════ -->
<div class="mi-overlay" id="m-nuevo" style="display:none;"
     role="dialog" aria-modal="true" aria-labelledby="t-nuevo"
     onclick="if(event.target===this)this.style.display='none'">
  <div class="mi-modal">
    <h3 id="t-nuevo">➕ Nuevo Usuario</h3>
    <form action="${pageContext.request.contextPath}/registro" method="post">

      <input type="hidden" name="origen" value="admin">

      <div class="mi-campo">
        <label for="n-nombre">Nombre completo *</label>
        <input type="text" id="n-nombre" name="nombre"
               placeholder="Ej: María García" required autofocus>
      </div>
      <div class="mi-campo">
        <label for="n-correo">Correo electrónico *</label>
        <input type="email" id="n-correo" name="correo"
               placeholder="correo@ejemplo.com" required>
      </div>
      <div class="mi-campo">
        <label for="n-clave">Contraseña * <small style="color:#7F8C8D;">(mínimo 8 caracteres)</small></label>
        <input type="password" id="n-clave" name="clave"
               minlength="8" placeholder="Mínimo 8 caracteres" required>
      </div>
      <div class="mi-campo">
        <label for="n-clave2">Confirmar contraseña *</label>
        <input type="password" id="n-clave2" name="clave2"
               minlength="8" placeholder="Repite la contraseña" required>
      </div>

      <div class="mi-pie">
        <button type="button" class="btn btn-gris"
                onclick="document.getElementById('m-nuevo').style.display='none'">
          Cancelar
        </button>
        <button type="submit" class="btn btn-verde">✅ Crear Usuario</button>
      </div>
    </form>
  </div>
</div>

<!-- ══════════════════════════════════════════
     MODAL: CONFIRMAR ACCIÓN
     ══════════════════════════════════════════ -->
<div class="mi-overlay" id="m-accion" style="display:none;"
     role="dialog" aria-modal="true" aria-labelledby="t-accion"
     onclick="if(event.target===this)this.style.display='none'">
  <div class="mi-modal">
    <h3 id="t-accion">⚠️ Confirmar acción</h3>
    <p id="m-accion-p"></p>
    <form action="${pageContext.request.contextPath}/admin" method="post">
      <input type="hidden" name="accion" id="i-accion">
      <input type="hidden" name="id"     id="i-id">
      <div class="mi-pie">
        <button type="button" class="btn btn-gris"
                onclick="document.getElementById('m-accion').style.display='none'">
          Cancelar
        </button>
        <button type="submit" class="btn btn-rojo" id="btn-conf">Confirmar</button>
      </div>
    </form>
  </div>
</div>

<!-- ══════════════════════════════════════════
     MODAL: EDITAR USUARIO
     ══════════════════════════════════════════ -->
<div class="mi-overlay" id="m-editar" style="display:none;"
     role="dialog" aria-modal="true" aria-labelledby="t-editar"
     onclick="if(event.target===this)this.style.display='none'">
  <div class="mi-modal">
    <h3 id="t-editar">✏️ Editar Usuario</h3>
    <form action="${pageContext.request.contextPath}/admin" method="post">
      <input type="hidden" name="accion" value="actualizar">
      <input type="hidden" name="id"     id="e-id">
      <div class="mi-campo">
        <label for="e-nombre">Nombre</label>
        <input type="text" id="e-nombre" name="nombre" required>
      </div>
      <div class="mi-campo">
        <label for="e-correo">Correo</label>
        <input type="email" id="e-correo" name="correo" required>
      </div>
      <div class="mi-campo">
        <label for="e-perfil">Perfil</label>
        <select id="e-perfil" name="perfil">
          <option value="estudiante">🎓 Estudiante</option>
          <option value="admin">🔑 Admin</option>
        </select>
      </div>
      <div class="mi-pie">
        <button type="button" class="btn btn-gris"
                onclick="document.getElementById('m-editar').style.display='none'">
          Cancelar
        </button>
        <button type="submit" class="btn btn-verde">💾 Guardar</button>
      </div>
    </form>
  </div>
</div>

<footer class="site-footer">
  <p>© 2025 Kids Cuerpo Humano &nbsp;|&nbsp; Administración</p>
</footer>

<script src="${pageContext.request.contextPath}/js/main.js"></script>
<script>
// Confirmar acción (bloquear, activar, eliminar)
function confirmar(accion, id, nombre) {
  const msgs = {
    bloquear: '¿Bloquear a <strong>' + nombre + '</strong>? No podrá ingresar al sistema.',
    activar:  '¿Activar a <strong>'  + nombre + '</strong>? Podrá ingresar de nuevo.',
    eliminar: '¿Eliminar a <strong>' + nombre + '</strong> permanentemente? No se puede deshacer.'
  };
  document.getElementById('m-accion-p').innerHTML = msgs[accion] || '¿Confirmar?';
  document.getElementById('i-accion').value = accion;
  document.getElementById('i-id').value     = id;
  document.getElementById('btn-conf').className =
    accion === 'eliminar' ? 'btn btn-rojo' : 'btn btn-verde';
  document.getElementById('m-accion').style.display = 'flex';
}

// Abrir modal editar con datos del usuario
function abrirEditar(id, nombre, correo, perfil) {
  document.getElementById('e-id').value     = id;
  document.getElementById('e-nombre').value = nombre;
  document.getElementById('e-correo').value = correo;
  document.getElementById('e-perfil').value = perfil;
  document.getElementById('m-editar').style.display = 'flex';
}

// Cerrar modales con tecla Escape
document.addEventListener('keydown', function(e) {
  if (e.key === 'Escape') {
    document.getElementById('m-nuevo').style.display  = 'none';
    document.getElementById('m-accion').style.display = 'none';
    document.getElementById('m-editar').style.display = 'none';
  }
});

// Filtrar tabla
function filtrar(texto) {
  const filas = document.querySelectorAll('#t-usuarios tbody tr');
  filas.forEach(function(fila) {
    fila.style.display =
      fila.textContent.toLowerCase().includes(texto.toLowerCase()) ? '' : 'none';
  });
}
</script>
</body>
</html>
