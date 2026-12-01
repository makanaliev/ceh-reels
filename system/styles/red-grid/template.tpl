<!doctype html>
<html lang="ru"><head><meta charset="utf-8"><title>__TITLE__</title>
<script src="assets/gsap.min.js"></script>
<style>
/* Motion Styles · стиль Red Grid: красная сетка, белые сцены, огромные цифры, слова капсом. Всё по центру кадра. */
@font-face{font-family:'Bahn','Bahnschrift','Arial Narrow',sans-serif;src:url('assets/fonts/Bahnschrift.ttf') format('truetype');font-weight:300 700;font-stretch:75% 100%}
@font-face{font-family:'Onest';src:url('assets/fonts/Onest.ttf') format('truetype');font-weight:100 900}
:root{--red:#b3020c;--red-hi:#cf0a14;--red-lo:#5e0005;--wine:#6e0a10;--tile:#19191b}
*{box-sizing:border-box;margin:0;padding:0}
body{background:#000}
#main{position:relative;width:1080px;height:1920px;overflow:hidden;background:var(--red-lo)}
.L0{position:absolute;inset:0}
/* фон: красный градиент + тонкая сетка + точки на пересечениях + виньетка */
.bgR{background:radial-gradient(ellipse 85% 60% at 50% 44%,var(--red-hi) 0%,#a3000b 48%,var(--red-lo) 100%)}
.grid{background-image:linear-gradient(rgba(255,255,255,.05) 2px,transparent 2px),linear-gradient(90deg,rgba(255,255,255,.05) 2px,transparent 2px);background-size:60px 60px;background-position:-1px -1px}
.dots{background-image:radial-gradient(circle,rgba(255,215,215,.55) 0 3px,transparent 4px);background-size:120px 120px;background-position:-60px -60px}
.vig{background:radial-gradient(ellipse 75% 60% at 50% 46%,transparent 50%,rgba(25,0,0,.6) 100%)}
.bgW{background:radial-gradient(ellipse 80% 55% at 50% 46%,#fbfbfb 0%,#ececec 50%,#c4c4c4 100%);opacity:0}
.bgW .grid{background-image:linear-gradient(rgba(0,0,0,.035) 2px,transparent 2px),linear-gradient(90deg,rgba(0,0,0,.035) 2px,transparent 2px)}
.bgW .dots{background-image:radial-gradient(circle,rgba(90,0,0,.28) 0 3px,transparent 4px)}
#world{position:absolute;inset:0;transform-origin:50% 45%}
/* огромная тёмная цифра за текстом */
.dig{position:absolute;left:0;right:0;text-align:center;font-family:'Bahn','Bahnschrift','Arial Narrow',sans-serif;font-variation-settings:'wdth' 75,'wght' 700;
  font-size:820px;line-height:820px;height:820px;color:#4a0006;opacity:0;text-shadow:0 30px 80px rgba(0,0,0,.25);z-index:1}
.dig.w{color:#d9cfcf;text-shadow:none}
.dig.sm{font-size:700px;line-height:700px;height:700px}
.dig.pw{color:#e3c4c7;text-shadow:none}
.onw{color:var(--wine)!important;text-shadow:none!important}
/* слова капсом: кусок меняется на кусок */
.cap{position:absolute;left:50px;right:50px;height:420px;display:flex;flex-wrap:wrap;align-content:center;justify-content:center;gap:0 .2em;
  font-family:'Bahn','Bahnschrift','Arial Narrow',sans-serif;font-variation-settings:'wdth' 75,'wght' 700;font-size:150px;line-height:.9;color:#fff;text-align:center;
  text-shadow:0 8px 30px rgba(60,0,0,.35);visibility:hidden;z-index:6}
.cap .w{display:none;opacity:0}
.z-mid{top:450px}
.z-white{top:440px;color:var(--wine);text-shadow:none;font-size:150px}
.z-low{top:1195px;font-size:112px}
.z-end{top:1400px;font-size:112px}
.z-top{top:270px;font-size:120px}
/* иконки-плитки: тёмный скруглённый квадрат, выскакивает белым */
.tile{position:absolute;width:150px;height:150px;border-radius:32px;background:linear-gradient(160deg,#2b2b2e 0%,var(--tile) 55%,#0e0e10 100%);
  box-shadow:0 16px 34px rgba(30,0,0,.5),inset 0 2px 0 rgba(255,255,255,.08);opacity:0;z-index:3}
.tile .fl{position:absolute;inset:0;border-radius:inherit;background:#fff;opacity:0}
.tile img{position:absolute;left:50%;top:50%;width:62%;height:62%;object-fit:contain;transform:translate(-50%,-50%);opacity:0}
.tile img.logo{width:50%;height:50%}
.tile.big{width:260px;height:260px;border-radius:56px;left:410px}
.tile.paper{background:linear-gradient(160deg,#fbf8f2,#e9e2d4)}
.tile.redt{background:linear-gradient(160deg,#e01019,#9c000a);box-shadow:0 16px 34px rgba(30,0,0,.5),inset 0 0 0 3px rgba(255,255,255,.85)}
.badge{position:absolute;width:96px;height:96px;right:-30px;top:-30px;opacity:0}
/* подпись из букв */
.lab{position:absolute;left:40px;right:40px;text-align:center;font-family:'Onest';font-weight:500;font-size:74px;letter-spacing:-.045em;color:#fff;
  white-space:nowrap;z-index:4;text-shadow:0 6px 20px rgba(40,0,0,.35)}
.lab .L{display:inline-block;opacity:0}
.lab .sp{display:inline-block;width:.24em}
.mini{position:absolute;width:220px;text-align:center;font-family:'Onest';font-weight:600;font-size:34px;color:#fff;opacity:0;z-index:4}
/* плашки: тёмные скруглённые карточки, выскакивают как плитки */
@font-face{font-family:'JBMono';src:url('assets/fonts/JetBrainsMono.ttf') format('truetype');font-weight:100 800}
.plate{position:absolute;left:110px;right:110px;border-radius:40px;background:linear-gradient(170deg,#28282b 0%,#161618 60%,#0d0d0f 100%);
  box-shadow:0 26px 60px rgba(25,0,0,.55),inset 0 2px 0 rgba(255,255,255,.08),inset 0 0 0 2px rgba(255,255,255,.04);opacity:0;z-index:3;color:#fff;font-family:'Onest'}
.plate>.fl{position:absolute;inset:0;border-radius:inherit;background:#fff;opacity:0;z-index:5}
.prow{display:flex;align-items:center;gap:24px;height:88px;padding:0 36px;font-size:44px;font-weight:600;letter-spacing:-.025em;white-space:nowrap}
.prow img{width:58px;height:58px;object-fit:contain}
.prow .ok{margin-left:auto;width:50px;height:50px;opacity:0}
.step{left:230px;right:230px;height:120px;display:flex;align-items:center}
.step .prow{font-size:52px}
.term .bar{display:flex;gap:12px;padding:24px 30px 6px}
.term .bar i{width:18px;height:18px;border-radius:50%;background:#ff5f57}.term .bar i+i{background:#febc2e}.term .bar i+i+i{background:#28c840}
.term .prow{font-family:'JBMono';font-weight:600;font-size:30px;letter-spacing:0}
.term .L{opacity:0}.term .sp{display:inline-block;width:.6em}
.caret{display:inline-block;width:22px;height:44px;background:#ff3b3b;margin-left:4px;vertical-align:middle;opacity:0}
.sty{position:absolute;width:290px;height:250px;border-radius:40px;opacity:0;z-index:3;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:16px;
  font-family:'Onest';font-weight:700;font-size:36px;letter-spacing:-.02em;box-shadow:0 26px 60px rgba(25,0,0,.5)}
.sty img{width:120px;height:120px;object-fit:contain}
.sty .fl{position:absolute;inset:0;border-radius:inherit;background:#fff;opacity:0}
.sty.glass{background:linear-gradient(160deg,#252a36,#0b0d12);color:#fff;box-shadow:0 26px 60px rgba(25,0,0,.5),inset 0 2px 0 rgba(255,255,255,.25),inset 0 0 0 2px rgba(255,255,255,.08)}
.sty.paper{background:linear-gradient(160deg,#fffdf8,#e9e1d1);color:#6e0a10}
.sty.redc{background:linear-gradient(160deg,#e3121b,#8f0009);color:#fff;box-shadow:0 26px 60px rgba(25,0,0,.5),inset 0 0 0 4px rgba(255,255,255,.9)}
.bub{display:inline-flex;align-items:center;gap:16px;padding:18px 30px;border-radius:34px;font-size:46px;font-weight:600;letter-spacing:-.02em}
.bub.me{background:#d3101a;margin-left:auto;font-family:'Bahn','Bahnschrift','Arial Narrow',sans-serif;font-variation-settings:'wdth' 75,'wght' 700;font-size:60px;text-transform:uppercase;opacity:0}
.bub.they{background:#2c2c30;opacity:0}
.bub img{width:46px;height:46px}
.bub .L{display:inline-block;opacity:0}.bub .sp{display:inline-block;width:.24em}
.ceh{position:absolute;left:0;right:0;top:560px;text-align:center;font-family:'Bahn','Bahnschrift','Arial Narrow',sans-serif;font-variation-settings:'wdth' 75,'wght' 700;font-size:260px;line-height:470px;
  color:#fff;opacity:0;z-index:5;text-shadow:0 18px 0 #4a0006,0 30px 70px rgba(0,0,0,.35)}
</style></head><body>
<div id="main" data-composition-id="main" data-start="0" data-duration="__END__" data-width="1080" data-height="1920">
<div id="bgc" class="clip" data-start="0" data-duration="__END__" data-track-index="0">
  <div class="L0 bgR"></div><div class="L0 grid"></div><div class="L0 dots"></div>
  <div class="L0 bgW" id="bgW"><div class="L0 grid"></div><div class="L0 dots"></div></div>
  <div class="L0 vig" id="vig"></div>
</div>
<div id="s1" class="clip" data-start="0" data-duration="__END__" data-track-index="1">
 <div id="world">
  <!-- ПРИМЕР. Сцены пишутся под каждый ролик: одна фраза = одна сцена = цифра + плитка/плашка. -->
  <!-- 1 · хук: огромная цифра падает, вокруг выскакивают плитки -->
  <div class="dig" id="d7" style="top:250px">7</div>
  <div class="tile" id="t0" style="left:289px;top:1000px"><img src="assets/emoji/clapper_board.png"><div class="fl"></div></div>
  <div class="tile" id="t1" style="left:465px;top:1000px"><img src="assets/emoji/studio_microphone.png"><div class="fl"></div></div>
  <div class="tile" id="t2" style="left:641px;top:1000px"><img src="assets/emoji/gear.png"><div class="fl"></div></div>

  <!-- 2 · белая сцена: бледная цифра + плашки-шаги -->
  <div class="dig w" id="dW" style="top:420px">7</div>
  <div class="plate step" id="w1" style="top:930px"><div class="prow"><img src="assets/emoji/magnifying_glass_tilted_left.png">Найти</div><div class="fl"></div></div>
  <div class="plate step" id="w2" style="top:1080px"><div class="prow"><img src="assets/emoji/gear.png">Установить</div><div class="fl"></div></div>

  <!-- 3 · пункт 1: цифра, большая плитка, подпись из букв, плашка со строками-галочками -->
  <div class="dig sm" id="p1" style="top:200px">1</div>
  <div class="tile big" id="tP1" style="top:380px"><img id="i1a" src="assets/emoji/memo.png"><img id="i1b" class="logo" src="assets/logos/claude-w.svg"><div class="fl"></div></div>
  <div class="lab" id="lb1" style="top:790px">__LB1__</div>
  <div class="plate" id="pl1" style="top:910px;padding:16px 0">
    <div class="prow" id="r1a"><img src="assets/emoji/speech_balloon.png">Слова в такт речи<img class="ok" src="assets/emoji/check_mark_button.png"></div>
    <div class="prow" id="r1b"><img src="assets/emoji/musical_notes.png">Звуки<img class="ok" src="assets/emoji/check_mark_button.png"></div><div class="fl"></div></div>

  <!-- 4 · CTA: плитка Instagram + большое слово -->
  <div class="tile big" id="tIG" style="top:880px"><img class="logo" src="assets/logos/instagram-w.svg"><div class="fl"></div></div>
 </div>
 __CAPS__
</div>
<audio id="vo" class="clip" src="assets/voice.wav" data-start="0" data-duration="__VDUR__" data-track-index="5" data-volume="1"></audio>
__AUDIO__
</div>
<script>
const C = __CUES__, END = C.END, WHITE = __WHITE__;
const tl = gsap.timeline({ paused: true });
const B = px => `blur(${px}px)`;
const $$ = s => Array.from(document.querySelectorAll(s));

/* плитка выскакивает: белый квадрат с размытием -> тёмная плитка -> в ней проявляется значок */
function pop(sel, t, dx = 46) {
  const el = document.querySelector(sel);
  tl.fromTo(el, { opacity: 0, scale: .5, x: dx, filter: B(12) }, { opacity: 1, scale: 1, x: 0, filter: B(0), duration: .34, ease: 'expo.out', immediateRender: true }, t);
  tl.fromTo(el.querySelector('.fl'), { opacity: 1 }, { opacity: 0, duration: .16, ease: 'power2.in', immediateRender: false }, t + .05);
  const img = el.querySelector('img');
  if (!img) return;
  tl.fromTo(img, { opacity: 0, scale: .55, filter: B(8) }, { opacity: 1, scale: 1, filter: B(0), duration: .26, ease: 'back.out(2)', immediateRender: false }, t + .08);
}
/* значок в плитке меняется через белую вспышку */
function swap(tile, from, to, t) {
  const el = document.querySelector(tile);
  tl.fromTo(el.querySelector('.fl'), { opacity: 0 }, { opacity: .95, duration: .05, ease: 'none', immediateRender: false }, t);
  tl.to(el.querySelector('.fl'), { opacity: 0, duration: .18, ease: 'power2.in' }, t + .07);
  tl.set(el.querySelector('.fl'), { opacity: 0 }, t + .26);
  tl.set(from, { opacity: 0 }, t + .05);
  tl.fromTo(to, { opacity: 0, scale: .6, filter: B(8) }, { opacity: 1, scale: 1, filter: B(0), duration: .26, ease: 'back.out(2)', immediateRender: false }, t + .06);
}
/* огромная цифра падает сверху из размытия */
function digIn(sel, t, o = .78) {
  tl.fromTo(sel, { opacity: 0, y: -240, scaleY: 1.25, filter: B(26) }, { opacity: o, y: 0, scaleY: 1, filter: B(0), duration: .38, ease: 'expo.out', immediateRender: true }, t);
}
/* уход группы: размытие + лёгкое уменьшение */
function out(sels, t, d = .2) {
  tl.to(sels, { opacity: 0, scale: .88, filter: B(14), duration: d, ease: 'power3.in', overwrite: false }, t);
  tl.set(sels, { opacity: 0 }, t + d);
}
/* подпись из букв: каждая влетает снизу-слева и уменьшается до размера */
function letters(sel) {
  $$(sel + ' .L').forEach(s => {
    const t = +s.dataset.t;
    tl.fromTo(s, { opacity: 0, x: -24, y: 34, scale: 1.7, filter: B(5) }, { opacity: 1, x: 0, y: 0, scale: 1, filter: B(0), duration: .24, ease: 'power3.out', immediateRender: true }, t);
  });
}

/* плашка выскакивает: белая вспышка -> тёмная карточка */
function plate(sel, t, dy = 40, rot = 0) {
  const el = document.querySelector(sel);
  tl.fromTo(el, { opacity: 0, scale: .7, y: dy, rotation: 0, filter: B(14) }, { opacity: 1, scale: 1, y: 0, rotation: rot, filter: B(0), duration: .38, ease: 'expo.out', immediateRender: true }, t);
  tl.fromTo(el.querySelector('.fl'), { opacity: .95 }, { opacity: 0, duration: .2, ease: 'power2.in', immediateRender: false }, t + .05);
  tl.set(el.querySelector('.fl'), { opacity: 0 }, t + .25);
}
/* строка внутри плашки въезжает слева из размытия, галочка щёлкает */
function row(sel, t) {
  tl.fromTo(sel, { opacity: 0, x: -50, filter: B(10) }, { opacity: 1, x: 0, filter: B(0), duration: .3, ease: 'power3.out', immediateRender: true }, t);
  const ok = document.querySelector(sel + ' .ok');
  if (ok) tl.fromTo(ok, { opacity: 0, scale: .3 }, { opacity: 1, scale: 1, duration: .28, ease: 'back.out(2.5)', immediateRender: true }, t + .22);
}
/* печать в терминале: буквы появляются сразу, без полёта */
function typed(sel) { $$(sel + ' .L').forEach(s => tl.set(s, { opacity: 1 }, +s.dataset.t)); }

/* ---------- слова капсом ---------- */
const SWITCH = WHITE.flat();
const isW = t => WHITE.some(([a, b]) => t >= a && t < b);
$$('.cap').forEach((c, ci) => {
  const a = +c.dataset.a, white = c.classList.contains('z-white');
  const b = Math.min(+c.dataset.b, ...SWITCH.filter(x => x > a + .05));
  if (isW(a)) c.classList.add('onw');
  tl.set(c, { visibility: 'visible' }, Math.max(0, a - .06));
  c.querySelectorAll('.w').forEach((w, wi) => {
    const t = Math.max(0, +w.dataset.t - .05);
    if (ci === 0 && wi === 0) { tl.set(w, { display: 'inline-block', opacity: 1 }, 0); return; }
    tl.set(w, { display: 'inline-block' }, t);
    if (white) tl.fromTo(w, { opacity: 0, scale: 1.06, filter: B(22) }, { opacity: 1, scale: 1, filter: B(0), duration: .42, ease: 'power2.out', immediateRender: true }, t);
    else tl.fromTo(w, { opacity: 0, y: 26, scale: 1.18, filter: B(12) }, { opacity: 1, y: 0, scale: 1, filter: B(0), duration: .2, ease: 'power3.out', immediateRender: true }, t);
  });
  if (b < END - .01) {
    tl.to(c, { opacity: 0, filter: B(10), duration: .08, ease: 'none' }, b - .1);
    tl.set(c, { visibility: 'hidden' }, b);
  }
});

/* в белое и обратно: фон + виньетка (времена из WHITE в build.py) */
function toWhite(t) { tl.to('#bgW', { opacity: 1, duration: .14, ease: 'power2.out' }, t); tl.to('#vig', { opacity: .35, duration: .14 }, t); }
function toRed(t) { tl.to('#bgW', { opacity: 0, duration: .14, ease: 'power2.in' }, t); tl.to('#vig', { opacity: 1, duration: .14 }, t); }
WHITE.forEach(([a, b]) => { toWhite(a - .02); if (b < END - .1) toRed(b); });

/* ---------- 1 · хук ---------- */
digIn('#d7', C.seven - .04);
['#t0', '#t1', '#t2'].forEach((s, i) => pop(s, C.seven + .25 + i * .3));

/* ---------- 2 · белая сцена ---------- */
out(['#d7', '#t0', '#t1', '#t2'], C.w1 - .3, .16);
tl.fromTo('#dW', { opacity: 0, scale: 1.12, filter: B(30) }, { opacity: 1, scale: 1, filter: B(0), duration: .9, ease: 'power2.out', immediateRender: true }, C.w1 - .1);
plate('#w1', C.w1 - .05, 40, -3); plate('#w2', C.w1 + .6, 40, 2.5);
out(['#dW', '#w1', '#w2'], C.back - .16, .14);

/* ---------- 3 · пункт 1 ---------- */
digIn('#p1', C.p1 - .03, .9);
pop('#tP1', C.p1 + .2, 0);
letters('#lb1');
swap('#tP1', '#i1a', '#i1b', C.p1 + 1.2);
plate('#pl1', C.p1 + 1.6);
row('#r1a', C.p1 + 1.9); row('#r1b', C.p1 + 2.3);

/* ---------- 4 · CTA ---------- */
out(['#p1', '#tP1', '#lb1', '#pl1'], C.cta - .18, .16);
pop('#tIG', C.cta + .25, 0);

/* камера: медленный наезд внутри каждой сцены, без покачиваний */
[[0, C.w1], [C.w1, C.back], [C.back, C.p1], [C.p1, C.cta]].forEach(([a, b]) => {
  tl.fromTo('#world', { scale: 1 }, { scale: 1.035, duration: b - a - .05, ease: 'none', immediateRender: false }, a);
});
tl.fromTo('.grid, .dots', { backgroundPositionY: 0 }, { backgroundPositionY: -240, duration: END, ease: 'none', immediateRender: true }, 0);

tl.set({}, {}, END);
window.__timelines = window.__timelines || {}; window.__timelines['main'] = tl;
</script></body></html>
