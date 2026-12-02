<!doctype html>
<html lang="ru"><head><meta charset="utf-8"><title>__TITLE__</title>
<script src="assets/gsap.min.js"></script>
<style>
@font-face{font-family:'Onest';src:url('assets/fonts/Onest.ttf') format('truetype');font-weight:100 900}
@font-face{font-family:'JBMono';src:url('assets/fonts/JetBrainsMono.ttf') format('truetype');font-weight:100 800}
*{box-sizing:border-box;margin:0;padding:0}
html,body{width:1080px;height:1920px;background:#08090b;overflow:hidden}
#main{position:relative;width:1080px;height:1920px;overflow:hidden;font-family:Onest;color:#fff}
.full{position:absolute;left:0;top:0;width:1080px;height:1920px}
#bg{background:radial-gradient(120% 70% at 45% 58%,#15171d 0%,#0b0c10 55%,#060708 100%)}

/* ---------- редактор кода ---------- */
#cam{perspective:1400px;perspective-origin:470px 1080px;transform-origin:470px 1080px}
#tilt{position:absolute;left:470px;top:1080px;width:10px;height:10px;transform-origin:0 0}
#plane{position:absolute;left:0;top:0}
.ln{position:absolute;left:0;white-space:pre;font:500 66px/96px JBMono;height:96px;color:#e9e9ee}
.ln .no{position:absolute;left:-118px;width:80px;text-align:right;font:500 30px/96px JBMono;color:#474c58}
.ch{opacity:0}
.t-p{color:#e9e9ee}
.t-c{color:#7f8698}
.t-k{color:#ff5468}
.t-s{color:#ffbf5e}
.t-m{color:#79a8ff}
/* пилюля растёт вместе с печатью: фон у каждой буквы */
.t-pb .ch{background:#2c58d6;box-shadow:0 0 0 6px #2c58d6}
.t-py .ch{background:#f2cf45;box-shadow:0 0 0 6px #f2cf45}
.t-pg .ch{background:#2d9a52;box-shadow:0 0 0 6px #2d9a52}
.t-pb,.t-pg{color:#fff}.t-py{color:#1b1608}
.t-pb .ch:first-child,.t-py .ch:first-child,.t-pg .ch:first-child{border-radius:10px 0 0 10px}
.t-pb .ch:last-child,.t-py .ch:last-child,.t-pg .ch:last-child{border-radius:0 10px 10px 0}
.big{display:inline-block;transform-origin:0 70%}
#rowhl{position:absolute;left:-140px;width:2200px;height:96px;top:-48px;background:linear-gradient(90deg,rgba(255,255,255,.075),rgba(255,255,255,.04) 60%,rgba(255,255,255,0));border-top:1px solid rgba(255,255,255,.05);border-bottom:1px solid rgba(0,0,0,.4)}
.cur{position:absolute;font:500 66px/96px JBMono;left:calc(var(--c) * 1ch);top:calc(var(--r) * 96px - 40px);width:7px;height:80px;background:#ff3b4e;border-radius:2px;box-shadow:0 0 18px rgba(255,59,78,.7)}
.cur b{position:absolute;left:5px;top:-24px;font:700 20px/1 Onest;padding:5px 8px;border-radius:5px;background:#ff3b4e;color:#fff;white-space:nowrap;letter-spacing:.02em}
#you{background:#ffd23f;box-shadow:0 0 18px rgba(255,210,63,.7);opacity:0}
#you b{background:#ffd23f;color:#1b1608}
.tabs{position:absolute;left:-30px;top:-250px;display:flex;gap:20px;font:500 34px/1 JBMono;white-space:nowrap}
.tabs div{padding:20px 26px;border-radius:14px 14px 0 0;background:#14161c;color:#8d93a3}
.tabs .on{background:#1c1f27;color:#d8dbe3;box-shadow:inset 0 -4px 0 #ff7a2e}
.tabs .on i{font-style:normal;color:#5d6372;margin-left:22px}
.tabs .cl{color:#ffb6bd}.tabs .cl i{display:inline-block;width:14px;height:14px;border-radius:50%;background:#ff3b4e;margin-right:12px;box-shadow:0 0 10px #ff3b4e}

#vig{pointer-events:none;background:radial-gradient(ellipse 80% 62% at 46% 56%,rgba(5,6,8,0) 50%,rgba(5,6,8,.78) 100%),linear-gradient(180deg,rgba(5,6,8,.55),rgba(5,6,8,0) 22%,rgba(5,6,8,0) 80%,rgba(5,6,8,.6))}
/* ---------- карточка фишки на закате ---------- */
#glow{opacity:0;background:
  linear-gradient(180deg,rgba(0,0,0,0) 0,rgba(0,0,0,0) 1250px,rgba(8,9,11,.72) 1262px,rgba(8,9,11,.95) 1500px),
  radial-gradient(ellipse 80% 30% at 50% 1250px,rgba(255,150,60,.95) 0%,rgba(240,90,20,.7) 25%,rgba(170,45,8,.35) 55%,rgba(60,15,4,0) 80%)}
#hz{position:absolute;left:0;right:0;top:1246px;height:5px;background:linear-gradient(90deg,transparent,#ffb168 15%,#fff3e3 50%,#ffb168 85%,transparent);box-shadow:0 0 34px 10px rgba(255,130,40,.75)}
.card{position:absolute;left:280px;top:730px;width:520px;height:470px;border-radius:34px;opacity:0;
  background:linear-gradient(180deg,rgba(48,38,38,.96),rgba(26,21,22,.97));border:1.5px solid rgba(255,175,120,.38);
  box-shadow:0 40px 90px rgba(0,0,0,.65),inset 0 1px 0 rgba(255,255,255,.1);text-align:center}
.card .no{position:absolute;left:30px;top:26px;font:600 22px/1 JBMono;color:#ff9a52;letter-spacing:.04em}
.card .badge{position:absolute;right:26px;top:22px;font:700 21px/1 Onest;color:#1b1608;background:#f2cf45;padding:7px 12px;border-radius:9px}
.card img{width:150px;height:150px;margin-top:62px;filter:drop-shadow(0 14px 24px rgba(0,0,0,.5))}
.card h3{font:800 54px/1.05 Onest;margin-top:18px;letter-spacing:-.01em}
.card .sub{font:500 22px/1.3 JBMono;color:#ff9a52;margin:12px 30px 0}
.card hr{border:0;height:1px;background:rgba(255,255,255,.12);margin:20px 40px 16px}
.card .desc{font:500 28px/1.25 Onest;color:rgba(255,255,255,.82);margin:0 34px}

/* ---------- шар claude и слоты ---------- */
#orbL{opacity:0;transform-origin:540px 1010px;background:radial-gradient(60% 40% at 50% 1010px,rgba(120,40,10,.45),rgba(6,7,9,.55) 75%)}
#cnt{position:absolute;left:0;right:0;top:500px;text-align:center}
#cnt .num{display:inline-grid;font:800 84px/1 Onest;vertical-align:bottom}
#cnt .num b{grid-area:1/1;opacity:0}
#cnt .num b:first-child{opacity:1}
#cnt .of{font:800 84px/1 Onest}
#cnt small{font:500 28px/1 Onest;color:rgba(255,255,255,.6);margin-left:14px}
#bars{display:flex;gap:10px;justify-content:center;margin-top:18px}
#bars i{width:44px;height:7px;border-radius:4px;background:rgba(255,255,255,.14)}
.slot{position:absolute;width:130px;height:130px;border-radius:32px;border:2px solid rgba(255,255,255,.12);background:rgba(255,255,255,.03);display:grid;place-items:center}
.slot>span{font:600 26px/1 JBMono;color:rgba(255,255,255,.28)}
.slot .ic{position:absolute;inset:-2px;border-radius:32px;background:linear-gradient(180deg,#2e2729,#1a1617);border:2px solid rgba(255,190,140,.7);box-shadow:0 0 30px rgba(255,120,40,.35);display:grid;place-items:center;opacity:0}
.slot .ic img{width:86px;height:86px}
.slot .lab{position:absolute;top:144px;left:50%;transform:translateX(-50%);white-space:nowrap;font:700 26px/1 Onest;color:#fff;opacity:0}
#orb{position:absolute;left:540px;top:1010px}
#orb .halo{position:absolute;left:-300px;top:-300px;width:600px;height:600px;border-radius:50%;background:radial-gradient(circle,rgba(255,140,50,.55) 0%,rgba(255,90,20,.18) 40%,rgba(0,0,0,0) 70%)}
#orb .core{position:absolute;left:-115px;top:-115px;width:230px;height:230px;border-radius:50%;background:radial-gradient(circle at 45% 40%,#ffe2b0 0%,#ff9a3c 35%,#e2551a 62%,rgba(200,60,10,0) 72%)}
#orb .ring{position:absolute;left:-130px;top:-130px;width:260px;height:260px;border-radius:50%;border:7px solid #ffc27a;box-shadow:0 0 40px #ff9a3c,inset 0 0 30px #ff9a3c;opacity:0}
#orb .nm{position:absolute;left:-200px;width:400px;top:140px;text-align:center;font:600 32px/1 JBMono;color:#ffb36b}
.dot{position:absolute;width:14px;height:14px;margin:-7px 0 0 -7px;border-radius:50%;background:#ffbf7a;box-shadow:0 0 14px #ff8a2e;opacity:0}
.zap{position:absolute;width:26px;height:26px;margin:-13px 0 0 -13px;border-radius:50%;background:#fff4e0;box-shadow:0 0 30px 10px #ffae5c;opacity:0}
#ready{position:absolute;left:0;right:0;top:1405px;text-align:center;font:800 46px/1 Onest;color:#ffb36b;opacity:0;text-shadow:0 0 30px rgba(255,140,40,.6)}

/* ---------- «три» выскакивает ---------- */
.pop{position:absolute;left:600px;top:560px;min-width:300px;height:330px;padding:0 40px;border-radius:44px;background:#f2cf45;color:#1b1608;font:800 300px/330px Onest;text-align:center;opacity:0;white-space:nowrap;box-shadow:0 40px 80px rgba(0,0,0,.6),0 0 80px rgba(242,207,69,.35)}

/* ---------- финал: окно комментария ---------- */
#dlg{position:absolute;left:120px;top:760px;width:840px;height:450px;border-radius:38px;opacity:0;
  background:linear-gradient(180deg,rgba(34,36,44,.97),rgba(22,23,29,.98));border:1.5px solid rgba(255,255,255,.12);box-shadow:0 50px 100px rgba(0,0,0,.7)}
#dlg h4{font:800 46px/1.1 Onest;margin:48px 50px 0}
#dlg p{font:500 28px/1.3 Onest;color:rgba(255,255,255,.55);margin:12px 50px 0}
#dlg .inp{margin:30px 50px 0;height:96px;border-radius:20px;border:2px solid #f2cf45;background:rgba(242,207,69,.06);font:700 48px/92px JBMono;color:#f2cf45;padding-left:30px;letter-spacing:.06em}
#dlg .inp span{opacity:0}
#dlg .btns{display:flex;gap:20px;justify-content:flex-end;margin:30px 50px 0}
#dlg .btns div{font:700 30px/1 Onest;padding:22px 34px;border-radius:18px;background:rgba(255,255,255,.08);color:rgba(255,255,255,.6)}
#dlg .btns .go{background:#ff4d3a;color:#fff;box-shadow:0 10px 30px rgba(255,77,58,.4);display:grid}
#dlg .btns .go span{grid-area:1/1}
#ptr{position:absolute;left:860px;top:1150px;width:64px;height:78px;opacity:0;filter:drop-shadow(0 8px 12px rgba(0,0,0,.5))}
</style></head><body>
<div id="main" data-composition-id="main" data-start="0" data-duration="__END__" data-width="1080" data-height="1920">
<div id="bgc" class="clip full" data-start="0" data-duration="__END__" data-track-index="0"><div id="bg" class="full"></div></div>
<div id="s1" class="clip full" data-start="0" data-duration="__END__" data-track-index="1">

  <div id="codeL" class="full"><div id="cam" class="full"><div id="tilt"><div id="plane">
    <div id="rowhl"></div>
    <div class="tabs"><div class="on"><span id="tabname"></span><i>×</i></div><div class="cl"><i></i>claude здесь</div></div>
    <div id="cur" class="cur" style="--c:0;--r:0"><b>claude</b></div>
    <div id="you" class="cur" style="--c:0;--r:0"><b>ты</b></div>
  </div></div></div></div>
  <div id="vig" class="full"></div>

  <div id="cardL" class="full">
    <div id="glow" class="full"><div id="hz"></div></div>
    <div id="cards"></div>
  </div>

  <div id="orbL" class="full">
    <div id="cnt"><span class="num" id="nums"></span><span class="of" id="of"></span><small>подключено</small>
      <div id="bars"></div></div>
    <div id="chains" class="full"></div>
    <div id="orb"><div class="halo"></div><div class="ring"></div><div class="core"></div><div class="nm" id="orbname"></div></div>
    <div id="slots"></div>
    <div id="ready"></div>
  </div>

  <div id="pops"></div>

  <div id="dlg">
    <h4 id="dlgt"></h4>
    <p id="dlgs"></p>
    <div class="inp" id="dlgi"></div>
    <div class="btns"><div>Отмена</div><div class="go"><span id="go1">Отправить</span><span id="go2" style="opacity:0">Отправлено ✓</span></div></div>
  </div>
  <svg id="ptr" viewBox="0 0 32 39"><path d="M2 2 L2 32 L10 25 L15.5 37 L21 34.5 L15.5 23 L26 23 Z" fill="#fff" stroke="#111" stroke-width="2.2" stroke-linejoin="round"/></svg>
</div>
<audio id="vo" class="clip" src="assets/voice.wav" data-start="0" data-duration="__VDUR__" data-track-index="5" data-volume="1"></audio>
<audio id="mu" class="clip" src="assets/music_bed.wav" data-start="0" data-duration="__END__" data-track-index="7" data-volume="1"></audio>
<audio id="fx" class="clip" src="assets/sfx_mix.wav" data-start="0" data-duration="__END__" data-track-index="6" data-volume="0.55"></audio>
</div>
<script>
const D = __DATA__;
const C = D.C, END = D.end, LH = D.lh;
const tl = gsap.timeline({ paused: true });
const $ = (s) => document.querySelector(s);
const plane = $('#plane');
const NB = D.blocks.length;
$('#tabname').textContent = D.tab; $('#orbname').textContent = D.orb; $('#ready').textContent = D.ready || '';
$('#of').textContent = '/' + NB;
for (let k = 0; k <= NB; k++) { const b = document.createElement('b'); b.textContent = k; $('#nums').appendChild(b); }
for (let k = 0; k < NB; k++) $('#bars').appendChild(document.createElement('i'));
const pad = (n) => String(n).padStart(2, '0');

/* ---------- код: строки, буквы, курсоры ---------- */
const rowStart = [], CH = [], LN = [];
D.lines.forEach((ln, r) => {
  const div = document.createElement('div');
  div.className = 'ln'; div.style.top = (r * LH - LH / 2) + 'px';
  const no = document.createElement('span'); no.className = 'no'; no.textContent = r + 1; div.appendChild(no);
  let col = 0;
  ln.forEach((tok) => {
    const sp = document.createElement('span');
    const gi = (D.grows || []).findIndex((g) => tok.x.toLowerCase().includes(g.w.toLowerCase()));
    sp.className = 't-' + tok.c + (gi >= 0 ? ' big big' + gi : '');
    [...tok.x].forEach((ch, i) => {
      const c = document.createElement('span'); c.className = 'ch'; c.textContent = ch; sp.appendChild(c);
      const t = tok.t[i];
      tl.set(c, { opacity: 1 }, t);
      if (ch.trim()) {
        if (rowStart[r] === undefined || t < rowStart[r]) rowStart[r] = t;
        CH.push({ t, r, col: col + 1, you: !!tok.w });
      }
      col++;
    });
    div.appendChild(sp);
  });
  plane.appendChild(div); LN.push(div);
});
CH.sort((a, b) => a.t - b.t);
let youOn = -1, youLast = -9;
CH.forEach((c) => {
  if (c.you) {
    if (c.t - youLast > .6) tl.fromTo('#you', { opacity: 0 }, { opacity: 1, duration: .12, immediateRender: false }, c.t - .12);
    tl.set('#you', { '--c': c.col, '--r': c.r }, c.t);
    youLast = c.t;
  } else {
    if (youLast > 0 && c.t - youLast > .5 && youOn !== youLast) { tl.fromTo('#you', { opacity: 1 }, { opacity: 0, duration: .2, immediateRender: false }, youLast + .5); youOn = youLast; }
    tl.set('#cur', { '--c': c.col, '--r': c.r }, c.t);
  }
});

/* камера: путь посчитан в build.py (за курсором, наезды, наклоны), здесь только читаем кадр */
const CAM = D.cam, tilt = $('#tilt'), camEl = $('#cam'), rowhl = $('#rowhl');
let lastI = -1;
function camAt(t) {
  const i = Math.max(0, Math.min(CAM.x.length - 1, Math.round(t * D.fps)));
  if (i === lastI) return; lastI = i;
  const s = CAM.s[i], row = CAM.y[i] / LH, mb = CAM.mb[i];
  plane.style.transform = `translate(${-CAM.x[i]}px,${-CAM.y[i]}px)`;
  tilt.style.transform = `rotateX(${CAM.rx[i]}deg) rotateY(${CAM.ry[i]}deg) rotateZ(${CAM.rz[i]}deg)`;
  camEl.style.transform = `scale(${s})`;
  rowhl.style.transform = `translateY(${row * LH}px)`;
  const dof = Math.max(0, Math.min(1, (s - .62) / .33));          // на отъезде код резкий
  LN.forEach((el, j) => {
    const d = row - j;
    let b = d > 0 ? Math.max(0, d - .55) * 2.5 : Math.max(0, -d - .7) * 3.2;
    b = Math.min(18, b) * dof + mb;
    const o = d > 0 ? Math.max(.2, 1 - d * .075 * dof) : Math.max(.22, 1 + (d + .5) * .14);
    el.style.filter = b > .05 ? `blur(${b.toFixed(2)}px)` : 'none';
    el.style.opacity = o.toFixed(3);
  });
}
const proxy = { t: 0 };
tl.fromTo(proxy, { t: 0 }, { t: END, duration: END, ease: 'none', immediateRender: false, onUpdate: () => camAt(proxy.t) }, 0);
camAt(0);

/* ---------- карточки, слоты, шар ---------- */
const cards = $('#cards'), slots = $('#slots'), chains = $('#chains');
const EMO = "assets/" + "emoji/", SL = [], CX = 540, CY = 1010, CARDY = 965;
D.blocks.forEach((b, i) => {
  const a = (-90 + i * 360 / NB) * Math.PI / 180;
  const sx = CX + 300 * Math.cos(a), sy = CY + 300 * Math.sin(a);
  SL.push([sx, sy]);
  const cd = document.createElement('div'); cd.className = 'card'; cd.id = 'cd' + i;
  cd.innerHTML = `<div class="no">${pad(i + 1)} / ${pad(NB)}</div>${b.badge ? `<div class="badge">${b.badge}</div>` : ''}
    <img src="${EMO}${b.icon}.png"><h3>${b.title}</h3><div class="sub">${b.sub}</div><hr><div class="desc">${b.desc}</div>`;
  cards.appendChild(cd);
  const s = document.createElement('div'); s.className = 'slot'; s.id = 'sl' + i;
  s.style.left = (sx - 65) + 'px'; s.style.top = (sy - 65) + 'px';
  s.innerHTML = `<span>${pad(i + 1)}</span><div class="ic"><img src="${EMO}${b.icon}.png"></div><div class="lab">${b.title}</div>`;
  slots.appendChild(s);
  // цепочка точек от слота к шару
  const dx = CX - sx, dy = CY - sy, L = Math.hypot(dx, dy), nx = -dy / L, ny = dx / L, bend = (i % 2 ? 1 : -1) * 46;
  const mx = (sx + CX) / 2 + nx * bend, my = (sy + CY) / 2 + ny * bend;
  for (let k = 0; k < 11; k++) {
    const u = .25 + k * (.62 / 10);
    const x = (1 - u) * (1 - u) * sx + 2 * (1 - u) * u * mx + u * u * CX;
    const y = (1 - u) * (1 - u) * sy + 2 * (1 - u) * u * my + u * u * CY;
    const d = document.createElement('div'); d.className = 'dot c' + i; d.style.left = x + 'px'; d.style.top = y + 'px';
    chains.appendChild(d);
  }
  const z = document.createElement('div'); z.className = 'zap'; z.id = 'zap' + i; z.style.left = sx + 'px'; z.style.top = sy + 'px';
  chains.appendChild(z);
  b.mx = mx; b.my = my;
});

const nums = document.querySelectorAll('#cnt .num b'), bars = document.querySelectorAll('#bars i');
D.blocks.forEach((b, i) => {
  const [sx, sy] = SL[i], cd = '#cd' + i, last = i === NB - 1;
  // наезд камеры на строку с номером фишки
  // код уезжает вперёд и размывается, снизу встаёт закат и карточка
  tl.fromTo('#codeL', { opacity: 1, scale: 1, y: 0, filter: 'blur(0px)' },
    { opacity: .62, scale: 1.1, y: 90, filter: 'blur(8px)', duration: .7, ease: 'power3.inOut', immediateRender: false }, b.t0);
  tl.fromTo('#glow', { opacity: 0, y: 260 }, { opacity: 1, y: 0, duration: .75, ease: 'power3.out', immediateRender: false }, b.t0 + .05);
  tl.fromTo(cd, { opacity: 0, y: 320, scale: .8, rotationX: 32, transformPerspective: 1300 }, { opacity: 1, y: 0, scale: 1, rotationX: 0, duration: .7, ease: 'power3.out', immediateRender: false }, b.t0 + .15);
  tl.fromTo(cd, { scale: 1 }, { scale: 1.04, duration: b.t1 - b.t0 - .8, ease: 'none', immediateRender: false }, b.t0 + .8);
  // карточка сжимается и летит в свой слот, код гаснет, появляется шар
  tl.fromTo(cd, { x: 0, y: 0, scale: 1.04 }, { x: sx - 540, y: sy - CARDY, scale: .25, duration: .55, ease: 'power3.inOut', immediateRender: false }, b.t1);
  tl.fromTo('#glow', { opacity: 1 }, { opacity: 0, duration: .45, ease: 'power2.in', immediateRender: false }, b.t1);
  tl.fromTo('#codeL', { opacity: .62, scale: 1.1, y: 90, filter: 'blur(8px)' }, { opacity: .4, scale: 1.16, y: 60, filter: 'blur(14px)', duration: .5, ease: 'power2.inOut', immediateRender: false }, b.t1);
  tl.fromTo('#orbL', { opacity: 0, scale: 1.1, filter: 'blur(0px)' }, { opacity: 1, scale: 1, filter: 'blur(0px)', duration: .55, ease: 'power3.out', immediateRender: false }, b.t1 + .05);
  tl.set(cd, { opacity: 0 }, b.land);
  tl.fromTo(`#sl${i} .ic`, { opacity: 0, scale: 1.25 }, { opacity: 1, scale: 1, duration: .3, ease: 'back.out(1.6)', immediateRender: false }, b.land - .02);
  tl.fromTo(`#sl${i} .lab`, { opacity: 0, y: 10 }, { opacity: 1, y: 0, duration: .3, ease: 'power3.out', immediateRender: false }, b.land);
  // цепочка и вспышка шара
  tl.fromTo('.dot.c' + i, { opacity: 0, scale: .3 }, { opacity: 1, scale: 1, duration: .18, stagger: .028, ease: 'power2.out', immediateRender: false }, b.conn);
  tl.fromTo('#zap' + i, { opacity: 1, x: 0, y: 0 }, { x: CX - sx, y: CY - sy, duration: .32, ease: 'power2.in', immediateRender: false }, b.conn + .02);
  tl.set('#zap' + i, { opacity: 0 }, b.conn + .34);
  const hit = b.conn + .32;
  tl.fromTo('#orb .ring', { opacity: .95, scale: .6 }, { opacity: 0, scale: last ? 2.6 : 1.8, duration: last ? 1.0 : .65, ease: 'power2.out', immediateRender: false }, hit);
  tl.fromTo('#orb .core', { scale: last ? 1.4 : 1.18 }, { scale: last ? 1.22 : 1, duration: last ? 1.0 : .5, ease: 'power2.out', immediateRender: false }, hit);
  tl.fromTo('#orb .halo', { scale: last ? 1.8 : 1.35, opacity: 1 }, { scale: last ? 1.45 : 1, opacity: 1, duration: last ? 1.0 : .6, ease: 'power2.out', immediateRender: false }, hit);
  tl.set(nums[i], { opacity: 0 }, hit); tl.set(nums[i + 1], { opacity: 1 }, hit);
  tl.set(bars[i], { background: '#ff9a52', boxShadow: '0 0 12px #ff8a2e' }, hit);
  if (last) {
    tl.fromTo('.dot', { background: '#ffbf7a', boxShadow: '0 0 14px #ff8a2e' }, { background: '#fff0d8', boxShadow: '0 0 20px #ffae5c', duration: .4, immediateRender: false }, hit);
    if (D.ready) tl.fromTo('#ready', { opacity: 0, y: 30 }, { opacity: 1, y: 0, duration: .5, ease: 'power3.out', immediateRender: false }, hit + .15);
  }
  // шар уходит вперёд, код возвращается из глубины
  tl.fromTo('#orbL', { opacity: 1, scale: 1, filter: 'blur(0px)' }, { opacity: 0, scale: .86, filter: 'blur(8px)', duration: .42, ease: 'power3.in', immediateRender: false }, b.t2 - .32);
  tl.fromTo('#codeL', { opacity: .4, scale: 1.16, y: 60, filter: 'blur(14px)' },
    { opacity: 1, scale: 1, y: 0, filter: 'blur(0px)', duration: .7, ease: 'power3.out', immediateRender: false }, b.t2 - .1);
});

/* выскакивающие плашки над кодом (POP в build.py) */
(D.pops || []).forEach((p, k) => {
  const el = document.createElement('div'); el.className = 'pop'; el.id = 'pop' + k; el.textContent = p.text;
  if (p.text.length > 2) { el.style.fontSize = '150px'; el.style.height = '220px'; el.style.lineHeight = '220px'; el.style.left = '160px'; }
  $('#pops').appendChild(el);
  tl.fromTo(el, { opacity: 0, scale: .25, y: 160, rotation: -10 }, { opacity: 1, scale: 1, y: 0, rotation: 4, duration: .5, ease: 'back.out(1.6)', immediateRender: false }, p.t);
  tl.fromTo(el, { opacity: 1, scale: 1, y: 0, rotation: 4 }, { opacity: 0, scale: .55, y: -90, duration: .32, ease: 'power3.in', immediateRender: false }, p.t + 1.0);
});
/* слово из кода растёт, когда его говорят (GROW в build.py) */
(D.grows || []).forEach((g, k) => {
  tl.fromTo('.big' + k, { scale: 1 }, { scale: 1.42, duration: .45, ease: 'back.out(1.7)', immediateRender: false }, g.t);
  tl.fromTo('.big' + k, { scale: 1.42 }, { scale: 1, duration: .4, ease: 'power3.inOut', immediateRender: false }, g.t + 1.15);
});
/* (камера в build.py) */
/* окно комментария (CTA в build.py) */
if (D.cta) {
$('#dlgt').textContent = D.cta.title; $('#dlgs').textContent = D.cta.sub;
[...D.cta.typed.toUpperCase()].forEach((ch) => { const sp = document.createElement('span'); sp.textContent = ch; $('#dlgi').appendChild(sp); });
tl.fromTo('#codeL', { opacity: 1, scale: 1, filter: 'blur(0px)' }, { opacity: .5, scale: 1.08, filter: 'blur(9px)', duration: .7, ease: 'power2.inOut', immediateRender: false }, C.dlg);
tl.fromTo('#dlg', { opacity: 0, y: 220, scale: .85 }, { opacity: 1, y: 0, scale: 1, duration: .6, ease: 'power3.out', immediateRender: false }, C.dlg + .05);
document.querySelectorAll('#dlg .inp span').forEach((s, k) => tl.set(s, { opacity: 1 }, C.plg + k * .07));
tl.fromTo('#ptr', { opacity: 0, x: 120, y: 360 }, { opacity: 1, x: 0, y: 0, duration: .8, ease: 'power3.inOut', immediateRender: false }, C.plg + .15);
tl.fromTo('#dlg .go', { scale: 1 }, { scale: .9, duration: .1, ease: 'power2.in', immediateRender: false }, C.send + .25);
tl.fromTo('#dlg .go', { scale: .9 }, { scale: 1, duration: .35, ease: 'back.out(2)', immediateRender: false }, C.send + .35);
tl.fromTo('#ptr', { scale: 1 }, { scale: .86, duration: .1, immediateRender: false }, C.send + .25);
tl.fromTo('#ptr', { scale: .86 }, { scale: 1, duration: .25, immediateRender: false }, C.send + .35);
tl.set('#go1', { opacity: 0 }, C.send + .35); tl.set('#go2', { opacity: 1 }, C.send + .35);
tl.fromTo('#dlg .go', { background: '#ff4d3a', boxShadow: '0 10px 30px rgba(255,77,58,.4)' }, { background: '#2d9a52', boxShadow: '0 10px 30px rgba(45,154,82,.45)', duration: .3, immediateRender: false }, C.send + .35);
}

tl.set({}, {}, END);
window.__timelines = window.__timelines || {}; window.__timelines['main'] = tl;
</script></body></html>
