/* Kids_Cuerpo_Humano — main.js */

/* ── FORTALEZA CONTRASEÑA ── */
function evaluarFortaleza(v) {
  const segs = document.querySelectorAll('.fort-seg');
  const txt  = document.querySelector('.fort-txt');
  let pts = 0;
  if (v.length >= 8)           pts++;
  if (/[A-Z]/.test(v))        pts++;
  if (/[0-9]/.test(v))        pts++;
  if (/[^A-Za-z0-9]/.test(v)) pts++;
  segs.forEach(s => s.className = 'fort-seg');
  if (pts === 1) {
    segs[0].classList.add('debil');
    if (txt) { txt.textContent = 'Débil'; txt.style.color = '#E74C3C'; }
  } else if (pts <= 3) {
    segs[0].classList.add('media');
    if (segs[1]) segs[1].classList.add('media');
    if (txt) { txt.textContent = 'Media'; txt.style.color = '#F39C12'; }
  } else {
    segs.forEach(s => s.classList.add('fuerte'));
    if (txt) { txt.textContent = 'Fuerte ✅'; txt.style.color = '#27AE60'; }
  }
}

/* ── VALIDAR CORREO TIEMPO REAL ── */
function validarCorreoTR(input) {
  const regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  let h = input.parentElement.querySelector('.hint');
  if (!h) { h = document.createElement('span'); h.className = 'hint'; input.parentElement.appendChild(h); }
  if (!input.value) { h.textContent = ''; input.classList.remove('valido','invalido'); return; }
  if (regex.test(input.value)) {
    h.textContent = '✅ Correo válido'; h.className = 'hint ok';
    input.classList.add('valido'); input.classList.remove('invalido');
  } else {
    h.textContent = '❌ Formato inválido'; h.className = 'hint err';
    input.classList.add('invalido'); input.classList.remove('valido');
  }
}

/* ── VALIDACIÓN REGISTRO ── */
function validarRegistro() {
  const nombre = document.getElementById('nombre');
  const correo = document.getElementById('correo');
  const clave  = document.getElementById('clave');
  const clave2 = document.getElementById('clave2');
  let ok = true;
  document.querySelectorAll('.hint.err').forEach(e => e.remove());
  document.querySelectorAll('.invalido').forEach(e => e.classList.remove('invalido'));

  function err(id, msg) {
    const el = document.getElementById(id); if(!el) return;
    el.classList.add('invalido');
    let h = el.parentElement.querySelector('.hint');
    if (!h) { h = document.createElement('span'); h.className = 'hint err'; el.parentElement.appendChild(h); }
    h.textContent = '❌ ' + msg; h.className = 'hint err';
    ok = false;
  }
  if (!nombre || nombre.value.trim().length < 3) err('nombre', 'Mínimo 3 caracteres.');
  if (!correo || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(correo.value)) err('correo', 'Correo no válido.');
  if (!clave  || clave.value.length < 8)  err('clave',  'Mínimo 8 caracteres.');
  if (clave && clave2 && clave.value !== clave2.value) err('clave2', 'Las contraseñas no coinciden.');
  return ok;
}

/* ── MOSTRAR/OCULTAR CLAVE ── */
function togglePass(btnId, inputId) {
  const inp = document.getElementById(inputId); if (!inp) return;
  inp.type = inp.type === 'password' ? 'text' : 'password';
  const btn = document.getElementById(btnId);
  if (btn) btn.textContent = inp.type === 'password' ? '👁️' : '🙈';
}

/* ── MODAL ── */
function abrirModal(id) {
  const m = document.getElementById(id);
  if (m) { m.style.display = 'flex'; const f = m.querySelector('button,a,input'); if (f) f.focus(); }
}
function cerrarModal(id) {
  const m = document.getElementById(id); if (m) m.style.display = 'none';
}
document.addEventListener('click', e => {
  if (e.target.classList.contains('overlay') || e.target.classList.contains('mi-overlay'))
    e.target.style.display = 'none';
});
document.addEventListener('keydown', e => {
  if (e.key === 'Escape')
    document.querySelectorAll('.overlay,.mi-overlay').forEach(m => m.style.display = 'none');
});

