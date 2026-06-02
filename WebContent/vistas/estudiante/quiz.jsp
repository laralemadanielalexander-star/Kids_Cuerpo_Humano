<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core"      prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<c:if test="${empty sessionScope.usuarioPerfil}"><c:redirect url="/vistas/login.jsp"/></c:if>
<%
    int catId = 1;
    try { catId = Integer.parseInt(request.getParameter("cat")); } catch(Exception e) {}
    String sub = request.getParameter("sub");
    if (sub == null) sub = "";

    java.util.List<modelo.Pregunta> preguntas;
    dao.PreguntaDAO daoP = new dao.PreguntaDAO();
    if (!sub.isEmpty()) preguntas = daoP.porSubcategoria(sub);
    else                preguntas = daoP.porCategoria(catId);

    java.util.Map<String,String> nombres = new java.util.HashMap<>();
    nombres.put("cabeza","La Cabeza"); nombres.put("extremidades","Extremidades");
    nombres.put("torso","El Torso"); nombres.put("esqueleto","El Esqueleto");
    nombres.put("circulatorio","Sistema Circulatorio"); nombres.put("respiratorio","Sistema Respiratorio");
    nombres.put("digestivo","Sistema Digestivo"); nombres.put("vista","La Vista");
    nombres.put("oido","El Oido"); nombres.put("gusto","El Gusto");
    nombres.put("olfato","El Olfato"); nombres.put("tacto","El Tacto");
    String[] nc = {"","Partes Externas","Sistemas del Cuerpo","Los 5 Sentidos"};
    String tituloQuiz = !sub.isEmpty() ? nombres.getOrDefault(sub,"Quiz") : (catId<=3?nc[catId]:"Quiz");

    request.setAttribute("preguntas",  preguntas);
    request.setAttribute("catId",      catId);
    request.setAttribute("sub",        sub);
    request.setAttribute("tituloQuiz", tituloQuiz);
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Quiz: ${tituloQuiz}</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;700;800;900&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/estilos.css">
</head>
<body>
<a href="#quiz-area" class="skip-link">Ir al quiz</a>
<header class="site-header">
  <div class="header-inner">
    <a href="${pageContext.request.contextPath}/" class="logo-area">
      <span style="font-size:38px;">&#x1F9E0;</span>
      <div><span class="logo-nombre">Kids Cuerpo Humano</span></div>
    </a>
    <div class="header-usuario">
      <span>&#x1F464; ${sessionScope.usuarioNombre}</span>
      <a href="${pageContext.request.contextPath}/logout" class="btn-salir">&#x1F6AA; Salir</a>
    </div>
  </div>
</header>
<nav class="site-nav">
  <div class="nav-inner">
    <a href="${pageContext.request.contextPath}/vistas/estudiante/categorias.jsp" class="nav-link">&#x1F4DA; Categorias</a>
    <a href="${pageContext.request.contextPath}/vistas/estudiante/quiz.jsp?cat=1"  class="nav-link activo">&#x1F3AE; Juegos</a>
    <a href="${pageContext.request.contextPath}/vistas/estudiante/progreso.jsp"    class="nav-link">&#x1F4CA; Progreso</a>
  </div>
</nav>
<main style="padding:24px 20px;" id="quiz-area">
<div class="quiz-wrap">
  <c:choose>
    <c:when test="${empty preguntas}">
      <div class="alerta info tc" style="margin-top:40px;padding:30px;">
        <h3>No hay preguntas para este tema.</h3>
        <a href="categorias.jsp" class="btn btn-verde">Volver</a>
      </div>
    </c:when>
    <c:otherwise>
      <div class="quiz-top">
        <div><span style="font-size:12px;opacity:.7;">Quiz:</span> <strong>${tituloQuiz}</strong></div>
        <div class="quiz-info">
          <span class="quiz-timer" id="qz-timer">&#x23F1; 00:30</span>
          <span id="qz-vidas">&#x2764;&#x2764;&#x2764;</span>
          <span id="qz-pts">&#x2B50; 0 pts</span>
        </div>
      </div>
      <div class="quiz-barra"><div class="quiz-barra-fill" id="qz-barra" style="width:0%"></div></div>
      <p style="font-size:12px;text-align:center;color:#7F8C8D;" id="qz-lbl">Pregunta 1 de ${preguntas.size()}</p>
      <div class="quiz-body">
        <img id="qz-img" class="quiz-img" src="${pageContext.request.contextPath}/images/quiz-default.png" onerror="this.style.display='none'" alt="">
        <p class="quiz-preg" id="qz-preg">Cargando...</p>
        <div class="quiz-ops" id="qz-ops"></div>
        <div class="quiz-fb oculto" id="qz-fb"></div>
        <div class="flex jb ac" style="margin-top:14px;">
          <button class="audio-btn" onclick="hablar(document.getElementById('qz-preg').textContent)">&#x1F50A; Escuchar</button>
          <button class="btn btn-verde oculto" id="qz-sig" onclick="QZ.sig()">Siguiente &#x25BA;</button>
        </div>
      </div>
    </c:otherwise>
  </c:choose>
