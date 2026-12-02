<!doctype html>
<html lang="ru"><head><meta charset="utf-8"><title>__TITLE__</title>
<script src="assets/gsap.min.js"></script>
<style>
/* Motion Styles · Ember Glass: тёплый почти чёрный, оранжевый Claude #D97757, стекло с толстой кромкой */
@font-face{font-family:'Onest';src:url('assets/fonts/Onest.ttf') format('truetype');font-weight:100 900}
@font-face{font-family:'JBMono';src:url('assets/fonts/JetBrainsMono.ttf') format('truetype');font-weight:100 800}
*{box-sizing:border-box;margin:0;padding:0}
html,body{width:1080px;height:1920px;background:#080706;overflow:hidden}
#main{position:relative;width:1080px;height:1920px;overflow:hidden;font-family:Onest;color:#F5F0E8;--acc:#D97757;--ink2:#A39A92}
.full{position:absolute;left:0;top:0;width:1080px;height:1920px}
.base{background:radial-gradient(90% 60% at 50% 48%,#1E1915 0%,#120F0D 50%,#080706 100%)}
.grain{opacity:.09;mix-blend-mode:overlay;pointer-events:none;
  background-image:url("data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' width='240' height='240'><filter id='n'><feTurbulence type='fractalNoise' baseFrequency='.9' numOctaves='2' stitchTiles='stitch'/></filter><rect width='240' height='240' filter='url(%23n)'/></svg>")}
svg.th{position:absolute;left:0;top:0;width:1080px;height:1920px;overflow:visible}
svg.th path{fill:none;stroke-linecap:round}
/* клетки и стена */
.cell{position:absolute;width:170px;height:302px;border-radius:26px;background-size:cover;background-position:center}
.cell .pl{position:absolute;left:50%;top:50%;width:70px;height:70px;margin:-35px 0 0 -35px;background:var(--acc);
  -webkit-mask:url('assets/icons/plus.svg') center/contain no-repeat;opacity:0}
/* огонёк — звёздочка Claude */
.spark{position:absolute;width:26px;height:26px;margin:-13px 0 0 -13px}
.spark::before{content:"";position:absolute;left:-107px;top:-107px;width:240px;height:240px;border-radius:50%;
  background:radial-gradient(circle,rgba(240,150,110,.55) 0%,rgba(217,119,87,.28) 28%,rgba(217,119,87,.08) 52%,rgba(217,119,87,0) 70%)}
.spark::after{content:"";position:absolute;left:-17px;top:-17px;width:60px;height:60px;background:#E8875F;
  -webkit-mask:url('assets/logos/claude.svg') center/contain no-repeat;transform:rotate(var(--rot,0deg))}
/* подпись сверху, слово за словом */
#cap .hl{position:absolute;top:236px;left:70px;right:70px;text-align:center;font:600 54px/1.26 Onest;letter-spacing:-1.2px;opacity:0;
  color:#F5F0E8;text-shadow:0 2px 22px rgba(0,0,0,.75),0 1px 4px rgba(0,0,0,.6)}
#cap .w{display:inline-block;opacity:0;position:relative}
/* приём «уголёк»: ключевое слово разгорается оранжевым и остывает до кремового (цвет и свечение — в emberKey) */
#cap .k{display:inline-block;font-weight:800}
/* приём «нить подчёркивает речь»: под сказанным словом нить рисует тонкую светящуюся линию (threadLine) */
#cap .u{position:absolute;left:0;right:-.3em;bottom:-.04em;height:3px;border-radius:2px;transform-origin:0 50%;transform:scaleX(0);
  background:linear-gradient(90deg,rgba(255,226,208,.35),rgba(255,214,190,.85) 70%,#FFD9C4);box-shadow:0 0 10px rgba(217,119,87,.75)}
#cap .u.last{right:0}
/* приём «луч по стеклу»: тёплый блик пробегает по кромке стеклянной плашки (glassBeam) */
.beam{position:absolute;inset:0;border-radius:inherit;padding:6px;pointer-events:none;z-index:6;opacity:0;
  background:conic-gradient(from var(--a,0deg),rgba(255,210,185,0) 0deg,rgba(255,210,185,0) 200deg,rgba(233,128,92,.55) 290deg,rgba(255,190,160,.9) 335deg,#FFE3D4 350deg,#fff 355deg,rgba(255,210,185,0) 360deg);
  -webkit-mask:linear-gradient(#000 0 0) content-box,linear-gradient(#000 0 0);-webkit-mask-composite:xor;mask-composite:exclude;
  filter:drop-shadow(0 0 8px rgba(217,119,87,.9))}
/* карточки на нитях */
.nd{position:absolute;opacity:0}
.nd .dot{position:absolute;left:-8px;top:-8px;width:16px;height:16px;border-radius:50%;background:#FFE9DE;box-shadow:0 0 0 3px rgba(217,119,87,.5),0 0 22px 6px rgba(217,119,87,.6)}
.nd .bx{position:absolute;left:26px;top:-50px;display:flex;align-items:flex-start;gap:22px;white-space:nowrap}
.ic{position:relative;width:84px;height:84px;flex:none;border:1.5px solid rgba(255,255,255,.55);border-radius:20px;display:grid;place-items:center;
  background:rgba(255,255,255,.04);margin-top:4px}
.gl::before,.chip::before{content:"";position:absolute;inset:0;border-radius:inherit;padding:2.5px;pointer-events:none;
  background:linear-gradient(170deg,#fff 0%,rgba(255,255,255,.5) 16%,rgba(255,255,255,.14) 50%,rgba(255,255,255,.55) 100%);
  -webkit-mask:linear-gradient(#000 0 0) content-box,linear-gradient(#000 0 0);-webkit-mask-composite:xor;mask-composite:exclude}
.ic img{width:46px;height:46px}
.eq{display:flex;align-items:center;gap:7px;height:50px;margin-top:16px}
.eq i{width:7px;border-radius:4px;background:linear-gradient(180deg,#FFD9C4,#D97757)}
.nd .tt{display:flex;align-items:baseline;gap:16px;margin-top:2px}
.nd b{font:700 50px/1 Onest;letter-spacing:-1.2px;color:#FFF7F0}
.nd small{font:500 22px/1 JBMono;color:var(--ink2)}
.chips{display:flex;flex-wrap:wrap;gap:12px;margin-top:16px;width:640px}
.chip{position:relative;display:flex;align-items:center;gap:10px;height:50px;padding:0 20px;border-radius:16px;opacity:0;
  font:500 25px/1 JBMono;color:#F2E6DC;background:linear-gradient(160deg,rgba(255,255,255,.12),rgba(255,255,255,.03))}
.chip img{width:32px;height:32px}
.ic .lg{width:46px;height:46px;background:#E8875F;-webkit-mask:url('assets/logos/claude.svg') center/contain no-repeat}
#pl li .lg{width:42px;height:42px;background:#E8875F;-webkit-mask:url('assets/logos/claude.svg') center/contain no-repeat}
.chip .lg{width:30px;height:30px;background:#E8875F;-webkit-mask:url('assets/logos/claude.svg') center/contain no-repeat}
.chip.acc{background:linear-gradient(160deg,rgba(217,119,87,.5),rgba(217,119,87,.18));color:#fff}
.chip.pill{border-radius:25px}
.chip.card{border-radius:10px;background:linear-gradient(160deg,rgba(255,255,255,.22),rgba(255,255,255,.08))}
/* стекло с толстой светлой кромкой */
.gl{position:absolute;overflow:hidden;
  background:linear-gradient(160deg,rgba(255,255,255,.11),rgba(255,255,255,.03) 45%,rgba(255,255,255,.06));
  backdrop-filter:blur(22px) saturate(1.4);-webkit-backdrop-filter:blur(22px) saturate(1.4);
  box-shadow:0 50px 100px -20px rgba(0,0,0,.7),inset 0 0 50px rgba(255,255,255,.04)}
.gl::before{padding:3px;z-index:3;background:linear-gradient(170deg,#fff 0%,rgba(255,255,255,.55) 14%,rgba(255,255,255,.16) 45%,rgba(255,255,255,.3) 80%,rgba(255,255,255,.75) 100%)}
.hd{position:absolute;left:22px;right:22px;top:22px;height:118px;border-radius:28px;display:flex;align-items:center;gap:24px;padding:0 24px;
  background:linear-gradient(180deg,rgba(255,255,255,.1),rgba(255,255,255,.02))}
.hd img{width:80px;height:80px}
.hd b{display:block;font:700 50px/1 Onest;letter-spacing:-1px}
.hd small{display:block;margin-top:10px;font:500 24px/1 JBMono;color:var(--ink2)}
#pl ul{position:absolute;left:46px;right:24px;top:172px;list-style:none}
#pl li{display:flex;align-items:center;gap:24px;height:84px;font:500 40px/1 Onest;color:#D8CFC8;white-space:nowrap}
#pl li img{width:42px;height:42px;opacity:.9}
#pl li span{margin-left:auto;margin-right:28px;width:30px;height:30px;background:var(--acc);-webkit-mask:url('assets/icons/check.svg') center/contain no-repeat}
#mini{position:absolute;inset:0;display:grid;place-items:center;align-content:center;gap:22px;opacity:0}
#mini img{width:120px;height:120px}
#mini b{font:700 44px/1 Onest;letter-spacing:-1px}
/* карусель */
#stage{perspective:2600px;perspective-origin:540px 900px}
.c3{position:absolute;left:-125px;top:-222px;width:250px;height:444px;transform-style:preserve-3d}
.c3 .fc{position:absolute;inset:0;border-radius:36px;background:#1a1512 center top/cover;transform:translateZ(7px);backface-visibility:hidden;overflow:hidden}
.c3 .fc::after,.hero::after{content:"";position:absolute;inset:0;border-radius:inherit;padding:3px;pointer-events:none;
  background:linear-gradient(170deg,#fff,rgba(255,255,255,.25) 50%,rgba(255,255,255,.6));
  -webkit-mask:linear-gradient(#000 0 0) content-box,linear-gradient(#000 0 0);-webkit-mask-composite:xor;mask-composite:exclude}
.c3 .bk{position:absolute;inset:0;border-radius:36px;background:#17120f;transform:rotateY(180deg) translateZ(7px);backface-visibility:hidden}
.c3 .sd{position:absolute;background:linear-gradient(90deg,#120e0c,#2a211c 50%,#120e0c)}
.c3 .r{left:243px;top:36px;width:14px;height:372px;transform:rotateY(90deg)}
.c3 .l{left:-7px;top:36px;width:14px;height:372px;transform:rotateY(-90deg)}
.c3 .sys{background:linear-gradient(160deg,#2a231f,#16110e);display:grid;place-items:center;align-content:center;gap:18px}
.c3 .sys img{width:110px;height:110px}
.c3 .sys b{font:700 40px/1 Onest;letter-spacing:-1px}
.hero{position:absolute;left:540px;top:1030px;width:250px;height:444px;border-radius:36px;overflow:hidden;opacity:0;background:#111;
  box-shadow:0 60px 120px rgba(0,0,0,.7)}
.hero video,.hero img{position:absolute;left:0;top:0;width:100%;height:100%;object-fit:cover;display:block}
.lab{position:absolute;left:0;right:0;top:1440px;display:flex;justify-content:center;opacity:0}
.lab div{position:relative;display:flex;align-items:center;gap:18px;height:84px;padding:0 34px;border-radius:42px;font:700 40px/1 Onest;letter-spacing:-.5px;
  background:linear-gradient(160deg,rgba(255,255,255,.14),rgba(255,255,255,.04));box-shadow:0 20px 50px rgba(0,0,0,.5)}
.lab div::before{content:"";position:absolute;inset:0;border-radius:inherit;padding:2.5px;background:linear-gradient(170deg,#fff,rgba(255,255,255,.2) 55%,rgba(255,255,255,.5));
  -webkit-mask:linear-gradient(#000 0 0) content-box,linear-gradient(#000 0 0);-webkit-mask-composite:xor;mask-composite:exclude}
.lab i{font:600 26px/1 JBMono;font-style:normal;color:var(--acc)}
/* финал */
.pilltxt{position:absolute;inset:0;display:flex;align-items:center;justify-content:center;gap:26px;font:700 76px/1 Onest;letter-spacing:-2px;white-space:nowrap;z-index:4}
.pilltxt i{width:74px;height:74px;background:#E8875F;-webkit-mask:url('assets/logos/claude.svg') center/contain no-repeat;transform:rotate(var(--rot,0deg))}
#cta .in{position:absolute;left:120px;right:110px;top:0;bottom:0;display:flex;align-items:center;font:700 52px/1 Onest;letter-spacing:2px;z-index:4}
#cta .in em{font:500 34px/1 Onest;font-style:normal;letter-spacing:0;color:rgba(255,255,255,.4);position:absolute}
#cta .in span{opacity:0}
#cta .in u{display:inline-block;width:4px;height:56px;margin-left:6px;background:var(--acc);text-decoration:none}
#cta .em{position:absolute;left:30px;top:33px;width:64px;height:64px;z-index:4}
#cta .go{position:absolute;right:24px;top:24px;width:82px;height:82px;border-radius:50%;background:rgba(255,255,255,.12);display:grid;place-items:center;z-index:4}
#cta .go span{width:40px;height:40px;background:#fff;-webkit-mask:url('assets/icons/arrow-up.svg') center/contain no-repeat}
</style></head><body>
<div id="main" data-composition-id="main" data-start="0" data-duration="__END__" data-width="1080" data-height="1920">
<div id="s" class="clip full" data-start="0" data-duration="__END__" data-track-index="1">
  <div class="full base"></div>
  <div id="grid" class="full"></div>
  <svg class="th" viewBox="0 0 1080 1920">
    <defs><radialGradient id="rg"><stop offset=".72" stop-color="#fff"/><stop offset="1" stop-color="#000"/></radialGradient>
      <mask id="mk" maskUnits="userSpaceOnUse" x="-400" y="-400" width="1880" height="2720"><circle id="mkc" cx="540" cy="1010" r="0" fill="url(#rg)"/></mask></defs>
    <g id="bgT" mask="url(#mk)"></g><g id="mainT"></g>
    <rect id="rim" x="180" y="690" width="720" height="620" rx="40" pathLength="1" fill="none" stroke="#fff" stroke-width="3" stroke-dasharray="1 1" stroke-dashoffset="1"/>
  </svg>

  <!-- карточки на нитях (из ITEMS в build.py) -->
  __NODES__

  <!-- карусель: настоящий 3D-круг карточек (одобрен в ролике 24) -->
  <div id="stage" class="full" style="opacity:0" data-real-3d>
    <div id="wrap" style="position:absolute;left:540px;top:1030px;transform-style:preserve-3d"><div id="ring" style="position:absolute;left:0;top:0;transform-style:preserve-3d"></div></div></div>
  __VID__
  <div class="lab" id="lab"><div><i id="labn"></i><span id="labt"></span></div></div>

  <!-- стеклянная плашка: пункты стягиваются в неё -->
  <div class="gl" id="pl" style="opacity:0;border-radius:40px">
    <div id="cont"><div class="hd"><img src="__CHROME__"><div><b>__GT__</b><small>__GS__</small></div></div>
    <ul>__ROWS__</ul></div>
    <div id="mini"><img src="__CHROME__"><b>__GT__</b></div>
  </div>

  <div class="spark" id="sp"></div>

  <!-- финал -->
  <div class="gl" id="pill" style="left:200px;top:870px;width:680px;height:170px;border-radius:85px;opacity:0"><div class="pilltxt"><i id="pst"></i>__PILL__</div></div>
  __CTA__

  <div id="topsh" class="full" style="z-index:9;opacity:0;background:linear-gradient(180deg,rgba(8,7,6,.85) 0%,rgba(8,7,6,.5) 22%,rgba(8,7,6,0) 34%)"></div>
  <div id="cap" class="full" style="z-index:10">
__HL__
  </div>
  <div class="full grain" style="z-index:11"></div>
</div>
<audio id="vo" class="clip" src="assets/voice.wav" data-start="0" data-duration="__VDUR__" data-track-index="5" data-volume="1"></audio>
<audio id="fx" class="clip" src="assets/sfx_mix.wav" data-start="0" data-duration="__END__" data-track-index="6" data-volume="0.6"></audio>
<audio id="mu" class="clip" src="assets/music_bed.wav" data-start="0" data-duration="__END__" data-track-index="7" data-volume="1"></audio>
</div>
<script>
/* Ember Glass · всё время берётся из C (слова озвучки), состав — из CFG. Править build.py, не этот файл. */
const C = __CUES__, CFG = __CFG__, END = C.END;
const $ = id => document.getElementById(id);
const cl = x => Math.min(1, Math.max(0, x)), P = (t, a, b) => cl((t - a) / (b - a)), L = (a, b, k) => a + (b - a) * k;
const E = x => 1 - Math.pow(1 - x, 3), EX = x => x >= 1 ? 1 : 1 - Math.pow(2, -10 * x), EIO = x => x < .5 ? 4 * x * x * x : 1 - Math.pow(-2 * x + 2, 3) / 2;
const NS = 'http://www.w3.org/2000/svg', ACC = '217,119,87';
const G0 = C.G0, M = C.M, HO = M + .62;
const NCAR = CFG.car.length, LASTH = NCAR - 1;
const NM = CFG.car.map((_, i) => C['n' + i]);

/* плашка: высота по числу строк, центр на 1000 */
const PH = 200 + CFG.rows * 84, PT = 1000 - PH / 2;
$('rim').setAttribute('y', PT); $('rim').setAttribute('height', PH);

/* клетки: каждая плывёт и переносится через край сама, поэтому картинки в них не меняются местами */
const CW = 170, CH = 302, PX = 200, PY = 336, NCOL = 8, NROW = 9;
const TH = CFG.thumbs.length ? CFG.thumbs.map(f => `assets/thumbs/${f}.jpg`) : CFG.car.map(c => `assets/posters/${c[1]}.jpg`);
const cells = [];
for (let r = 0; r < NROW; r++) for (let c = 0; c < NCOL; c++) {
  const d = document.createElement('div'); d.className = 'cell'; d.innerHTML = '<i class="pl"></i>'; $('grid').appendChild(d);
  cells.push({ d, r, c, pl: d.firstChild, img: TH.length ? `url(${TH[(r * 7 + c * 4 + r * c) % TH.length]})` : 'none' });
}
const cellXY = (o, t) => [((o.c * PX + t * 16 + 220) % (NCOL * PX)) - 220, ((o.r * PY + t * 26 + 340) % (NROW * PY)) - 340];
const near = (t, x, y, skip) => { let b = null, bd = 1e9; cells.forEach(o => { if (skip.includes(o)) return; const [cx, cy] = cellXY(o, t);
  const d = Math.hypot(cx - x, cy - y); if (d < bd) { bd = d; b = o; } }); return b; };
const HASFIN = C.shrink < 1e5;
const LAND = NCAR && HASFIN ? near(C.shrink + .7, 455, 790, []) : null;
if (LAND) LAND.img = `url(assets/posters/${CFG.car[LASTH][1]}.jpg)`;
const NEW = [];
if (CFG.adds && C.add < 1e5) [[90, 1250], [800, 1330], [790, 420]].slice(0, CFG.adds).forEach(([x, y]) => {
  const o = near(C.add, x, y, LAND ? [LAND, ...NEW] : NEW); o.nw = NEW.length; o.img = 'none'; NEW.push(o); });

/* нити фоном */
const bgT = [];
for (let i = 0; i < 14; i++) { const p = document.createElementNS(NS, 'path'); $('bgT').appendChild(p); bgT.push(p); }
/* нити от огонька к карточкам */
const A0 = [130, 1010];
const ND = [...document.querySelectorAll('.nd')];
const DP = ND.map((_, i) => [i % 2 ? 310 : 250, 1000 + (i - (ND.length - 1) / 2) * 180]);
ND.forEach((n, i) => { n.style.left = DP[i][0] + 'px'; n.style.top = DP[i][1] + 'px'; });
const mT = DP.map(([dx, dy]) => { const p = document.createElementNS(NS, 'path'); p.setAttribute('pathLength', 1);
  p.setAttribute('stroke', 'rgba(255,236,224,.85)'); p.setAttribute('stroke-width', 2.2); p.setAttribute('stroke-dasharray', '1 1');
  p.setAttribute('d', `M${A0[0]} ${A0[1]} C ${A0[0] + 200} ${A0[1]}, ${dx - 220} ${dy}, ${dx} ${dy}`); $('mainT').appendChild(p); return p; });
const CT = ND.map(n => C[n.dataset.w]);
const EQS = [...document.querySelectorAll('.eq')].map(e => ({ t: C[e.dataset.w],
  bars: [...Array(16)].map(() => { const b = document.createElement('i'); e.appendChild(b); return b; }) }));
const CHIPS = [...document.querySelectorAll('.chip')].map(el => ({ el, t: C[el.dataset.w] }));

/* карусель: 10 карточек вплотную по наклонённому кругу; первая — плашка, дальше постеры, остальные — кадры */
const NC = 10, STEP = 36, R = Math.round(262 / (2 * Math.sin(Math.PI / NC)));
const FILL = TH.length ? TH : ['none'];
const FACE = ['sys', ...CFG.car.map(c => `assets/posters/${c[1]}.jpg`)];
for (let j = 0; FACE.length < NC; j++) FACE.push(FILL[(j * 5 + 2) % FILL.length]);
const C3 = NCAR ? FACE.map(f => { const c = document.createElement('div'); c.className = 'c3';
  const bg = f === 'sys' || f === 'none' ? '' : `style="background-image:url(${f})"`;
  c.innerHTML = `<div class="bk"></div><div class="sd r"></div><div class="sd l"></div><div class="fc${f === 'sys' ? ' sys' : ''}" ${bg}>` +
    (f === 'sys' ? `<img src="${CFG.chrome}"><b>${CFG.title}</b>` : '') + '</div>';
  $('ring').appendChild(c); return c; }) : [];
const HERO = CFG.car.map((_, i) => $('h' + i));
const pad = k => String(k).padStart(2, '0');

/* подпись */
const RIMP = (() => { const r = $('rim'), l = r.getTotalLength(); return [...Array(401)].map((_, i) => { const p = r.getPointAtLength(l * i / 400); return [p.x, p.y]; }); })();
const HL = [...document.querySelectorAll('#cap .hl')].map(g => ({ g, a: +g.dataset.a,
  ws: [...g.querySelectorAll('.w')].map(w => ({ w, t: +w.dataset.t, e: +w.dataset.e, k: w.querySelector('.k'), u: w.querySelector('.u') })) }));

/* ===== три приёма стиля ===== */
// 1. уголёк: слово разгорается оранжевым #D97757 с тёплым свечением и медленно остывает до кремового
function emberKey(el, t, tw, cool = 1.8) {
  const heat = E(P(t, tw - .05, tw + .25)) * (1 - EIO(P(t, tw + .45, tw + .45 + cool)));
  const c = [L(245, 233, heat), L(240, 128, heat), L(232, 92, heat)].map(Math.round);
  el.style.color = `rgb(${c})`;
  el.style.textShadow = `0 0 ${18 * heat}px rgba(${ACC},${.95 * heat}),0 0 ${46 * heat}px rgba(${ACC},${.6 * heat}),0 2px 22px rgba(0,0,0,.75)`;
  el.style.transform = `scale(${1 + .06 * heat})`;
}
// 2. луч по стеклу: блик пробегает по кромке плашки за d секунд (в .gl/.lab автоматически добавлен .beam)
function glassBeam(el, t, t0, d = 1.6) {
  const b = el.querySelector(':scope > .beam'), p = P(t, t0, t0 + d);
  b.style.opacity = p > 0 && p < 1 ? Math.min(1, Math.sin(Math.PI * p) * 1.4) : 0;
  b.style.setProperty('--a', L(-90, 330, p < .5 ? 2 * p * p : 1 - Math.pow(-2 * p + 2, 2) / 2) + 'deg');
}
const beamAll = (el, t, list) => { if (!el) return; const b = el.querySelector(':scope > .beam'); b.style.opacity = 0;
  list.forEach(t0 => { if (t >= t0 && t <= t0 + 1.6) glassBeam(el, t, t0); }); };
document.querySelectorAll('.gl, .lab > div').forEach(el => { const b = document.createElement('i'); b.className = 'beam'; el.appendChild(b); });
// 3. нить под речью: линия дорисовывается под словом, пока оно звучит
function threadLine(u, t, ts, te) { u.style.transform = `scaleX(${E(P(t, ts, te + .05))})`; }

function render(t) {
  // ---- клетки: еле видные, по ним идёт тёплая волна; в финале заполняются картинками и размываются ----
  const fill = E(P(t, C.shrink - .1, C.shrink + .5)), bl = E(P(t, C.pill - .3, C.pill + .5)), wave = (t * 420) % 2900 - 500;
  $('grid').style.opacity = E(P(t, C.sys - .2, C.sys + 1.4));
  cells.forEach(o => { const [x, y] = cellXY(o, t), v = Math.exp(-Math.pow((x + y * .45 - wave) / 240, 2));
    const s = o.d.style; s.left = x + 'px'; s.top = y + 'px';
    if (o.nw !== undefined) {
      const a = E(P(t, C.add + o.nw * .13, C.add + o.nw * .13 + .35));
      s.boxShadow = `inset 0 0 0 ${2 + a}px rgba(${ACC},${.05 + .14 * v + .75 * a}),0 0 ${50 * a}px rgba(${ACC},${.35 * a})`;
      s.backgroundColor = `rgba(${ACC},${.01 + .035 * v + .14 * a})`;
      o.pl.style.opacity = a; o.pl.style.transform = `scale(${L(.3, 1, a)})`;
      s.filter = bl > 0 ? `blur(${bl * 10}px)` : 'none';
      return; }
    s.boxShadow = `inset 0 0 0 2px rgba(240,190,165,${.03 + .14 * v})`;
    s.backgroundColor = `rgba(${ACC},${.01 + .035 * v})`;
    s.backgroundImage = fill > 0 ? o.img : 'none';
    s.filter = fill > 0 ? `brightness(${L(.62, .34, bl) * L(.3, 1, fill)}) blur(${2.5 * fill + bl * 13.5}px)` : 'none';
    if (o === LAND) s.opacity = t < C.shrink + .68 ? 0 : 1; });
  $('grid').style.transform = `scale(${L(1, 1.06, bl)})`;
  $('topsh').style.opacity = Math.max(fill, E(P(t, C.full, C.full + .6)));

  // ---- нити фоном: расходятся от звёздочки, в финале сходятся к таблетке ----
  $('mkc').setAttribute('r', L(L(0, 150, E(P(t, .1, 1))), 1900, EIO(P(t, C.sys - .2, C.sys + 1.5))));
  const kc = EIO(P(t, C.pill - .3, C.pill + .9)), sx0 = L(110, -110, t / END), sy0 = L(30, -30, t / END);
  bgT.forEach((p, k) => { const up = k % 2 ? 1 : -1, base = 260 + k * 118, A = 70 + (k % 4) * 30, Lk = 150 + (k % 5) * 40; let d = '';
    for (let x = -260; x <= 1340; x += 24) { let y = base + up * (x - 540) * .42 + A * Math.sin(x / Lk + k * 1.3 + t * .35);
      y = L(y, 955 + (y - 955) * .06, kc * .85); d += (d ? ' L' : 'M') + (x + sx0) + ',' + (y + sy0).toFixed(1); }
    p.setAttribute('d', d);
    p.setAttribute('stroke', k % 5 == 2 ? `rgba(${ACC},.6)` : `rgba(245,232,222,${k % 4 == 0 ? .42 : .17 + (k % 3) * .07})`);
    p.setAttribute('stroke-width', k % 4 == 0 ? 1.9 : 1.4); });

  // ---- нити к карточкам: каждая дотягивается до карточки на её слове ----
  const ret = EIO(P(t, G0, G0 + .5));
  mT.forEach((p, i) => p.setAttribute('stroke-dashoffset', 1 - E(P(t, CT[i] - .6, CT[i])) * (1 - ret)));
  ND.forEach((n, i) => { const a = EX(P(t, CT[i] - .04, CT[i] + .55)), g = EIO(P(t, G0, G0 + .6));
    n.style.opacity = (t >= CT[i] - .04 ? 1 : 0) * (1 - g);
    const bx = n.querySelector('.bx');
    bx.style.opacity = a; bx.style.filter = `blur(${(1 - a) * 10 + g * 10}px)`;
    n.style.transform = `translate(${(540 - DP[i][0] - 300) * g}px,${(1000 - DP[i][1]) * g}px) scale(${L(1, .55, g)})`;
    bx.style.transform = `translateX(${(1 - a) * -26}px)`;
    n.querySelector('.dot').style.transform = `scale(${L(2.6, 1, a)})`; });
  EQS.forEach(({ t: t0, bars }) => bars.forEach((b, j) => { const a = E(P(t, t0 + .1 + j * .03, t0 + .45 + j * .03));
    const v = .5 + .5 * Math.sin(t * (7 + j % 5 * 1.7) + j * 1.9) * Math.sin(t * 3.1 + j);
    b.style.height = (6 + a * (10 + 30 * Math.abs(v))) + 'px'; b.style.opacity = a; }));
  CHIPS.forEach(({ el, t: w }) => { const a = E(P(t, w - .05, w + .35)); el.style.opacity = a;
    el.style.transform = `scale(${L(.6, 1, EX(P(t, w - .05, w + .45)))})`; el.style.filter = `blur(${(1 - a) * 8}px)`; });

  // ---- звёздочка Claude: вспышка, уходит влево к нитям, в конце обегает рамку плашки ----
  let sx = 540, sy = 1010, ss = L(0, 2.4, EX(P(t, .05, .7)));
  const mv = EIO(P(t, C.vn - .25, C.vn + .45));
  sx = L(540, A0[0], mv); ss = L(ss, 1.15, mv);
  ss *= 1 + .25 * Math.exp(-Math.pow((t - C.sys - .1) / .12, 2));
  const rim = $('rim'), tr = P(t, G0 + .3, G0 + .95);
  if (t > G0 + .05) { const m = EIO(P(t, G0 + .05, G0 + .3)), pt = RIMP[Math.round(E(tr) * 400)];
    sx = L(A0[0], pt[0], m); sy = L(A0[1], pt[1], m); ss = L(1.15, 1, m); }
  const sp = $('sp'); sp.style.left = sx + 'px'; sp.style.top = sy + 'px';
  sp.style.opacity = (t < .05 ? 0 : 1) * (1 - P(t, G0 + .9, G0 + 1.15)); sp.style.transform = `scale(${ss})`;
  sp.style.setProperty('--rot', (t * 40) + 'deg');
  rim.setAttribute('stroke-dashoffset', 1 - E(tr)); rim.style.opacity = 1 - P(t, G0 + .85, G0 + 1.1);

  // ---- плашка → передняя карточка карусели (без карусели — растворяется в клетках) ----
  const pl = $('pl'), a5 = EIO(P(t, M, M + .6)), gone = NCAR ? 0 : E(P(t, C.shrink - .1, C.shrink + .5));
  Object.assign(pl.style, { left: L(180, 415, a5) + 'px', top: L(PT, 808, a5) + 'px', width: L(720, 250, a5) + 'px', height: L(PH, 444, a5) + 'px',
    borderRadius: L(40, 36, a5) + 'px', opacity: E(P(t, G0 + .6, G0 + .9)) * (t < HO ? 1 : 0) * (1 - gone),
    filter: gone > 0 ? `blur(${gone * 14}px)` : 'none', transform: `scale(${L(1, .9, gone)})` });
  $('cont').style.opacity = E(P(t, G0 + .6, G0 + .9)) * (1 - P(t, M, M + .18));
  pl.querySelectorAll('li').forEach((li, i) => { const a = E(P(t, G0 + .62 + i * .06, G0 + .95 + i * .06)); li.style.opacity = a; li.style.transform = `translateX(${(1 - a) * -20}px)`; });
  $('mini').style.opacity = E(P(t, M + .22, M + .55));

  // ---- карусель: поворот на каждое название, дальние в размытии ----
  if (NCAR) {
    const k = EIO(P(t, HO, HO + .9)), out = EIO(P(t, C.full, C.full + .5));
    let th = 0; NM.forEach(n => th -= STEP * EIO(P(t, n - .45, n + .05)));
    $('ring').style.transform = `translateZ(${-R}px) rotateX(${L(0, -5, k)}deg) rotateY(${th}deg)`;
    $('wrap').style.transform = `rotateZ(${L(0, -5, k)}deg) scale(${L(1, .85, out)})`;
    const stg = $('stage'); stg.style.opacity = (t < HO ? 0 : 1) * (1 - out); stg.style.filter = out > 0 ? `blur(${out * 14}px)` : 'none';
    const pick = E(P(t, C.pick - .1, C.pick + .3));
    C3.forEach((c, i) => { const ang = i * STEP + th, aa = ((ang + 180) % 360 + 360) % 360 - 180, ab = Math.abs(aa);
      c.style.transform = `rotateY(${ang}deg) translateZ(${R}px)`;
      const show = i == 0 ? 1 : k, fa = 1 - P(ab, 80, 108);
      const hid = i >= 1 && i <= NCAR && t >= NM[i - 1] - .05 && (i == NCAR || t < NM[i] - .2);
      c.style.opacity = show * fa * (hid ? 0 : 1); c.style.visibility = ab > 112 ? 'hidden' : 'visible';
      const f = `blur(${Math.min(8, Math.max(0, (ab - 26) / 40 * 6))}px) brightness(${L(1, .62, Math.min(1, ab / 110)) * L(.3, 1, show) * L(1, .6, pick)})`;
      c.querySelectorAll('.fc,.sd').forEach(e => e.style.filter = f); });

    // ---- ролик выезжает вперёд на своё название; последний раскрывается на весь экран и уходит в клетку ----
    let lab = -1, labA = 0;
    HERO.forEach((h, i) => { const n = NM[i], o = EX(P(t, n - .05, n + .45)), bk = i < LASTH ? EIO(P(t, NM[i + 1] - .5, NM[i + 1] - .2)) : 0;
      const vis = t >= n - .05 && (i == LASTH || t < NM[i + 1] - .2);
      const q = o * (1 - bk), s = 1 + .55 * q;
      let w = 250 * s, hh = 444 * s, cx = 540, cy = 1030 - 40 * q, rot = -5 * (1 - q), rad = 36 * s;
      if (i == LASTH) { const fu = EIO(P(t, C.full, C.full + .75)), sh = LAND ? EIO(P(t, C.shrink, C.shrink + .7)) : 0;
        w = L(w, 1080, fu); hh = L(hh, 1920, fu); cy = L(cy, 960, fu); rad = L(rad, 0, fu); rot = L(rot, 0, fu);
        if (sh > 0) { const [lx, ly] = cellXY(LAND, t); w = L(1080, CW, sh); hh = L(1920, CH, sh); cx = L(540, lx + CW / 2, sh); cy = L(960, ly + CH / 2, sh); rad = L(0, 26, sh); }
        const gl = pick * (1 - P(t, C.full + .3, C.full + .7));
        h.style.boxShadow = `0 0 0 ${5 * gl}px rgba(${ACC},${gl}),0 0 ${90 * gl}px rgba(${ACC},${.55 * gl}),0 60px 120px rgba(0,0,0,.7)`;
        h.style.zIndex = 5; }
      Object.assign(h.style, { width: w + 'px', height: hh + 'px', borderRadius: rad + 'px', opacity: vis && (!LAND || t < C.shrink + .7) ? 1 : 0,
        transform: `translate(-50%,-50%) rotate(${rot}deg)`, left: cx + 'px', top: cy + 'px' });
      if (vis && q > 0) { lab = i; labA = q; } });
    const lb = $('lab');
    if (lab >= 0) { $('labn').textContent = pad(lab + 1) + '/' + pad(NCAR); $('labt').textContent = CFG.car[lab][0]; }
    const la = lab >= 0 ? labA * (1 - P(t, C.full - .1, C.full + .2)) : 0;
    lb.style.opacity = la; lb.style.transform = `translateY(${(1 - la) * 30}px)`;
    beamAll($('lab').firstElementChild, t, [NM[0] + .2, NM[LASTH] + .2]);
  }

  // ---- лучи по стеклу на важных словах ----
  beamAll($('pl'), t, [C.beam - .1]);
  beamAll($('pill'), t, [C.pill + .45, C.send - .1]);

  // ---- финал: таблетка и окно комментария ----
  const pa = E(P(t, C.pill - .05, C.pill + .45)), pill = $('pill');
  pill.style.opacity = pa; pill.style.transform = `scale(${L(.88, 1, pa)})`; pill.style.filter = `blur(${(1 - pa) * 12}px)`;
  $('pst').style.setProperty('--rot', (t * 40) + 'deg');
  const cta = $('cta');
  if (cta) {
    beamAll(cta, t, [C.type + .05 + cta.querySelectorAll('.in span').length * .075]);
    const ca = E(P(t, C.cta - .05, C.cta + .45));
    cta.style.opacity = ca; cta.style.transform = `translateY(${(1 - ca) * 50}px)`;
    let typed = 0;
    cta.querySelectorAll('.in span').forEach((s, j) => { const on = t >= C.type + .05 + j * .075; s.style.opacity = on ? 1 : 0; s.style.display = on ? 'inline' : 'none'; typed += on; });
    $('ph').style.opacity = typed ? 0 : 1; $('ph').style.left = '0px';
    $('caret').style.opacity = typed && Math.floor(t * 2.2) % 2 == 0 ? 1 : 0;
    const sent = E(P(t, C.send, C.send + .3)), go = $('go');
    go.style.background = `rgba(${sent > 0 ? ACC : '255,255,255'},${sent > 0 ? L(.3, 1, sent) : .12})`;
    go.style.transform = `scale(${1 + .25 * Math.sin(Math.PI * sent)})`;
    go.style.boxShadow = `0 0 ${50 * sent}px rgba(${ACC},${.6 * sent})`;
  }

  // ---- подпись: слово из размытия, сказанное притухает, под ним нить; ключевое — уголёк ----
  HL.forEach((G, i) => { const nxt = HL[i + 1] ? HL[i + 1].a : END + 1, ex = P(t, nxt - .28, nxt);
    const on = t >= G.a && t < nxt; G.g.style.opacity = on ? 1 - ex : 0;
    if (!on) return;
    G.g.style.transform = `translateY(${-34 * EIO(ex)}px)`; G.g.style.filter = ex > 0 ? `blur(${12 * ex}px)` : 'none';
    G.ws.forEach(({ w, t: wt, e, k, u }) => { const a = EX(P(t, wt - .06, wt + .39));
      w.style.opacity = a * (k ? 1 : L(1, .5, P(t, wt + .7, wt + 1.2)));
      w.style.transform = `translateY(${16 * (1 - a)}px)`; w.style.filter = a < 1 ? `blur(${10 * (1 - a)}px)` : 'none';
      if (k) emberKey(k, t, wt);
      threadLine(u, t, wt, e); }); });
}

const tl = gsap.timeline({ paused: true });
const proxy = { t: 0 };
tl.fromTo(proxy, { t: 0 }, { t: END, duration: END, ease: 'none', immediateRender: false, onUpdate: () => render(proxy.t) }, 0);
render(0);
window.__timelines = window.__timelines || {}; window.__timelines['main'] = tl;
</script></body></html>