/* ── ANIMACIÓN CONTADORES KPI ── */
function animarContador(id, fin, dur) {
  const el = document.getElementById(id); if (!el) return;
  const paso = fin / (dur / 16); let actual = 0;
  const t = setInterval(() => {
    actual += paso;
    if (actual >= fin) { actual = fin; clearInterval(t); }
    el.textContent = Math.floor(actual);
  }, 16);
}

/* ── BARRAS DE PROGRESO ── */
function animarBarras() {
  document.querySelectorAll('.prog-fill[data-pct]').forEach(b => {
    const pct = parseInt(b.getAttribute('data-pct'), 10) || 0;
    b.style.width = '0%';
    setTimeout(() => {
      b.style.transition = 'width 1.2s ease';
      b.style.width = pct + '%';
    }, 300);
  });
}

/* ── AUDIO — TEXTO A VOZ ── */
function hablar(texto) {
  if (!window.speechSynthesis) { alert('Tu navegador no soporta audio.'); return; }
  window.speechSynthesis.cancel();
  const u = new SpeechSynthesisUtterance(texto);
  u.lang = 'es-EC'; u.rate = 0.9; u.pitch = 1.1;
  window.speechSynthesis.speak(u);
}
function pararAudio() { if (window.speechSynthesis) window.speechSynthesis.cancel(); }

/* ── SONIDO QUIZ ── */
function sonido(tipo) {
  try {
    const ctx = new (window.AudioContext || window.webkitAudioContext)();
    const osc = ctx.createOscillator();
    const g   = ctx.createGain();
    osc.connect(g); g.connect(ctx.destination);
    osc.frequency.value = tipo === 'ok' ? 880 : 280;
    osc.type = tipo === 'ok' ? 'sine' : 'sawtooth';
    g.gain.setValueAtTime(0.3, ctx.currentTime);
    g.gain.exponentialRampToValueAtTime(0.001, ctx.currentTime + 0.5);
    osc.start(); osc.stop(ctx.currentTime + 0.5);
  } catch(e) {}
}