</div>
</main>
<script id="qz-data" type="application/json">
[<c:forEach var="p" items="${preguntas}" varStatus="st">{"id":${p.id},"q":"${fn:escapeXml(p.pregunta)}","ops":["${fn:escapeXml(p.opcionA)}","${fn:escapeXml(p.opcionB)}","${fn:escapeXml(p.opcionC)}","${fn:escapeXml(p.opcionD)}"],"ok":${p.correcta},"exp":"${fn:escapeXml(p.explicacion)}"}<c:if test="${!st.last}">,</c:if></c:forEach>]
</script>
<footer class="site-footer"><p>2025 Kids Cuerpo Humano | ODS 4</p></footer>
<script src="${pageContext.request.contextPath}/js/main.js"></script>
<script>
var CAT = ${catId};
var SUB = '${sub}';
var CTX = '${pageContext.request.contextPath}';

var QZ = {
  arr:[], i:0, pts:0, vidas:3, resp:false, tmr:null, seg:30,

  start: function(a){
    this.arr=a; this.i=0; this.pts=0; this.vidas=3; this.show();
  },

  show: function(){
    if(this.i >= this.arr.length){ this.done(); return; }
    var p = this.arr[this.i];
    var total = this.arr.length;
    var pct = Math.round((this.i/total)*100);
    var b = document.getElementById('qz-barra'); if(b) b.style.width=pct+'%';
    var l = document.getElementById('qz-lbl'); if(l) l.textContent='Pregunta '+(this.i+1)+' de '+total;
    var q = document.getElementById('qz-preg'); if(q) q.textContent=p.q;
    var ops = document.getElementById('qz-ops');
    if(ops){
      ops.innerHTML='';
      for(var j=0;j<p.ops.length;j++){
        (function(idx){
          var btn=document.createElement('button');
          btn.className='op-btn';
          btn.textContent=String.fromCharCode(65+idx)+') '+p.ops[idx];
          btn.onclick=function(){ QZ.ans(idx); };
          ops.appendChild(btn);
        })(j);
      }
    }
    var fb=document.getElementById('qz-fb'); if(fb) fb.classList.add('oculto');
    var sig=document.getElementById('qz-sig'); if(sig) sig.classList.add('oculto');
    this.resp=false;
    this.tick();
  },

  ans: function(idx){
    if(this.resp) return;
    this.resp=true;
    clearInterval(this.tmr);
    var p=this.arr[this.i];
    var btns=document.querySelectorAll('.op-btn');
    for(var k=0;k<btns.length;k++){
      btns[k].disabled=true;
      if(k===p.ok) btns[k].classList.add('correcta');
      else if(k===idx) btns[k].classList.add('incorrecta');
    }
    var fb=document.getElementById('qz-fb');
    if(fb){
      fb.classList.remove('oculto','ok','mal');
      if(idx===p.ok){
        fb.classList.add('ok');
        fb.textContent='Correcto! '+p.exp;
        this.pts+=10;
        var e=document.getElementById('qz-pts');
        if(e) e.textContent='Pts: '+this.pts;
      } else {
        fb.classList.add('mal');
        fb.textContent=(idx===-1?'Tiempo! ':'Incorrecto. ')+'Era: '+p.ops[p.ok];
        this.vidas--;
        var v=document.getElementById('qz-vidas');
        if(v){ var h=''; for(var x=0;x<Math.max(0,this.vidas);x++) h+='X'; v.textContent='Vidas: '+this.vidas; }
        if(this.vidas<=0){ var self=this; setTimeout(function(){self.done();},1500); return; }
      }
    }
    var sig=document.getElementById('qz-sig'); if(sig) sig.classList.remove('oculto');
  },

  sig: function(){ this.i++; this.show(); },

  tick: function(){
    this.seg=30;
    clearInterval(this.tmr);
    var self=this;
    this.tmr=setInterval(function(){
      self.seg--;
      var t=document.getElementById('qz-timer');
      if(t) t.textContent='Tiempo: '+(self.seg<10?'0':'')+self.seg;
      if(self.seg<=0){ clearInterval(self.tmr); if(!self.resp) self.ans(-1); }
    },1000);
  },

  done: function(){
    clearInterval(this.tmr);
    var ptsFinales = this.pts;
    var total = this.arr.length;
    var pct = total>0 ? Math.round((ptsFinales/(total*10))*100) : 0;

    var area=document.getElementById('quiz-area');
    var html='<div style="padding:40px 20px;text-align:center;max-width:600px;margin:0 auto;">';
    html+='<h2 style="color:#1A5276;">Quiz Completado!</h2>';
    html+='<p style="font-size:1.3rem;">Obtuviste <strong style="color:#27AE60;font-size:1.6rem;">'+ptsFinales+' puntos</strong> de '+(total*10)+'</p>';
    html+='<div style="background:#ECF0F1;border-radius:30px;height:24px;margin:20px auto;max-width:400px;overflow:hidden;">';
    html+='<div id="bres" style="height:100%;width:0%;background:linear-gradient(90deg,#27AE60,#52BE80);border-radius:30px;transition:width 1.5s ease;line-height:24px;text-align:right;padding-right:8px;font-size:12px;font-weight:700;color:#fff;">'+pct+'%</div></div>';
    html+='<p id="msg-guardar" style="color:#F39C12;font-weight:700;margin:16px 0;">Guardando puntos...</p>';
    html+='<div style="display:flex;gap:12px;justify-content:center;flex-wrap:wrap;margin-top:10px;">';
    html+='<button class="btn btn-verde" onclick="location.href=\'quiz.jsp?cat='+CAT+'&sub='+SUB+'\'">Intentar de nuevo</button>';
    html+='<a href="categorias.jsp" class="btn btn-outline">Categorias</a>';
    html+='<a href="progreso.jsp" class="btn btn-azul">Mi Progreso</a>';
    html+='</div></div>';
    area.innerHTML=html;

    setTimeout(function(){
      var b=document.getElementById('bres'); if(b) b.style.width=pct+'%';
    },300);

    // Guardar con XMLHttpRequest (mas compatible que fetch con FormData)
    var xhr = new XMLHttpRequest();
    xhr.open('POST', CTX+'/quiz', true);
    xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
    xhr.onreadystatechange = function(){
      if(xhr.readyState===4){
        var msg = document.getElementById('msg-guardar');
        if(xhr.status===200){
          try{
            var json = JSON.parse(xhr.responseText);
            if(json.ok){
              if(msg) msg.innerHTML='Puntos guardados! Progreso: <strong>'+json.porcentaje+'%</strong> | Total: '+json.totalPuntos+' pts';
            } else {
              if(msg) msg.textContent='Error: '+json.msg;
            }
          } catch(e){
            if(msg) msg.textContent='Respuesta invalida del servidor';
          }
        } else {
          if(msg) msg.textContent='Error HTTP: '+xhr.status;
        }
      }
    };
    var body = 'puntos='+ptsFinales+'&categoriaId='+CAT+'&sub='+encodeURIComponent(SUB);
    xhr.send(body);
  }
};

document.addEventListener('DOMContentLoaded', function(){
  try{
    var el = document.getElementById('qz-data');
    var data = JSON.parse(el.textContent || el.innerHTML);
    if(data && data.length>0) QZ.start(data);
  } catch(e){ console.error('Error preguntas:',e); }
});
</script>
</body>
</html>