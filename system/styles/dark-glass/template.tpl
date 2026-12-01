<!doctype html>
<html lang="ru"><head><meta charset="utf-8"><title>__TITLE__</title>
<script src="assets/gsap.min.js"></script>
<script src="assets/system/moves.js"></script>
<link rel="stylesheet" href="assets/system/tokens.css">
<link rel="stylesheet" href="assets/system/components.css">
<style>
@font-face{font-family:'Onest';src:url('assets/fonts/Onest.ttf') format('truetype');font-weight:100 900}
@font-face{font-family:'JBMono';src:url('assets/fonts/JetBrainsMono.ttf') format('truetype');font-weight:100 800}
#main{--say-top:388px}
/* Здесь только то, чего нет в системе. Цвета брать из переменных: var(--key), var(--ok), var(--bad)… */
</style></head><body>
<div id="main" class="__THEME__" data-composition-id="main" data-start="0" data-duration="__END__" data-width="1080" data-height="1920">
<div id="bgc" class="clip" data-start="0" data-duration="__END__" data-track-index="0"><div class="bg"></div></div>
<div id="s1" class="clip" data-start="0" data-duration="__END__" data-track-index="1">
  <div class="tag h" id="tag">__TAG__</div>
  __HL__

  <!-- СЦЕНЫ внутри камеры .world. Подпись словами по центру сверху (y≈388), герой в зоне 560 … 1450.
       Каждый новый герой вырастает из предыдущего (см. скилл mo-dark-glass). -->
  <div class="world" id="world">
    <!-- A · хук -->
    <div class="glass2 h" id="cA" style="left:150px;right:150px;top:700px;height:420px">
      <div class="hd"><img src="assets/chrome/sphere-blob.png"><div><b>Заголовок</b><small>подзаголовок</small></div></div>
      <div class="mn" id="nA" style="left:60px;top:190px">0</div>
    </div>
  </div>
</div>
<audio id="vo" class="clip" src="assets/voice.wav" data-start="0" data-duration="__VDUR__" data-track-index="5" data-volume="1"></audio>
__AUDIO__
</div>
<script>
const C = __CUES__, END = C.END;
const tl = gsap.timeline({ paused: true });
const M = moMoves(tl, END);

M.say();
tl.fromTo('#tag', { opacity: 0, y: 12 }, { opacity: 1, y: 0, duration: .5, ease: 'power3.out', immediateRender: false }, .05);

/* A · хук. Время берём только из C (слова озвучки), не руками. */
M.rise('#cA', .1, .8, 140);
M.push('#world', .1, END - .1, 1.035);
M.count('nA', 0, 100, (C.k1 ?? .5) - .2, 1.0);

tl.set({}, {}, END);
window.__timelines = window.__timelines || {}; window.__timelines['main'] = tl;
</script></body></html>