/* ══════════════════════════════════════════════════════════
   MOTOR DEL QUIZ
══════════════════════════════════════════════════════════ */
const Quiz = {
  preguntas: [], indice: 0, puntos: 0, vidas: 3, respondida: false, timer: null, seg: 30,

  iniciar(pArr) {
    this.preguntas = pArr; this.indice = 0; this.puntos = 0; this.vidas = 3;
    this.mostrar();
  },

  mostrar() {
    if (this.indice >= this.preguntas.length) { this.fin(); return; }
    const p = this.preguntas[this.indice];
    this.actuProg(); this.actuPuntos(); this.actuVidas();
    const pe = document.getElementById('quiz-preg');  if (pe) pe.textContent = p.pregunta;
    const ie = document.getElementById('quiz-img');
    if (ie && p.imagen) { ie.src = p.imagen; ie.alt = 'Imagen: ' + p.pregunta; ie.style.display='block'; }
    const oe = document.getElementById('quiz-ops');
    if (oe) {
      oe.innerHTML = '';
      p.opciones.forEach((op, i) => {
        const b = document.createElement('button');
        b.className = 'op-btn';
        b.textContent = String.fromCharCode(65+i) + ') ' + op;
        b.setAttribute('aria-label', 'Opción ' + String.fromCharCode(65+i) + ': ' + op);
        b.addEventListener('click', () => this.responder(i));
        oe.appendChild(b);
      });
    }
    const fb = document.getElementById('quiz-fb'); if (fb) fb.classList.add('oculto');
    const bs = document.getElementById('btn-sig'); if (bs) bs.classList.add('oculto');
    this.respondida = false;
    this.cronometro();
  },

  responder(idx) {
    if (this.respondida) return;
    this.respondida = true;
    clearInterval(this.timer);
    const p = this.preguntas[this.indice];
    const btns = document.querySelectorAll('.op-btn');
    btns.forEach((b, i) => {
      b.disabled = true;
      if (i === p.correcta)  b.classList.add('correcta');
      else if (i === idx)    b.classList.add('incorrecta');
    });
    const fb = document.getElementById('quiz-fb');
    if (fb) {
      fb.classList.remove('oculto','ok','mal');
      if (idx === p.correcta) {
        fb.classList.add('ok');
        fb.textContent = '🎉 ¡Correcto! ' + (p.explicacion || '');
        this.puntos += 10; this.actuPuntos(); sonido('ok');
      } else {
        fb.classList.add('mal');
        fb.textContent = idx === -1
          ? '⏱️ ¡Tiempo! La respuesta era: ' + p.opciones[p.correcta]
          : '❌ Incorrecto. Era: ' + p.opciones[p.correcta];
        this.vidas--; this.actuVidas(); sonido('mal');
        if (this.vidas <= 0) { setTimeout(() => this.fin(), 1500); return; }
      }
    }
    const bs = document.getElementById('btn-sig'); if (bs) bs.classList.remove('oculto');
  },

  siguiente() { this.indice++; this.mostrar(); },

  cronometro() {
    this.seg = 30; this.actuTimer();
    clearInterval(this.timer);
    this.timer = setInterval(() => {
      this.seg--;
      this.actuTimer();
      if (this.seg <= 0) {
        clearInterval(this.timer);
        if (!this.respondida) this.responder(-1);
      }
    }, 1000);
  },

  actuTimer() {
    const e = document.getElementById('quiz-timer');
    if (e) {
      e.textContent = '⏱ 00:' + String(this.seg).padStart(2,'0');
      e.style.background = this.seg <= 10 ? '#E74C3C' : '#F39C12';
    }
  },
  actuProg() {
    const f = document.getElementById('quiz-bfill');
    const l = document.getElementById('quiz-blbl');
    const pct = Math.round((this.indice / this.preguntas.length) * 100);
    if (f) f.style.width = pct + '%';
    if (l) l.textContent = 'Pregunta ' + (this.indice+1) + ' de ' + this.preguntas.length;
  },
  actuPuntos() {
    const e = document.getElementById('quiz-pts');
    if (e) e.textContent = '⭐ ' + this.puntos + ' pts';
  },
  actuVidas() {
    const e = document.getElementById('quiz-vidas');
    if (e) e.textContent = '❤️'.repeat(Math.max(0, this.vidas));
  },

  fin() {
    clearInterval(this.timer);
    const total = this.preguntas.length;
    const pct   = Math.round((this.puntos / (total * 10)) * 100);

    // Guardar catId y subId ANTES de reemplazar el HTML
    const catEl = document.getElementById('catId');
    const subEl = document.getElementById('subId');
    this._catId = catEl ? catEl.value : '1';
    this._subId = subEl ? subEl.value : '';

    // Pantalla de resultado mientras guardamos
    const area = document.getElementById('quiz-area');
    if (!area) return;

    const emoji = pct >= 70 ? '🎉' : pct >= 40 ? '😊' : '😢';
    const msg   = pct >= 70 ? '¡Excelente! 🌟' : pct >= 40 ? '¡Buen intento! Sigue practicando.' : '¡No te rindas, inténtalo de nuevo!';

    area.innerHTML = `
      <div class="tc" style="padding:40px 20px;">
        <div style="font-size:80px;margin-bottom:16px;">${emoji}</div>
        <h2 style="color:var(--azul-adm);margin-bottom:10px;">¡Quiz Completado!</h2>
        <p style="font-size:1.1rem;margin-bottom:6px;">
          Obtuviste <strong style="color:var(--verde);">${this.puntos} puntos</strong> de ${total*10}
        </p>
        <p style="color:#7F8C8D;margin-bottom:20px;">${msg}</p>

        <!-- Barra de progreso animada del resultado -->
        <div style="background:#ECF0F1;border-radius:30px;height:20px;margin:0 auto 20px;max-width:400px;overflow:hidden;">
          <div id="barra-resultado" style="height:100%;width:0%;background:linear-gradient(90deg,#27AE60,#52BE80);border-radius:30px;transition:width 1.5s ease;display:flex;align-items:center;justify-content:flex-end;padding-right:10px;">
            <span style="font-size:11px;font-weight:700;color:#fff;">${pct}%</span>
          </div>
        </div>

        <div id="progreso-actualizado" style="margin-bottom:20px;"></div>

        <div class="flex jc gap-12" style="flex-wrap:wrap;">
          <button class="btn btn-verde" onclick="location.reload()">🔄 Intentar de nuevo</button>
          <a href="categorias.jsp" class="btn btn-outline">📚 Ver categorías</a>
          <a href="progreso.jsp"   class="btn btn-azul">📊 Mi Progreso</a>
        </div>
      </div>`;

    // Animar barra de resultado
    setTimeout(() => {
      const b = document.getElementById('barra-resultado');
      if (b) b.style.width = pct + '%';
    }, 200);

    // Guardar y mostrar nuevo progreso global
    guardarPuntaje(this.puntos);
  }
};

