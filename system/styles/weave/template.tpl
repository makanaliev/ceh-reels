<!doctype html>
<html lang="ru"><head><meta charset="utf-8"><title>__TITLE__</title>
<script src="assets/gsap.min.js"></script>
<script src="assets/system/moves.js"></script>
<link rel="stylesheet" href="assets/system/tokens.css">
<link rel="stylesheet" href="assets/system/components.css">
<style>
@font-face{font-family:'Onest';src:url('assets/fonts/Onest.ttf') format('truetype');font-weight:100 900}
@font-face{font-family:'JBMono';src:url('assets/fonts/JetBrainsMono.ttf') format('truetype');font-weight:100 800}
/* ===== стиль Weave: тёмный холст чуть светлее чёрного, тонкие белые нити, синий огонёк ===== */
#main{position:relative;width:1080px;height:1920px;overflow:hidden;background:#040507;font-family:var(--font);
  --nk:#2F6BFF; --capc:#F4F5F7; --caps:rgba(0,0,0,.7)}
.sc{position:absolute;inset:0;overflow:hidden}
.full{position:absolute;inset:0;width:1080px;height:1920px}
.vw{position:absolute;inset:0;overflow:hidden}
.vw video{width:1080px;height:1920px;object-fit:cover;display:block}
.dk{background:radial-gradient(ellipse 85% 60% at 50% 46%,#1C2029 0%,#10131A 55%,#0A0C10 100%)}
.topsh{position:absolute;left:0;right:0;top:0;height:640px;background:linear-gradient(180deg,rgba(0,0,0,.5),rgba(0,0,0,0))}
/* подпись сверху: слово выходит из размытия, сказанное притухает, ключевое — в синей рамке с точками */
#cap{position:absolute;inset:0;pointer-events:none}
#cap .hl{position:absolute;top:236px;left:80px;right:80px;text-align:center;font:600 50px/1.26 var(--font);letter-spacing:-1.1px;opacity:0;
  color:var(--capc);text-shadow:0 2px 22px var(--caps),0 1px 4px var(--caps)}
#cap .hl .w{display:inline-block;opacity:0;position:relative;color:var(--capc)}
#cap .hl .w.k{font-weight:800;padding:0 .1em;opacity:1}
#cap .hl .w.k i{position:absolute;inset:-.02em -.04em 0;border:3px solid var(--nk);border-radius:6px;background:rgba(47,107,255,.26);transform-origin:0 50%;transform:scaleX(0)}
#cap .hl .w.k i::before,#cap .hl .w.k i::after{content:"";position:absolute;width:11px;height:11px;border-radius:50%;background:var(--nk);box-shadow:0 0 0 3px #fff}
#cap .hl .w.k i::before{left:-8px;top:-8px}
#cap .hl .w.k i::after{right:-8px;bottom:-8px}
/* нити и огонёк */
svg.th{position:absolute;left:0;top:0;width:1080px;height:1920px;overflow:visible}
svg.th path{fill:none;stroke:#fff;stroke-width:1.6;stroke-linecap:round;opacity:.85}
.bgw path{stroke-width:1.7}
.spark{position:absolute;width:16px;height:16px;margin:-8px 0 0 -8px;border-radius:50%;background:#7FA8FF;
  box-shadow:0 0 0 3px rgba(47,107,255,.55),0 0 26px 10px rgba(47,107,255,.75),0 0 80px 30px rgba(47,107,255,.35)}
/* блок 1 · ПУЧОК: карточки-иконки на нитях */
.nd{position:absolute;opacity:0}
.nd .dot{position:absolute;left:-6px;top:-6px;width:12px;height:12px;border-radius:50%;background:#fff;box-shadow:0 0 12px rgba(255,255,255,.8)}
.nd .bx{position:absolute;left:18px;top:-86px;display:flex;align-items:center;gap:18px;white-space:nowrap}
.nd .ic{width:70px;height:70px;border:1.5px solid rgba(255,255,255,.55);border-radius:16px;display:grid;place-items:center;background:rgba(255,255,255,.04)}
.nd .ic img{width:40px;height:40px}
.nd b{display:block;font:600 44px/1 var(--font);color:#fff;letter-spacing:-1px}
.nd small{display:block;margin-top:8px;font:400 22px/1 var(--mono);color:#7d8391}
/* кольцо → белый мир → название с направляющими */
#ring{position:absolute;left:250px;top:720px;width:580px;height:580px;border-radius:50%;opacity:0;
  background:conic-gradient(from 200deg,#0b35ff,#3fb5ff,#1846ff,#86d6ff,#0b35ff);
  -webkit-mask:radial-gradient(closest-side,transparent 84%,#000 85.5%,#000 99%,transparent 100%);
  mask:radial-gradient(closest-side,transparent 84%,#000 85.5%,#000 99%,transparent 100%)}
#ringGlow{position:absolute;left:250px;top:720px;width:580px;height:580px;border-radius:50%;opacity:0;box-shadow:0 0 90px 10px rgba(40,110,255,.55),inset 0 0 60px rgba(40,110,255,.45)}
#ringTx{position:absolute;left:0;right:0;top:985px;text-align:center;font:500 36px/1 var(--font);color:#fff;opacity:0}
#white{background:radial-gradient(ellipse 90% 60% at 50% 45%,#fff 0%,#EEF3FB 100%);opacity:0}
.gl{position:absolute;background:#CBD3E1}
#mark{position:absolute;left:0;right:0;top:845px;text-align:center;font:700 124px/1 var(--font);letter-spacing:-5px;color:#0D0F14}
#mark span{display:inline-block;opacity:0}
#forCC{position:absolute;left:0;right:0;top:1030px;display:flex;justify-content:center;align-items:center;gap:20px;font:500 46px/1 var(--font);color:#3A3F4B;opacity:0}
.cl{width:70px;height:70px;border-radius:18px;background:#D97757;display:grid;place-items:center}
.cl img{width:46px;height:46px}
/* блок 2 · ВЫБОР: строка ввода, веер карточек */
.q{position:absolute;left:0;right:0;text-align:center;font:600 70px/1 var(--font);letter-spacing:-2px;color:#fff;text-shadow:0 4px 30px rgba(0,30,70,.35)}
.bar{position:absolute;left:70px;width:940px;height:128px;border-radius:64px;background:rgba(255,255,255,.9);
  box-shadow:0 30px 70px rgba(0,40,90,.28),inset 0 1px 0 #fff}
.bar .pl{position:absolute;left:38px;top:42px;width:44px;height:44px}
.bar .tx{position:absolute;left:104px;top:43px;width:640px;font:500 38px/1.1 var(--font);color:#1A1D24;white-space:nowrap;overflow:hidden}
.bar .go{position:absolute;right:20px;top:20px;width:88px;height:88px;border-radius:50%;background:#1F5BFF;display:grid;place-items:center;box-shadow:0 10px 26px rgba(31,91,255,.45)}
.bar .go img{width:46px;height:46px}
.stc{position:absolute;width:280px;height:498px;margin:-249px 0 0 -140px;border-radius:30px;overflow:hidden;opacity:0;
  box-shadow:0 30px 60px rgba(0,20,50,.45);border:2px solid rgba(255,255,255,.65)}
.stc .face{position:absolute;inset:0;display:grid;place-items:center}
.stc .face img{width:120px;height:120px;opacity:.9}
.stc em{position:absolute;left:50%;bottom:22px;transform:translateX(-50%);font:600 28px/1 var(--font);font-style:normal;color:#fff;
  background:rgba(10,12,16,.72);padding:13px 22px;border-radius:30px;white-space:nowrap}
.stc .sel{position:absolute;inset:0;border:6px solid var(--nk);border-radius:28px;opacity:0;box-shadow:inset 0 0 40px rgba(47,107,255,.5)}
/* блок 3 · КОД: окно над фоном, строки зеленеют по словам */
#win{position:absolute;left:60px;right:60px;top:560px;height:860px;border-radius:30px;overflow:hidden;
  background:rgba(10,13,18,.78);backdrop-filter:blur(18px);border:1px solid rgba(255,255,255,.16);box-shadow:0 50px 100px rgba(0,0,0,.5)}
#win .tb{height:76px;border-bottom:1px solid rgba(255,255,255,.1);display:flex;align-items:center;padding:0 28px;gap:12px}
#win .tb i{width:18px;height:18px;border-radius:50%;display:block}
#win .tb .nm{margin-left:auto;margin-right:auto;display:flex;align-items:center;gap:14px;font:500 28px/1 var(--font);color:#C9CED8;transform:translateX(-30px)}
#win .tb .cl{width:42px;height:42px;border-radius:11px}
#win .tb .cl img{width:28px;height:28px}
.ln{position:relative;height:72px;display:flex;align-items:center;font:500 29px/1 var(--mono);color:#D7DCE6;white-space:pre}
.ln .n{width:78px;text-align:right;padding-right:26px;color:#525866}
.ln .hg,.ln .hr{position:absolute;left:78px;top:8px;bottom:8px;right:120px;transform-origin:0 50%;border-radius:6px}
.ln .hg{background:linear-gradient(90deg,rgba(38,200,105,.62),rgba(38,200,105,.10))}
.ln .hr{background:linear-gradient(90deg,rgba(235,60,70,.70),rgba(235,60,70,.12))}
.ln .c{position:relative}
.ln img{position:absolute;right:66px;width:40px;height:40px;opacity:0}
.ln .fx{position:absolute;right:120px;font:400 22px/1 var(--mono);color:#FF9A9E;opacity:0}
.kw{color:#C792EA}.fn{color:#82AAFF}.st{color:#ECC48D}.nb{color:#F78C6C}
#wave{position:absolute;left:40px;right:40px;bottom:34px;height:84px;display:flex;align-items:center;gap:7px;border-top:1px solid rgba(255,255,255,.08);padding-top:22px}
#wave .wl{font:400 22px/1 var(--mono);color:#7D8391;margin-right:14px}
#wave b{display:block;width:9px;border-radius:5px;background:#3B404B}
/* блок 4 · ПРАВКИ: бумага, ролик-карточка обновляется v1 → v4 */
#paper{background:radial-gradient(ellipse 80% 55% at 50% 45%,#FBF7EF 0%,#F1EADC 70%,#E9E0CE 100%)}
.ed{position:absolute;display:flex;align-items:center;gap:14px;padding:14px 30px 14px 18px;border-radius:44px;background:#fff;
  box-shadow:0 18px 40px rgba(80,60,30,.18);font:600 40px/1 var(--font);color:#1D1F24;opacity:0;white-space:nowrap}
.ed img{width:54px;height:54px}
#th4 path{stroke:#4A3628;stroke-width:2}
#vc{position:absolute;left:350px;top:725px;width:380px;height:676px;border-radius:36px;overflow:hidden;background:#111;box-shadow:0 40px 80px rgba(70,50,20,.28),0 0 0 2px rgba(255,255,255,.9)}
.vf{position:absolute;inset:0;background:radial-gradient(ellipse 90% 60% at 50% 46%,#1C2029,#0A0C10)}
.vf .t{position:absolute;left:0;right:0;top:250px;text-align:center;font:700 52px/1 var(--font);letter-spacing:-1.5px;color:#fff}
.vf .s{position:absolute;left:70px;right:70px;height:14px;border-radius:7px;background:rgba(255,255,255,.16)}
.vf .r{position:absolute;left:90px;top:150px;width:200px;height:200px;border-radius:50%;border:6px solid #2F6BFF;box-shadow:0 0 40px rgba(47,107,255,.6)}
.vf .k{position:absolute;left:50%;bottom:70px;transform:translateX(-50%);width:64px;height:64px}
#vf1{background:#2A2D35}#vf1 .t{color:#8A909C}
#vok{position:absolute;inset:0;border-radius:36px;box-shadow:inset 0 0 0 6px #1FA463;opacity:0}
.vb{position:absolute;left:540px;top:640px;transform:translateX(-50%);padding:12px 26px;border-radius:30px;background:#1D1F24;color:#fff;font:600 34px/1 var(--mono);opacity:0;white-space:nowrap;display:flex;align-items:center;gap:10px}
.vb img{width:34px;height:34px}
.vg{background:#fff;color:#14161C;box-shadow:0 14px 30px rgba(80,60,30,.2)}
/* блок 5 · ФИНАЛ: размытая стена в лёгком 3D, курсор-линза снимает размытие, стеклянная таблетка */
#v5{background:#0B0D12}
#wl3d{perspective:1800px}
#wl{position:absolute;left:-185px;top:24px;width:1450px;height:1872px}
#wl video{position:absolute;left:0;top:0;width:1450px;height:1872px;display:block}
.wg{position:absolute;inset:0;display:flex;gap:20px}
.wg.bl{filter:blur(16px) brightness(.8)}
.wg .col{display:flex;flex-direction:column;gap:20px;width:274px}
.wt{position:relative;height:452px;border-radius:26px;overflow:hidden;flex:none}
.wt i{position:absolute;left:24px;right:24px;height:16px;border-radius:8px;background:rgba(255,255,255,.85)}
.wt img{position:absolute;left:50%;top:50%;width:110px;height:110px;margin:-55px 0 0 -55px;opacity:.85}
#wls{position:absolute;inset:0;--mx:725px;--my:936px;--mr:0px;
  -webkit-mask-image:radial-gradient(circle var(--mr) at var(--mx) var(--my),#000 72%,transparent 100%);
  mask-image:radial-gradient(circle var(--mr) at var(--mx) var(--my),#000 72%,transparent 100%)}
#cur{position:absolute;left:0;top:0;width:64px;height:64px;filter:drop-shadow(0 6px 14px rgba(0,0,0,.5));opacity:0}
#dim5{background:radial-gradient(ellipse 80% 28% at 50% 52%,rgba(5,6,10,.68) 0%,rgba(5,6,10,0) 100%)}
#ms{position:absolute;left:0;right:0;top:830px;display:flex;justify-content:center}
#ms span{padding:26px 58px 32px;border-radius:70px;font:700 92px/1 var(--font);letter-spacing:-3px;color:#fff;
  background:rgba(255,255,255,.12);border:1.5px solid rgba(255,255,255,.38);backdrop-filter:blur(22px) saturate(1.2);
  box-shadow:inset 0 1px 0 rgba(255,255,255,.45),0 30px 70px rgba(0,0,0,.35);opacity:0}
/* шов: пучок вертикальных нитей проходит справа налево */
#wbw{position:absolute;left:-110px;top:0;width:220px;height:1920px}
#wbw svg path{fill:none;stroke:#fff;stroke-width:1.6;opacity:.9}
#wbw .spark{left:110px;top:960px}
</style></head><body>
<div id="main" data-composition-id="main" data-start="0" data-duration="__END__" data-width="1080" data-height="1920">

<!-- ===== БЛОК 1 · ПУЧОК → КОЛЬЦО → БЕЛОЕ (нить с огоньком, карточки на словах, стяжка в точку, вспышка, название) ===== -->
<div id="sc1" class="clip sc" data-start="0" data-duration="__T_D1__" data-track-index="1">
  <div class="dk full" style="opacity:.75"></div>
  <div id="w1" class="full">
    <svg class="th" id="th1" viewBox="0 0 1080 1920"></svg>
    __CARDS__
    <div class="spark" id="sp1" style="left:130px;top:1010px;opacity:0"></div>
  </div>
  <div id="ringGlow"></div><div id="ring"></div>
  <div id="ringTx">всё в одном.</div>
  <div id="white" class="full">
    <div class="gl" id="gl1" style="left:0;right:0;top:835px;height:1.5px"></div>
    <div class="gl" id="gl2" style="left:0;right:0;top:982px;height:1.5px"></div>
    <div class="gl" id="gl3" style="left:150px;top:0;bottom:0;width:1.5px"></div>
    <div class="gl" id="gl4" style="left:930px;top:0;bottom:0;width:1.5px"></div>
    <div id="mark">Motion Styles</div>
    <div id="forCC"><span>для</span><div class="cl"><img src="assets/logos/claude-w.svg"></div><span style="color:#0D0F14;font-weight:600">Claude Code</span></div>
  </div>
</div>

<!-- ===== БЛОК 2 · ВЫБОР (тёмный холст, нити переплетаются фоном, строка ввода, веер из трёх карточек) ===== -->
<div id="sc2" class="clip sc" data-start="__T_W1__" data-duration="__T_D2__" data-track-index="2">
  <div class="dk full"></div>
  <svg class="th bgw" id="bg2" viewBox="0 0 1080 1920"></svg>
  <div id="w2" class="full">
    <div id="fb2" class="full">
      <div class="q" id="q2" style="top:680px">О чём ролик?</div>
      <div class="bar" id="bar2" style="top:790px"><img class="pl" src="assets/icons/plus-d.svg"><div class="tx"><span id="qt"></span></div>
        <div class="go" id="go2"><img src="assets/icons/arrow-up-b.svg"></div></div>
    </div>
    <svg class="th" id="th2" viewBox="0 0 1080 1920"></svg>
    <!-- карточки веера: фон и иконка свои; можно вставить <img> с обложкой вместо .face -->
    <div class="stc" id="st0" style="left:240px;top:1290px"><div class="face" style="background:radial-gradient(circle at 50% 40%,#2A3550,#0D1018)"><img src="assets/icons/sparkles.svg"></div><em>Dark Glass</em><i class="sel"></i></div>
    <div class="stc" id="st1" style="left:540px;top:1325px"><div class="face" style="background:radial-gradient(circle at 50% 40%,#5A4E3A,#2A241A)"><img src="assets/icons/file-text.svg"></div><em>Soft Paper</em><i class="sel"></i></div>
    <div class="stc" id="st2" style="left:840px;top:1290px"><div class="face" style="background:radial-gradient(circle at 50% 40%,#B3141E,#4A0207)"><img src="assets/icons/layers.svg"></div><em>Red Grid</em><i class="sel"></i></div>
  </div>
</div>

<!-- ===== БЛОК 3 · КОД (окно Claude Code над фоном; своё видео-фон задаётся в build.py: BG3) ===== -->
<div id="v3" class="vw">__BG3__</div>
<div id="sc3" class="clip sc" data-start="__T_W2__" data-duration="__T_D3__" data-track-index="1">
  <div id="dk3" class="full"><div class="dk full"></div><svg class="th bgw" id="bg3" viewBox="0 0 1080 1920"></svg></div>
  <div class="topsh"></div>
  <div id="win">
    <div class="tb"><i style="background:#FF5F57"></i><i style="background:#FEBC2E"></i><i style="background:#28C840"></i>
      <div class="nm"><div class="cl"><img src="assets/logos/claude-w.svg"></div>Claude Code · ролик</div></div>
    <div style="height:22px"></div>
    <div class="ln" id="L0"><i class="hg"></i><i class="hr"></i><span class="n">1</span><span class="c">text  = <span class="fn">read</span>(<span class="st">"ТЕКСТ.txt"</span>)</span><img class="ok" src="assets/icons/check-g.svg"></div>
    <div class="ln" id="L1"><i class="hg"></i><i class="hr"></i><span class="n">2</span><span class="c">voice = <span class="fn">words</span>(<span class="st">"voice.wav"</span>)</span><img class="ok" src="assets/icons/check-g.svg"></div>
    <div class="ln" id="L2"><i class="hg"></i><i class="hr"></i><span class="n">3</span><span class="c">style = <span class="st">"Weave"</span></span><img class="ok" src="assets/icons/check-g.svg"></div>
    <div class="ln" id="L3"><i class="hg"></i><i class="hr"></i><span class="n">4</span><span class="c"><span class="kw">for</span> scene <span class="kw">in</span> text.scenes:</span><img class="ok" src="assets/icons/check-g.svg"></div>
    <div class="ln" id="L4"><i class="hg"></i><i class="hr"></i><span class="n">5</span><span class="c">    <span class="fn">animate</span>(scene, style)</span><img class="ok" src="assets/icons/check-g.svg"><img class="no" src="assets/icons/x-r.svg"><span class="fx">исправляю…</span></div>
    <div class="ln" id="L5"><i class="hg"></i><i class="hr"></i><span class="n">6</span><span class="c">    <span class="fn">sync</span>(scene, voice)</span><img class="ok" src="assets/icons/check-g.svg"></div>
    <div class="ln" id="L6"><i class="hg"></i><i class="hr"></i><span class="n">7</span><span class="c"><span class="fn">render</span>(fps=<span class="nb">60</span>)</span><img class="ok" src="assets/icons/check-g.svg"></div>
    <div id="wave"><span class="wl">voice.wav</span></div>
  </div>
</div>

<!-- ===== БЛОК 4 · ПРАВКИ (бумага; каждая правка по нити влетает в ролик, он обновляется v1 → v4, «готово ✓») ===== -->
<div id="sc4" class="clip sc" data-start="__T_W3__" data-duration="__T_D4__" data-track-index="2">
  <div id="paper" class="full"></div>
  <div id="w4" class="full">
    <svg class="th" id="th4" viewBox="0 0 1080 1920"></svg>
    <!-- кадры версий: можно заменить на <img class="vf" src="..."> со своими кадрами -->
    <div id="vc">
      <div class="vf" id="vf1"><div class="t">черновик</div><i class="s" style="top:360px"></i><i class="s" style="top:400px;right:140px"></i></div>
      <div class="vf" id="vf2"><div class="t">Weave</div><i class="s" style="top:360px"></i><i class="s" style="top:400px;right:140px"></i></div>
      <div class="vf" id="vf3"><i class="r"></i><div class="t">Weave</div><i class="s" style="top:420px"></i></div>
      <div class="vf" id="vf4"><i class="r"></i><div class="t">Weave</div><img class="k" src="assets/icons/sparkles.svg"></div>
      <i id="vok"></i></div>
    <div class="vb" id="vb1">v1</div><div class="vb" id="vb2">v2</div><div class="vb" id="vb3">v3</div><div class="vb" id="vb4">v4</div><div class="vb vg" id="vb5">готово <img src="assets/icons/check-g.svg"></div>
    <div class="ed" id="e0" style="left:30px;top:800px"><img src="assets/emoji/pencil.png">правка 1</div>
    <div class="ed" id="e1" style="left:770px;top:960px"><img src="assets/emoji/pencil.png">правка 2</div>
    <div class="ed" id="e2" style="left:30px;top:1120px"><img src="assets/emoji/pencil.png">правка 3</div>
  </div>
</div>

<!-- ===== БЛОК 5 · ФИНАЛ (стена в лёгком 3D, курсор кругом снимает размытие, стеклянная таблетка, подпись под ней) ===== -->
<div id="v5" class="vw">
  <div id="wl3d" class="full"><div id="wl">
    __WALL__
    <img id="cur" src="assets/icons/cursor.svg">
  </div></div>
</div>
<div id="sc5" class="clip sc" data-start="__T_W4__" data-duration="__T_D5__" data-track-index="1">
  <div id="dim5" class="full"></div>
  <div id="ms"><span>Motion Styles</span></div>
</div>

<!-- подпись и шов поверх всех сцен -->
<div id="cap" class="clip" data-start="0" data-duration="__END__" data-track-index="3">
__HL__
</div>
<div id="wipe" class="clip" data-start="0" data-duration="__END__" data-track-index="4" style="position:absolute;inset:0;pointer-events:none">
  <div id="wbw"><svg id="wbs" width="220" height="1920" viewBox="0 0 220 1920"></svg><div class="spark"></div></div>
</div>

<audio id="vo" class="clip" src="assets/voice.wav" data-start="0" data-duration="__VDUR__" data-track-index="5" data-volume="1"></audio>
__AUDIO__
</div>
<script>
const C = __CUES__, END = C.END, BG3ON = __BG3ON__;
const tl = gsap.timeline({ paused: true });
const M = cehMoves(tl, END);
const IR = { immediateRender: false };
const NS = 'http://www.w3.org/2000/svg';
const $ = s => document.querySelector(s);
const $$ = s => [...document.querySelectorAll(s)];
// детерминированный генератор (одинаковый при каждом рендере)
let seed = 19; const rnd = () => (seed = (seed * 16807) % 2147483647) / 2147483647;
// нить: путь, который «рисуется» от начала к концу
const mk = (svg, w = 1.6, op = .85) => { const p = document.createElementNS(NS, 'path'); p.setAttribute('pathLength', '1');
  p.style.strokeWidth = w; p.style.opacity = op; p.style.strokeDasharray = '1 1'; p.style.strokeDashoffset = '1'; svg.appendChild(p); return p; };
const cub = (a, b, c, d) => `M${a[0].toFixed(1)},${a[1].toFixed(1)} C${b[0].toFixed(1)},${b[1].toFixed(1)} ${c[0].toFixed(1)},${c[1].toFixed(1)} ${d[0].toFixed(1)},${d[1].toFixed(1)}`;
const draw = (p, t, d, ease = 'power2.out') => tl.fromTo(p, { strokeDashoffset: 1 }, { strokeDashoffset: 0, duration: d, ease, ...IR }, t);

/* ---------- ПРИЁМЫ СТИЛЯ ---------- */
// фон «переплетение»: 14 нитей строятся один раз, весь слой медленно плывёт одним движением через сцену
function weaveBg(sel, t, d) { const svg = $(sel);
  for (let k = 0; k < 14; k++) { const p = document.createElementNS(NS, 'path'); p.style.opacity = (k % 4 === 0 ? .42 : .16 + (k % 3) * .07);
    if (k % 5 === 2) p.style.stroke = '#6E97FF';
    const up = k % 2 ? 1 : -1, base = 260 + k * 118, A = 70 + (k % 4) * 30, Lk = 150 + (k % 5) * 40;
    let d2 = ''; for (let x = -260; x <= 1340; x += 20) { const y = base + up * (x - 540) * .42 + A * Math.sin(x / Lk + k * 1.3);
      d2 += (d2 ? ' L' : 'M') + x + ',' + y.toFixed(1); }
    p.setAttribute('d', d2); svg.appendChild(p); }
  tl.fromTo(sel, { x: 110, y: 30 }, { x: -110, y: -30, duration: d, ease: 'none', ...IR }, t);
}
// лёгкое покачивание плашки: только конечные yoyo-твины (repeat задан числом)
const sway = (sel, t, a = 9, n = 3, d = .85) => tl.fromTo(sel, { y: 0 }, { y: -a, duration: d, yoyo: true, repeat: n, ease: 'sine.inOut', ...IR }, t);
// подпись: тёмная на белом и бумаге, светлая на тёмном
const capDark = t => tl.to('#main', { '--capc': '#14161C', '--caps': 'rgba(255,255,255,0)', duration: .3, ease: 'none' }, t);
const capLight = t => tl.to('#main', { '--capc': '#F4F5F7', '--caps': 'rgba(0,0,0,.7)', duration: .3, ease: 'none' }, t);
// шов: пучок вертикальных нитей справа налево открывает новую сцену.
// Новая сцена до шва спрятана clipPath (иначе её подложка закроет предыдущие сцены).
(() => { const s = $('#wbs');
  for (let j = 0; j < 11; j++) { const x = 110 + (j - 5) * 13, a = 26 + j * 3, p = document.createElementNS(NS, 'path');
    let d = `M${x},-20`; for (let y = 0; y < 1940; y += 240) d += ` Q${x + (y / 240 % 2 ? a : -a)},${y + 120} ${x},${y + 240}`;
    p.setAttribute('d', d); p.style.opacity = .35 + (j % 3) * .25; s.appendChild(p); }
  gsap.set('#wbw', { x: 1250 });
})();
function seam(t, inSel) {
  const D = C.WD;
  gsap.set(inSel, { clipPath: 'inset(0px 0px 0px 1250px)' });
  tl.fromTo('#wbw', { x: 1250 }, { x: -170, duration: D, ease: 'power2.inOut', ...IR }, t);
  tl.fromTo(inSel, { clipPath: 'inset(0px 0px 0px 1250px)' }, { clipPath: 'inset(0px 0px 0px -170px)', duration: D, ease: 'power2.inOut', ...IR }, t);
}

/* ---------- подпись: слово из размытия, сказанное притухает ---------- */
(() => { const gs = $$('#cap .hl');
  gs.forEach((g, i) => { const nxt = gs[i + 1] ? +gs[i + 1].dataset.a : END;
    tl.set(g, { opacity: 1 }, +g.dataset.a);
    g.querySelectorAll(':scope > .w').forEach(w => { const t = +w.dataset.t, k = w.querySelector('.k');
      tl.fromTo(w, { opacity: 0, y: 16, filter: 'blur(10px)' }, { opacity: 1, y: 0, filter: 'blur(0px)', duration: .45, ease: 'expo.out', ...IR }, t - .06);
      if (!k) tl.to(w, { opacity: .5, duration: .5, ease: 'power1.out' }, t + .7);
      else tl.to(k.querySelector('i'), { scaleX: 1, duration: .45, ease: 'expo.out' }, t + .08); });
    if (gs[i + 1]) tl.to(g, { opacity: 0, y: -34, filter: 'blur(12px)', duration: .28, ease: 'power2.in' }, nxt - .28); });
})();

/* ================= БЛОК 1 · ПУЧОК ================= */
const O0 = [130, 1010], CEN = [540, 1010];
const nodes = $$('.nd');
const A = nodes.map(n => [n.offsetLeft, n.offsetTop]);
const WT = C.CARDS;                                  // слово каждой карточки (build.py: CARDS)
const th1 = $('#th1');
const lead = mk(th1, 1.8, .9);                       // нить из-за края к огоньку
const wave = mk(th1, 1.6, .8);                       // волна после огонька
const loose = [0, 1, 2, 3, 4].map(() => mk(th1, 1.2, .45));
const LT = [[1180, 560], [1180, 820], [1180, 1160], [1180, 1420], [980, 1700]];
const thr = A.map(() => mk(th1, 1.5, .8));
const S1 = { ph: 0, amp: 0, conv: 0, ox: O0[0], oy: O0[1] };
function upd1() {          // меняет только атрибуты путей (без gsap.set трансформаций на обёртках)
  const O = [S1.ox, S1.oy], k = S1.conv;
  lead.setAttribute('d', cub([-60, O0[1] + 30], [10, O0[1] + 10], [O[0] - 60, O[1]], O));
  let d = `M${O[0]},${O[1]}`; for (let x = 0; x <= 560; x += 8) d += ` L${O[0] + x},${(O[1] + Math.sin(x / 34 + S1.ph * 2) * S1.amp * Math.sin(Math.PI * x / 560)).toFixed(1)}`;
  wave.setAttribute('d', d);
  thr.forEach((p, i) => { const T = [A[i][0] + (CEN[0] - A[i][0]) * k, A[i][1] + (CEN[1] - A[i][1]) * k];
    const s1 = Math.sin(S1.ph + i * 1.7) * 46 * (1 - k), s2 = Math.cos(S1.ph * 1.2 + i * 2.3) * 52 * (1 - k);
    p.setAttribute('d', cub(O, [O[0] + 240 * (1 - k), O[1] + (T[1] - O[1]) * .1 + s1], [T[0] - 280 * (1 - k), T[1] + s2], T)); });
  loose.forEach((p, i) => { const T = LT[i], s = Math.sin(S1.ph * 1.1 + i * 2.9) * 70;
    p.setAttribute('d', cub(O, [O[0] + 300, O[1] + (T[1] - O[1]) * .2 + s], [T[0] - 420, T[1] - s], T)); });
}
upd1();
// нити всё время плывут (одно медленное движение через сцену, не «дыхание»)
tl.fromTo(S1, { ph: 0 }, { ph: 4.2, duration: C.pull + .6, ease: 'none', onUpdate: upd1, ...IR }, 0);
draw(lead, .05, .7, 'power3.out');
tl.fromTo('#sp1', { opacity: 0, scale: .2 }, { opacity: 1, scale: 1, duration: .45, ease: 'back.out(1.7)', ...IR }, .55);
draw(wave, C.spark - .1, .9, 'power2.out');
tl.fromTo(S1, { amp: 0 }, { amp: 42, duration: 1.1, ease: 'power2.out', onUpdate: upd1, ...IR }, C.spark);
// волна рвётся на пучок нитей
tl.to(wave, { opacity: 0, duration: .45, ease: 'power2.in' }, C.burst + .05);
loose.forEach((p, i) => draw(p, C.burst + i * .07, 1.4, 'power2.out'));
// каждая нить доходит до своей карточки ровно на слове
thr.forEach((p, i) => { const w = WT[i], st = Math.max(C.burst, w - .9); draw(p, st, w - st, 'power2.inOut'); });
nodes.forEach((n, i) => { const w = WT[i];
  tl.fromTo(n, { opacity: 0 }, { opacity: 1, duration: .01, ...IR }, w - .04);
  tl.fromTo(n.querySelector('.bx'), { x: -26, opacity: 0, filter: 'blur(10px)' }, { x: 0, opacity: 1, filter: 'blur(0px)', duration: .55, ease: 'expo.out', ...IR }, w - .04);
  tl.fromTo(n.querySelector('.dot'), { scale: 2.6 }, { scale: 1, duration: .4, ease: 'expo.out', ...IR }, w - .04); });
// камера: медленный проезд вглубь пучка
tl.fromTo('#w1', { scale: 1, transformOrigin: '540px 1010px' }, { scale: 1.07, duration: Math.max(1, WT[WT.length - 1] - 2), ease: 'none', ...IR }, 2);

/* ---------- стяжка: карточки по нитям в точку → синее кольцо → вспышка в белое → название ---------- */
tl.to(S1, { ox: CEN[0], oy: CEN[1], duration: .8, ease: 'power2.inOut', onUpdate: upd1 }, C.gather - .2);
tl.to('#sp1', { x: CEN[0] - O0[0], y: CEN[1] - O0[1], duration: .8, ease: 'power2.inOut' }, C.gather - .2);
tl.to('#w1', { scale: 1, duration: .8, ease: 'power2.inOut' }, C.gather - .2);
tl.to(loose, { opacity: 0, duration: .4, ease: 'power2.in' }, C.gather - .2);
tl.to(lead, { opacity: 0, duration: .4, ease: 'power2.in' }, C.gather);
tl.to(S1, { conv: 1, duration: .62, ease: 'power3.in', onUpdate: upd1 }, C.pull);
nodes.forEach((n, i) => tl.to(n, { x: CEN[0] - A[i][0], y: CEN[1] - A[i][1], scale: .15, opacity: 0, filter: 'blur(8px)', duration: .62, ease: 'power3.in' }, C.pull + i * .015));
tl.to(thr, { opacity: 0, duration: .2 }, C.pull + .6);
tl.to('#sp1', { scale: 2.2, duration: .5, ease: 'expo.out' }, C.pull + .62);
tl.set('#sp1', { opacity: 0 }, C.ring + .05);
tl.fromTo(['#ring', '#ringGlow'], { scale: .04, opacity: 0, rotation: 0 }, { scale: 1, opacity: 1, duration: .3, ease: 'expo.out', ...IR }, C.ring - .12);
tl.to('#ring', { rotation: 70, duration: .5, ease: 'none' }, C.ring);
tl.fromTo('#ringTx', { opacity: 0, filter: 'blur(8px)' }, { opacity: 1, filter: 'blur(0px)', duration: .2, ease: 'power2.out', ...IR }, C.ring + .02);
tl.to(['#ring', '#ringGlow'], { scale: 6, duration: .3, ease: 'power3.in' }, C.flash - .14);
tl.to('#ringTx', { scale: 3, opacity: 0, duration: .26, ease: 'power3.in' }, C.flash - .14);
tl.fromTo('#white', { opacity: 0 }, { opacity: 1, duration: .14, ease: 'power2.in', ...IR }, C.flash + .02);
capDark(C.flash + .02);
['#gl1', '#gl2'].forEach((g, i) => tl.fromTo(g, { scaleX: 0, transformOrigin: i ? '100% 50%' : '0 50%' }, { scaleX: 1, duration: .7, ease: 'expo.out', ...IR }, C.flash + .1));
['#gl3', '#gl4'].forEach((g, i) => tl.fromTo(g, { scaleY: 0, transformOrigin: i ? '50% 100%' : '50% 0' }, { scaleY: 1, duration: .7, ease: 'expo.out', ...IR }, C.flash + .14));
(() => { const m = $('#mark'); m.innerHTML = [...m.textContent].map(ch => `<span>${ch === ' ' ? '&nbsp;' : ch}</span>`).join('');
  tl.fromTo('#mark span', { opacity: 0, y: 30, filter: 'blur(12px)' }, { opacity: 1, y: 0, filter: 'blur(0px)', duration: .5, ease: 'expo.out', stagger: .025, ...IR }, C.flash + .12); })();
tl.fromTo('#forCC', { opacity: 0, y: 40, filter: 'blur(10px)' }, { opacity: 1, y: 0, filter: 'blur(0px)', duration: .6, ease: 'expo.out', ...IR }, C.sub - .08);

/* ================= БЛОК 2 · ВЫБОР ================= */
seam(C.W1, '#sc2');
capLight(C.W1 + .25);
weaveBg('#bg2', C.W1, C.W2 - C.W1 + .75);
tl.fromTo('#q2', { y: 40, filter: 'blur(10px)' }, { y: 0, filter: 'blur(0px)', duration: .8, ease: 'expo.out', ...IR }, C.W1 + .1);
tl.fromTo('#bar2', { y: 60 }, { y: 0, duration: .9, ease: 'expo.out', ...IR }, C.W1 + .15);
M.type('qt', 'ролик про мой плагин', C.type, C.typeEnd + .3 - C.type);
tl.fromTo('#w2', { scale: 1, transformOrigin: '540px 1000px' }, { scale: 1.035, duration: C.W2 - C.W1, ease: 'none', ...IR }, C.W1);
tl.fromTo('#fb2', { y: -5 }, { y: 5, duration: .9, yoyo: true, repeat: 3, ease: 'sine.inOut', ...IR }, C.W1);
// нажатие → веер вылетает из кнопки, за каждой карточкой тянется нить
const GO = [70 + 940 - 20 - 44, 790 + 64];
tl.fromTo('#go2', { scale: 1 }, { scale: .84, duration: .1, yoyo: true, repeat: 1, ease: 'power2.out', ...IR }, C.fan);
const th2 = $('#th2'), stc = $$('.stc'), ROT = [-10, 0, 10];
stc.forEach((c, i) => { const cx = c.offsetLeft, cy = c.offsetTop, t0 = C.fan + .1 + i * .07;
  const p = mk(th2, 1.6, .9); p.setAttribute('d', cub(GO, [GO[0] - 60, GO[1] + 160], [cx + (GO[0] - cx) * .25, cy - 420], [cx, cy - 249]));
  draw(p, t0, .7, 'expo.out');
  tl.fromTo(c, { x: GO[0] - cx, y: GO[1] - cy, scale: .12, rotation: ROT[i] * 3, opacity: 0 },
    { x: 0, y: 0, scale: 1, rotation: ROT[i], opacity: 1, duration: .55, ease: 'expo.out', ...IR }, t0);
  sway(c, t0 + .56, 9, 3, .8); });
// выбор: первая карточка в синей рамке, соседние притухают
tl.to('#st0 .sel', { opacity: 1, duration: .25, ease: 'power2.out' }, C.pick + .32);
tl.to('#st0', { scale: 1.08, duration: .4, ease: 'expo.out' }, C.pick + .32);
tl.to(['#st1', '#st2'], { opacity: .5, scale: .95, duration: .4, ease: 'power2.out' }, C.pick + .32);

/* ================= БЛОК 3 · КОД ================= */
seam(C.W2, '#v3, #sc3');
if (BG3ON) gsap.set('#dk3', { display: 'none' }); else { gsap.set('.topsh', { display: 'none' }); weaveBg('#bg3', C.W2, C.W3 - C.W2 + .75); }
tl.fromTo('#win', { y: 50 }, { y: 0, duration: .9, ease: 'expo.out', ...IR }, C.W2 + .1);
tl.fromTo('#win', { scale: 1 }, { scale: 1.03, duration: C.W3 - C.W2 - .4, ease: 'none', ...IR }, C.W2 + .4);
(() => { const w = $('#wave'); for (let i = 0; i < 52; i++) { const b = document.createElement('b');
  b.style.height = (10 + 46 * Math.abs(Math.sin(i * .71) * Math.cos(i * .23))).toFixed(0) + 'px'; w.appendChild(b); } })();
gsap.set('.ln .hg, .ln .hr', { scaleX: 0 });
const ok = (i, t) => { tl.fromTo(`#L${i} .hg`, { scaleX: 0 }, { scaleX: 1, duration: .4, ease: 'expo.out', ...IR }, t);
  tl.fromTo(`#L${i} .ok`, { opacity: 0, scale: .3 }, { opacity: 1, scale: 1, duration: .35, ease: 'back.out(1.7)', ...IR }, t + .05); };
const [EL, ET] = C.ERR, FT = C.CODE[EL];            // строка-ошибка: краснеет на ET, зеленеет на своём времени FT
tl.fromTo(`#L${EL} .hr`, { scaleX: 0 }, { scaleX: 1, duration: .35, ease: 'expo.out', ...IR }, ET);
tl.fromTo(`#L${EL} .no`, { opacity: 0, scale: .3 }, { opacity: 1, scale: 1, duration: .3, ease: 'back.out(1.7)', ...IR }, ET + .03);
tl.fromTo(`#L${EL} .fx`, { opacity: 0 }, { opacity: 1, duration: .2, ...IR }, ET + .1);
M.shake(`#L${EL} .c`, ET + .02, 5, 6);
tl.to([`#L${EL} .hr`, `#L${EL} .no`, `#L${EL} .fx`], { opacity: 0, duration: .2 }, FT);
C.CODE.forEach((t, i) => ok(i, t));
tl.to('#wave b', { background: '#2F6BFF', duration: .2, stagger: .012, ease: 'none' }, FT - .2);

/* ================= БЛОК 4 · ПРАВКИ ================= */
seam(C.W3, '#sc4');
capDark(C.W3 + .2);
gsap.set(['#vf2', '#vf3', '#vf4'], { clipPath: 'inset(100% 0% 0% 0%)' });
tl.fromTo('#vc', { y: 70, scale: .94 }, { y: 0, scale: 1, duration: .9, ease: 'expo.out', ...IR }, C.W3 + .1);
tl.fromTo('#vb1', { opacity: 0, y: 16 }, { opacity: 1, y: 0, duration: .4, ease: 'expo.out', ...IR }, C.W3 + .35);
tl.fromTo('#w4', { scale: 1, transformOrigin: '540px 1040px' }, { scale: 1.04, duration: C.W4 - C.W3 + .7, ease: 'none', ...IR }, C.W3);
// правка: ярлык → нить до ролика → ярлык улетает по нити внутрь → ролик обновляется
const th4 = $('#th4'), VC = [540, 1045];
['#e0', '#e1', '#e2'].forEach((e, i) => { const el = $(e), t = C.EDITS[i], U = t + .85, left = i !== 1;
  const P0 = [left ? el.offsetLeft + el.offsetWidth : el.offsetLeft, el.offsetTop + el.offsetHeight / 2];
  const P3 = [left ? 345 : 735, 840 + i * 160];
  tl.fromTo(e, { opacity: 0, scale: .5, x: left ? -90 : 90, filter: 'blur(8px)' }, { opacity: 1, scale: 1, x: 0, filter: 'blur(0px)', duration: .45, ease: 'back.out(1.6)', ...IR }, t);
  const p = mk(th4, 2, .7); p.setAttribute('d', cub(P0, [P0[0] + (left ? 60 : -60), P0[1]], [P3[0] + (left ? -60 : 60), P3[1]], P3));
  draw(p, t + .08, .3, 'power2.out');
  tl.to(e, { x: VC[0] - el.offsetLeft - el.offsetWidth / 2, y: VC[1] - el.offsetTop - el.offsetHeight / 2, scale: .2, opacity: 0, filter: 'blur(6px)', duration: .3, ease: 'power3.in' }, U - .3);
  tl.to(p, { opacity: 0, duration: .25 }, U - .1);
  tl.fromTo(`#vf${i + 2}`, { clipPath: 'inset(100% 0% 0% 0%)' }, { clipPath: 'inset(0% 0% 0% 0%)', duration: .45, ease: 'expo.out', ...IR }, U);
  tl.fromTo('#vc', { scale: 1 }, { scale: 1.035, duration: .14, yoyo: true, repeat: 1, ease: 'power2.out', ...IR }, U);
  tl.to(`#vb${i + 1}`, { opacity: 0, y: -16, duration: .2, ease: 'power2.in' }, U - .05);
  tl.set(`#vb${i + 1}`, { opacity: 0 }, U + .16);
  tl.fromTo(`#vb${i + 2}`, { opacity: 0, y: 16 }, { opacity: 1, y: 0, duration: .35, ease: 'expo.out', ...IR }, U + .12); });
// ролик готов
tl.to('#vb4', { opacity: 0, y: -16, duration: .2, ease: 'power2.in' }, C.DONE - .2);
tl.set('#vb4', { opacity: 0 }, C.DONE + .01);
tl.fromTo('#vb5', { opacity: 0, y: 16, scale: .9 }, { opacity: 1, y: 0, scale: 1, duration: .45, ease: 'back.out(1.6)', ...IR }, C.DONE);
tl.fromTo('#vok', { opacity: 0 }, { opacity: 1, duration: .3, ease: 'power2.out', ...IR }, C.DONE);

/* ================= БЛОК 5 · ФИНАЛ ================= */
seam(C.W4, '#v5, #sc5');
capLight(C.W4 + .25);
tl.set('#cap', { y: 790 }, C.W4 + .02);                 // подпись уходит под таблетку
// плитки стены (если в build.py WALL = None): две одинаковые копии — размытая и резкая под линзой
(() => { const IC = 'assets/icons/', ICO = ['sparkles', 'layers', 'mic', 'captions', 'clapperboard', 'wand-sparkles', 'audio-lines', 'frame', 'file-text'];
  const BG = [['#22314F', '#0C1220'], ['#3A2C4F', '#120C1E'], ['#4F2A22', '#1C0E0A'], ['#1F4A3A', '#0A1A14'], ['#4A4122', '#1A160A'], ['#2A2F38', '#0D0F13']];
  let h = '';
  for (let c = 0; c < 5; c++) { h += `<div class="col" data-c="${c}">`;
    for (let r = 0; r < 5; r++) { const k = c * 5 + r, b = BG[(k * 7 + 3) % BG.length];
      h += `<div class="wt" style="background:radial-gradient(circle at 50% 35%,${b[0]},${b[1]})"><i style="top:40px"></i><i style="top:70px;right:${80 + (k % 3) * 30}px;opacity:.6"></i><img src="${IC}${ICO[k % ICO.length]}.svg"></div>`; }
    h += '</div>'; }
  $$('.wg').forEach(g => g.innerHTML = h);
  // колонки едут в разные стороны одним движением через сцену
  for (let c = 0; c < 5; c++) tl.fromTo(`.wg .col[data-c="${c}"]`, { y: c % 2 ? -260 : -60 }, { y: c % 2 ? -60 : -260, duration: END - C.W4, ease: 'none', ...IR }, C.W4);
})();
// стена в лёгком 3D: медленно поворачивается одним движением через всю сцену
tl.fromTo('#wl', { rotationX: 9, rotationY: -11, scale: 1.14, transformOrigin: '725px 936px' },
  { rotationX: -5, rotationY: 9, scale: 1.22, duration: END - C.W4, ease: 'sine.inOut', ...IR }, C.W4);
// курсор-линза идёт кругом и снимает размытие
const A5 = { a: -.5, r: 0 };
function upd5() { const mx = 725 + 330 * Math.cos(A5.a), my = 936 + 440 * Math.sin(A5.a);
  const w = $('#wls'); w.style.setProperty('--mx', mx.toFixed(1) + 'px'); w.style.setProperty('--my', my.toFixed(1) + 'px'); w.style.setProperty('--mr', A5.r.toFixed(1) + 'px');
  gsap.set('#cur', { x: mx - 8, y: my - 6 }); }
upd5();
tl.fromTo('#cur', { opacity: 0, scale: .6 }, { opacity: 1, scale: 1, duration: .35, ease: 'back.out(1.6)', ...IR }, C.W4 + .45);
tl.fromTo(A5, { r: 0 }, { r: 260, duration: .7, ease: 'expo.out', onUpdate: upd5, ...IR }, C.W4 + .5);
tl.fromTo(A5, { a: -.5 }, { a: -.5 + Math.PI * 2.15, duration: C.CLICK - C.W4 - .5, ease: 'power1.inOut', onUpdate: upd5, ...IR }, C.W4 + .5);
// щелчок — размытие уходит со всей стены
tl.fromTo('#cur', { scale: 1 }, { scale: .82, duration: .1, yoyo: true, repeat: 1, ease: 'power2.out', ...IR }, C.CLICK);
tl.to(A5, { r: 1500, duration: 1.1, ease: 'expo.inOut', onUpdate: upd5 }, C.CLICK + .05);
tl.to('#cur', { opacity: 0, duration: .4 }, C.CLICK + .6);
tl.fromTo('#ms span', { opacity: 0, scale: .9, filter: 'blur(12px)' }, { opacity: 1, scale: 1, filter: 'blur(0px)', duration: .7, ease: 'expo.out', ...IR }, C.PILL);

tl.set({}, {}, END);
window.__timelines = window.__timelines || {}; window.__timelines['main'] = tl;
</script></body></html>
