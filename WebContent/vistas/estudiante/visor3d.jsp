<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<c:if test="${empty sessionScope.usuarioPerfil}"><c:redirect url="/vistas/login.jsp"/></c:if>
<%
    String parte = request.getParameter("p");
    if (parte == null) parte = "corazon";

    String titulo = "", desc = "", info = "", modelo = "", color = "";

    switch (parte) {
        case "corazon":
            titulo = "El Corazón ❤️";
            desc   = "El corazón es un músculo del tamaño de tu puño que late unas 100,000 veces al día. Bombea sangre a todo el cuerpo a través de arterias y venas.";
            info   = "Aurículas derecha e izquierda, ventrículos, aorta, arteria pulmonar, válvulas mitral y tricúspide.";
            modelo = "corazon.glb";
            color  = "#E74C3C";
            break;
        case "cerebro":
            titulo = "El Cerebro 🧠";
            desc   = "El cerebro controla el pensamiento, la memoria, los movimientos y todas las funciones del cuerpo. Tiene más de 86,000 millones de neuronas.";
            info   = "Córtex cerebral, cerebelo, tronco encefálico, hipocampo, lóbulos frontal, parietal, temporal y occipital.";
            modelo = "cerebro.glb";
            color  = "#8E44AD";
            break;
        case "pulmones":
            titulo = "Los Pulmones 🩺";
            desc   = "Los pulmones absorben oxígeno del aire y expulsan dióxido de carbono. Una persona respira unas 20,000 veces al día.";
            info   = "Lóbulos pulmonares, bronquios, bronquiolos, alvéolos, pleura, tráquea.";
            modelo = "pulmones.glb";
            color  = "#2980B9";
            break;
        case "esqueleto":
            titulo = "El Esqueleto 🦴";
            desc   = "El esqueleto humano adulto tiene 206 huesos. Protege órganos vitales y produce células sanguíneas en la médula ósea.";
            info   = "Cráneo, columna vertebral, costillas, esternón, pelvis, fémur, tibia, húmero.";
            modelo = "esqueleto.glb";
            color  = "#F39C12";
            break;
        case "cabeza":
            titulo = "La Cabeza 👤";
            desc   = "La cabeza contiene el cerebro y los órganos de los sentidos. El cráneo tiene 22 huesos que protegen al cerebro.";
            info   = "Cráneo, mandíbula, maxilar, órbitas oculares, senos nasales, pómulos.";
            modelo = "cabeza.glb";
            color  = "#27AE60";
            break;
        case "torso":
            titulo = "El Torso 🦺";
            desc   = "El torso protege órganos vitales como el corazón, pulmones, estómago e intestinos dentro de la caja torácica y el abdomen.";
            info   = "Costillas (12 pares), esternón, columna dorsal, diafragma, clavícula.";
            modelo = "torso.glb";
            color  = "#16A085";
            break;
        case "extremidades":
            titulo = "Extremidades 💪";
            desc   = "Las extremidades nos permiten movernos, agarrar objetos y desplazarnos. Brazos y piernas tienen múltiples huesos articulados.";
            info   = "Húmero, radio, cúbito (brazo), fémur, tibia, peroné (pierna), carpos, falanges.";
            modelo = "extremidades.glb";
            color  = "#D35400";
            break;
        case "digestivo":
            titulo = "Sistema Digestivo 🍎";
            desc   = "El sistema digestivo transforma la comida en nutrientes. Empieza en la boca y termina en el intestino grueso, ¡mide casi 9 metros!";
            info   = "Boca, esófago, estómago, intestino delgado (6-7m), intestino grueso, hígado, páncreas.";
            modelo = "digestivo.glb";
            color  = "#E67E22";
            break;
        case "vista":
            titulo = "La Vista 👁️";
            desc   = "Los ojos captan la luz y la convierten en señales que el cerebro interpreta como imágenes. Podemos ver hasta 10 millones de colores.";
            info   = "Córnea, pupila, iris, cristalino, retina, nervio óptico, humor vítreo.";
            modelo = "vista.glb";
            color  = "#2980B9";
            break;
        case "oido":
            titulo = "El Oído 👂";
            desc   = "El oído capta las ondas de sonido y las transforma en señales para el cerebro. También nos ayuda a mantener el equilibrio.";
            info   = "Pabellón auricular, tímpano, martillo, yunque, estribo, cóclea, nervio auditivo.";
            modelo = "oido.glb";
            color  = "#8E44AD";
            break;
        case "gusto":
            titulo = "El Gusto 👅";
            desc   = "La lengua tiene unas 10,000 papilas gustativas que detectan 5 sabores: dulce, salado, amargo, ácido y umami.";
            info   = "Lengua, papilas gustativas, saliva, nervios gustativos, cerebro.";
            modelo = "gusto.glb";
            color  = "#E74C3C";
            break;
        case "olfato":
            titulo = "El Olfato 👃";
            desc   = "La nariz puede reconocer más de un millón de olores diferentes. El olfato está muy relacionado con la memoria y las emociones.";
            info   = "Fosas nasales, mucosa olfativa, receptores olfativos, bulbo olfatorio, nervio olfatorio.";
            modelo = "olfato.glb";
            color  = "#27AE60";
            break;
        case "tacto":
            titulo = "El Tacto 🖐️";
            desc   = "La piel es el órgano más grande del cuerpo. Sus receptores detectan calor, frío, presión, textura y dolor.";
            info   = "Epidermis, dermis, hipodermis, receptores de presión, temperatura y dolor, terminaciones nerviosas.";
            modelo = "tacto.glb";
            color  = "#F39C12";
            break;
        default:
            titulo = "Cuerpo Humano 🧬";
            desc   = "Explora las partes del cuerpo humano en 3D interactivo.";
            info   = "Selecciona una parte del menú para explorar.";
            modelo = "esqueleto.glb";
            color  = "#27AE60";
    }

    // Videos de YouTube en español para niños — uno diferente por cada parte
    java.util.Map<String,String> videoIds = new java.util.HashMap<>();
    videoIds.put("corazon",      "ZzATGDMNKYw");  // El corazón para niños
    videoIds.put("cerebro",      "X6TFvnHo4dM");  // El cerebro para niños
    videoIds.put("pulmones",     "Wq_bPoRTn7I");  // Los pulmones para niños
    videoIds.put("esqueleto",    "qBNb8FwOlzQ");  // El esqueleto para niños
    videoIds.put("cabeza",       "k_NOnprvcew");  // La cabeza para niños
    videoIds.put("torso",        "G8DLBq_pwGA");  // El torso para niños
    videoIds.put("extremidades", "UDNJ8SvT8Dw");  // Extremidades para niños
    videoIds.put("digestivo",    "_jbw0FxnaQE");  // Sistema digestivo para niños
    videoIds.put("vista",        "SzGNEXJ-Auc");  // La vista para niños
    videoIds.put("oido",         "RGypVuzAqkc");  // El oído para niños
    videoIds.put("gusto",        "982sliAnKNc");  // El gusto para niños
    videoIds.put("olfato",       "-kqA6_mVH6Y");  // El olfato para niños
    videoIds.put("tacto",        "IydIC1wf94M");  // El tacto para niños
    String vid = videoIds.getOrDefault(parte, "OOhS3gPkHMc");

    request.setAttribute("titulo", titulo);
    request.setAttribute("desc",   desc);
    request.setAttribute("info",   info);
    request.setAttribute("modelo", modelo);
    request.setAttribute("color",  color);
    request.setAttribute("parte",  parte);
    request.setAttribute("vid",    vid);
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>${titulo} — Visor 3D</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;700;800;900&family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
  <style>
    #canvas3d {
      width: 100%;
      height: 430px;
      border-radius: 12px 12px 0 0;
      display: block;
      background: linear-gradient(135deg, #0A0E27 0%, #1a1a2e 100%);
      cursor: grab;
    }
    #canvas3d:active { cursor: grabbing; }
    .visor-ctrl {
      background: #0D1B2A;
      border-radius: 0 0 12px 12px;
      padding: 12px 16px;
      display: flex;
      gap: 10px;
      flex-wrap: wrap;
      align-items: center;
    }
    .panel-info {
      background: #fff;
      border-radius: 14px;
      padding: 22px;
      box-shadow: 0 4px 20px rgba(0,0,0,0.10);
    }
    .btn-parte {
      padding: 7px 13px;
      border-radius: 20px;
      border: 2px solid #ECF0F1;
      background: #F8F9FA;
      font-size: 12px;
      font-weight: 700;
      cursor: pointer;
      text-decoration: none;
      color: #2C3E50;
      transition: all 0.3s;
      font-family: 'Nunito', sans-serif;
      display: inline-block;
      margin: 3px 2px;
    }
    .btn-parte:hover  { border-color:#27AE60; background:#D5F5E3; color:#1E8449; text-decoration:none; }
    .btn-parte.activo { background:#27AE60; border-color:#27AE60; color:#fff; }
    .info-verde { background:#D5F5E3; border-radius:10px; padding:12px; margin:12px 0; }
    .vbtn { padding:8px 16px; border-radius:20px; border:none; font-size:13px; font-family:'Nunito',sans-serif; font-weight:700; cursor:pointer; transition:all .3s; }
    .vbtn:hover { opacity:0.85; transform:translateY(-1px); }
    #loading-3d {
      position: absolute;
      top: 50%; left: 50%;
      transform: translate(-50%, -50%);
      color: #AED6F1;
      text-align: center;
      font-family: 'Nunito', sans-serif;
    }
    .spinner {
      width: 50px; height: 50px;
      border: 4px solid rgba(255,255,255,0.1);
      border-top: 4px solid #27AE60;
      border-radius: 50%;
      animation: spin 1s linear infinite;
      margin: 0 auto 12px;
    }
    @keyframes spin { to { transform: rotate(360deg); } }
    .visor-wrap { position: relative; }
    .sec-titulo-partes { font-size:12px; color:#1A5276; font-weight:700; display:block; margin: 10px 0 4px; }
  </style>
</head>
<body>

<a href="#main" class="skip-link">Ir al contenido</a>

<header class="site-header">
  <div class="header-inner">
    <a href="${pageContext.request.contextPath}/" class="logo-area">
      <span style="font-size:36px;" aria-hidden="true">🧠</span>
      <div>
        <span class="logo-nombre">Kids Cuerpo Humano</span>
        <span class="logo-slogan">🥽 Visor 3D Interactivo</span>
      </div>
    </a>
    <div class="header-usuario">
      <span>👤 ${sessionScope.usuarioNombre}</span>
      <a href="${pageContext.request.contextPath}/logout" class="btn-salir">🚪 Salir</a>
    </div>
  </div>
</header>

<nav class="site-nav" aria-label="Menú">
  <div class="nav-inner">
    <a href="${pageContext.request.contextPath}/vistas/estudiante/categorias.jsp" class="nav-link">📚 Categorías</a>
    <a href="${pageContext.request.contextPath}/vistas/estudiante/quiz.jsp?cat=1"  class="nav-link">🎮 Juegos</a>
    <a href="${pageContext.request.contextPath}/vistas/estudiante/progreso.jsp"    class="nav-link">📊 Progreso</a>
  </div>
</nav>

<main id="main" style="padding:22px 20px;">

  <nav class="bc">
    <a href="${pageContext.request.contextPath}/vistas/estudiante/categorias.jsp">📚 Categorías</a>
    <span class="sep">›</span>
    <span class="actual">🥽 ${titulo}</span>
  </nav>

  <div style="display:grid; grid-template-columns:1fr 290px; gap:20px;" id="visor-grid">

    <!-- ══ VISOR 3D ══ -->
    <div>
      <div class="visor-wrap">
        <canvas id="canvas3d" aria-label="Modelo 3D interactivo de ${titulo}"></canvas>
        <div id="loading-3d">
          <div class="spinner"></div>
          <p id="loading-txt">Cargando modelo 3D...</p>
        </div>
      </div>

      <div class="visor-ctrl">
        <button class="vbtn" style="background:#27AE60;color:#fff;"
                onclick="hablar('${desc}')" aria-label="Escuchar descripción">🔊 Escuchar</button>
        <button class="vbtn" style="background:#7F8C8D;color:#fff;"
                onclick="pararAudio()" aria-label="Parar audio">⏹ Parar</button>
        <button class="vbtn" style="background:#2980B9;color:#fff;"
                onclick="autoRotar()" id="btn-rotar">⏸ Pausar rotación</button>
        <button class="vbtn" style="background:#8E44AD;color:#fff;"
                onclick="resetCamara()">↺ Reset</button>
        <span style="color:#AED6F1;font-size:11px;margin-left:auto;">
          🖱️ Arrastra · Scroll para zoom
        </span>
      </div>
    </div>

    <!-- ══ PANEL INFO ══ -->
    <div class="panel-info">
      <h2 style="color:#1A5276;font-size:1.3rem;margin-bottom:10px;">${titulo}</h2>
      <p style="font-size:13px;color:#555;line-height:1.7;">${desc}</p>

      <div class="info-verde">
        <strong style="color:#1E8449;font-size:13px;">📌 Partes principales:</strong>
        <p style="font-size:12px;color:#1E8449;margin-top:6px;margin-bottom:0;">${info}</p>
      </div>

      <!-- Navegación por partes agrupadas -->
      <span class="sec-titulo-partes">🧍 Partes Externas:</span>
      <a href="visor3d.jsp?p=cabeza"       class="btn-parte ${parte=='cabeza'      ?'activo':''}">👤 Cabeza</a>
      <a href="visor3d.jsp?p=extremidades" class="btn-parte ${parte=='extremidades'?'activo':''}">💪 Extremidades</a>
      <a href="visor3d.jsp?p=torso"        class="btn-parte ${parte=='torso'       ?'activo':''}">🦺 Torso</a>
      <a href="visor3d.jsp?p=esqueleto"    class="btn-parte ${parte=='esqueleto'   ?'activo':''}">🦴 Esqueleto</a>

      <span class="sec-titulo-partes">🫀 Sistemas:</span>
      <a href="visor3d.jsp?p=corazon"      class="btn-parte ${parte=='corazon'     ?'activo':''}">🫀 Corazón</a>
      <a href="visor3d.jsp?p=pulmones"     class="btn-parte ${parte=='pulmones'    ?'activo':''}">🫁 Pulmones</a>
      <a href="visor3d.jsp?p=digestivo"    class="btn-parte ${parte=='digestivo'   ?'activo':''}">🍎 Digestivo</a>
      <a href="visor3d.jsp?p=cerebro"      class="btn-parte ${parte=='cerebro'     ?'activo':''}">🧠 Cerebro</a>

      <span class="sec-titulo-partes">👁️ Los 5 Sentidos:</span>
      <a href="visor3d.jsp?p=vista"        class="btn-parte ${parte=='vista'       ?'activo':''}">👁️ Vista</a>
      <a href="visor3d.jsp?p=oido"         class="btn-parte ${parte=='oido'        ?'activo':''}">👂 Oído</a>
      <a href="visor3d.jsp?p=gusto"        class="btn-parte ${parte=='gusto'       ?'activo':''}">👅 Gusto</a>
      <a href="visor3d.jsp?p=olfato"       class="btn-parte ${parte=='olfato'      ?'activo':''}">👃 Olfato</a>
      <a href="visor3d.jsp?p=tacto"        class="btn-parte ${parte=='tacto'       ?'activo':''}">🖐️ Tacto</a>

      <div style="margin-top:14px;display:flex;flex-direction:column;gap:8px;">
        <a href="${pageContext.request.contextPath}/vistas/estudiante/categorias.jsp"
           class="btn btn-outline btn-sm w100" style="justify-content:center;">← Categorías</a>
      </div>
    </div>

  </div>

  <!-- ══ VIDEO YOUTUBE ══ -->
  <div style="margin-top:24px;background:#fff;border-radius:14px;padding:22px;box-shadow:0 4px 20px rgba(0,0,0,0.08);">
    <h3 style="color:#1A5276;margin-bottom:14px;">▶ Video Educativo — ${titulo}</h3>
    <div style="position:relative;padding-bottom:42%;height:0;overflow:hidden;border-radius:10px;background:#000;">
      <iframe
        style="position:absolute;top:0;left:0;width:100%;height:100%;border:none;border-radius:10px;"
        src="https://www.youtube.com/embed/${vid}"
        title="Video educativo sobre ${titulo} para niños"
        allowfullscreen
        allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture">
      </iframe>
    </div>
  </div>

</main>

<footer class="site-footer">
  <p>© 2025 Kids Cuerpo Humano &nbsp;|&nbsp; ODS 4 — Educación de Calidad</p>
</footer>

<script src="${pageContext.request.contextPath}/js/main.js"></script>
<script src="https://cdn.jsdelivr.net/npm/three@0.128.0/build/three.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/three@0.128.0/examples/js/loaders/GLTFLoader.js"></script>
<script src="https://cdn.jsdelivr.net/npm/three@0.128.0/examples/js/controls/OrbitControls.js"></script>

<script>
const modeloUrl = '${pageContext.request.contextPath}/modelos3d/${modelo}';
const canvas    = document.getElementById('canvas3d');
const loading   = document.getElementById('loading-3d');
const loadTxt   = document.getElementById('loading-txt');
const btnRotar  = document.getElementById('btn-rotar');

const scene = new THREE.Scene();
scene.background = new THREE.Color(0x0A0E27);

const camera = new THREE.PerspectiveCamera(50, canvas.clientWidth / 430, 0.1, 1000);
camera.position.set(0, 0, 3);

const renderer = new THREE.WebGLRenderer({ canvas: canvas, antialias: true });
renderer.setSize(canvas.clientWidth, 430);
renderer.setPixelRatio(window.devicePixelRatio);
renderer.shadowMap.enabled = true;
renderer.outputEncoding = THREE.sRGBEncoding;

scene.add(new THREE.AmbientLight(0xffffff, 0.6));
const luzDir = new THREE.DirectionalLight(0xffffff, 1.2);
luzDir.position.set(5, 10, 7);
luzDir.castShadow = true;
scene.add(luzDir);
const luzPunt = new THREE.PointLight(0x27AE60, 0.8, 10);
luzPunt.position.set(-3, 2, 3);
scene.add(luzPunt);

const controls = new THREE.OrbitControls(camera, renderer.domElement);
controls.enableDamping   = true;
controls.dampingFactor   = 0.05;
controls.enableZoom      = true;
controls.autoRotate      = true;
controls.autoRotateSpeed = 1.5;

let rotando = true;
const loader = new THREE.GLTFLoader();

loader.load(
  modeloUrl,
  function(gltf) {
    const m = gltf.scene;
    const box  = new THREE.Box3().setFromObject(m);
    const cent = box.getCenter(new THREE.Vector3());
    const tam  = box.getSize(new THREE.Vector3());
    const esc  = 2.0 / Math.max(tam.x, tam.y, tam.z);
    m.scale.setScalar(esc);
    m.position.sub(cent.multiplyScalar(esc));
    scene.add(m);
    loading.style.display = 'none';
  },
  function(xhr) {
    if (xhr.lengthComputable)
      loadTxt.textContent = 'Cargando... ' + Math.round((xhr.loaded/xhr.total)*100) + '%';
  },
  function() {
    loading.innerHTML = `
      <div style="font-size:50px;margin-bottom:8px;">⚠️</div>
      <p style="color:#F39C12;font-size:14px;font-weight:700;">Modelo no encontrado</p>
      <p style="font-size:12px;color:#AED6F1;line-height:1.7;">
        Descarga <strong style="color:#fff;">${modelo}</strong><br>
        de sketchfab.com (formato GLB)<br>
        y ponlo en <strong style="color:#27AE60;">WebContent/modelos3d/</strong>
      </p>`;
  }
);

function animate() { requestAnimationFrame(animate); controls.update(); renderer.render(scene, camera); }
animate();

function autoRotar() {
  rotando = !rotando;
  controls.autoRotate = rotando;
  btnRotar.textContent = rotando ? '⏸ Pausar rotación' : '▶ Reanudar rotación';
}
function resetCamara() {
  camera.position.set(0, 0, 3);
  controls.reset();
  controls.autoRotate = true;
  rotando = true;
  btnRotar.textContent = '⏸ Pausar rotación';
}
window.addEventListener('resize', function() {
  const w = canvas.clientWidth;
  camera.aspect = w / 430;
  camera.updateProjectionMatrix();
  renderer.setSize(w, 430);
  const g = document.getElementById('visor-grid');
  if (g) g.style.gridTemplateColumns = window.innerWidth < 800 ? '1fr' : '1fr 290px';
});
const g = document.getElementById('visor-grid');
if (g && window.innerWidth < 800) g.style.gridTemplateColumns = '1fr';
</script>
</body>
</html>