/* ── GUARDAR PUNTAJE AJAX + MOSTRAR NUEVO % ── */
function guardarPuntaje(puntos) {
  // Usar valores guardados antes de que se reemplazara el HTML
  const catId = (Quiz._catId !== undefined) ? Quiz._catId : '1';
  const subId = (Quiz._subId !== undefined) ? Quiz._subId : '';

  const fd = new FormData();
  fd.append('puntos',      puntos);
  fd.append('categoriaId', catId);
  if (subId) fd.append('sub', subId);

  fetch('/Kids_Cuerpo_Humano/quiz', { method: 'POST', body: fd })
    .then(r => r.json())
    .then(json => {
      if (json.ok) {
        const div = document.getElementById('progreso-actualizado');
        if (div && json.porcentaje !== undefined) {
          div.innerHTML = `
            <div style="background:#D5F5E3;border-radius:12px;padding:14px 20px;display:inline-block;">
              <p style="color:#1E8449;font-weight:700;margin:0;">
                📈 Tu progreso global: <strong>${json.porcentaje}%</strong>
                &nbsp;|&nbsp; Total acumulado: ⭐ ${json.totalPuntos} pts
              </p>
            </div>`;
        }
      }
    })
    .catch(e => console.warn('Error guardando puntaje:', e));
}

/* ── FILTRAR TABLA ── */
function filtrarTabla(tbId, texto) {
  document.querySelectorAll('#' + tbId + ' tbody tr').forEach(tr => {
    tr.style.display = tr.textContent.toLowerCase().includes(texto.toLowerCase()) ? '' : 'none';
  });
}
function filtrar(texto) { filtrarTabla('t-usuarios', texto); }

/* ── INIT ── */
document.addEventListener('DOMContentLoaded', () => {
  animarBarras();

  document.querySelectorAll('[data-kpi]').forEach(el => {
    animarContador(el.id, parseInt(el.getAttribute('data-kpi'), 10), 800);
  });
  document.querySelectorAll('.btn-verpass').forEach(btn => {
    btn.addEventListener('click', () => togglePass(btn.id, btn.getAttribute('data-inp')));
  });

  const pc = document.getElementById('clave');
  if (pc) pc.addEventListener('input', () => evaluarFortaleza(pc.value));

  const ce = document.getElementById('correo');
  if (ce) ce.addEventListener('input', () => validarCorreoTR(ce));

  document.querySelectorAll('.alerta').forEach(a => {
    setTimeout(() => {
      a.style.transition = 'opacity .5s';
      a.style.opacity = '0';
      setTimeout(() => a.remove(), 500);
    }, 5000);
  });
});