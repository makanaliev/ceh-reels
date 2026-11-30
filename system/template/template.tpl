<!doctype html>
<html lang="ru"><head><meta charset="utf-8"><title>__TITLE__</title>
<script src="assets/gsap.min.js"></script>
<script src="assets/system/moves.js"></script>
<link rel="stylesheet" href="assets/system/tokens.css">
<link rel="stylesheet" href="assets/system/components.css">
<style>
@font-face{font-family:'Onest';src:url('assets/fonts/Onest.ttf') format('truetype');font-weight:100 900}
@font-face{font-family:'JBMono';src:url('assets/fonts/JetBrainsMono.ttf') format('truetype');font-weight:100 800}
/* Здесь только то, чего нет в системе. Цвета брать из переменных: var(--key), var(--ok), var(--bad)… */
</style></head><body>
<div id="main" class="__THEME__" data-composition-id="main" data-start="0" data-duration="__END__" data-width="1080" data-height="1920">
<div id="bgc" class="clip" data-start="0" data-duration="__END__" data-track-index="0"><div class="bg"></div></div>
<div id="s1" class="clip" data-start="0" data-duration="__END__" data-track-index="1">
  <div class="tag h" id="tag">__TAG__</div>
  __HL__

  <!-- СЦЕНЫ. Зона контента: top 600 … 1440. Ниже 1520 только подписи. Каждая сцена = одна мысль. -->
  <!-- A · хук -->
  <div class="card h" id="cA" style="left:110px;right:110px;top:640px;height:300px">
    <div class="lbl" style="left:44px;top:40px">Подпись</div>
    <div class="mn" id="nA" style="left:36px;top:96px">0</div>
    <img class="em" src="assets/emoji/light_bulb.png" style="right:40px;top:60px;width:180px">
  </div>
</div>
<audio id="vo" class="clip" src="assets/voice.wav" data-start="0" data-duration="__VDUR__" data-track-index="5" data-volume="1"></audio>
__AUDIO__
</div>
<script>
const C = __CUES__, END = C.END;
const tl = gsap.timeline({ paused: true });
const M = cehMoves(tl, END);

M.karaoke();
tl.fromTo('#tag', { opacity: 0, y: 12 }, { opacity: 1, y: 0, duration: .5, ease: 'power3.out', immediateRender: false }, .05);

/* A · хук. Время берём только из C (слова озвучки), не руками. */
M.rise('#cA', .1, .8, 140);
M.count('nA', 0, 100, (C.k1 ?? .5) - .2, 1.0);

tl.set({}, {}, END);
window.__timelines = window.__timelines || {}; window.__timelines['main'] = tl;
</script></body></html>
