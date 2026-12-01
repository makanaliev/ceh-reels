<!doctype html>
<html lang="ru"><head><meta charset="utf-8"><title>__TITLE__</title>
<script src="assets/gsap.min.js"></script>
<script src="assets/system/moves.js"></script>
<script src="assets/system/paper.js"></script>
<link rel="stylesheet" href="assets/system/tokens.css">
<link rel="stylesheet" href="assets/system/components.css">
<link rel="stylesheet" href="assets/system/paper.css">
<style>
@font-face{font-family:'Onest';src:url('assets/fonts/Onest.ttf') format('truetype');font-weight:100 900}
@font-face{font-family:'JBMono';src:url('assets/fonts/JetBrainsMono.ttf') format('truetype');font-weight:100 800}
/* Здесь только то, чего нет в системе. Цвета брать из переменных: var(--key), var(--ok), var(--bad)… */
</style></head><body>
<div id="main" class="theme-paper" data-composition-id="main" data-start="0" data-duration="__END__" data-width="1080" data-height="1920">
<div id="bgc" class="clip" data-start="0" data-duration="__END__" data-track-index="0"><div class="bg"></div></div>
__SCENES__
__CAPS__
<audio id="vo" class="clip" src="assets/voice.wav" data-start="0" data-duration="__VDUR__" data-track-index="5" data-volume="1"></audio>
__AUDIO__
</div>

<!-- ТЕЛА СЦЕН. Шапку (надзаголовок, заголовок, таблетку) build.py ставит сам из SCENES.
     Зона тела: top 620 … 1460. Ниже только субтитры. Одна сцена = одна белая карточка .sheet. -->
<!--S1-->
<div class="sheet h" id="c1" style="top:660px;height:640px">
  <div class="big red" style="top:150px"><b id="n1">0</b><span>подпись под числом</span></div>
</div>
<!--/S1-->
<!--S2-->
<div class="sheet h" id="c2" style="top:660px;height:520px">
  <div class="row h" id="r1" style="top:44px"><img src="assets/emoji/memo.png"><span>Первый пункт</span><i class="ok">✓</i></div>
  <div class="row h" id="r2" style="top:184px"><img src="assets/emoji/studio_microphone.png"><span>Второй пункт</span><i class="ok">✓</i></div>
</div>
<!--/S2-->

<script>
const C = __CUES__, S = __S__, END = C.END;
const tl = gsap.timeline({ paused: true });
const M = cehMoves(tl, END), P = cehPaper(tl, S);
P.seams();

/* 1 · хук. Время берём только из C (слова озвучки) и S (начала сцен). */
P.head(1, .05); M.rise('#c1', .15);
M.count('n1', 0, 100, .4, 1.0);

/* 2 */
P.head(2, S[1] + .05); M.rise('#c2', S[1] + .02);
M.list('#c2 .row', [S[1] + .4, S[1] + .8]);

P.caps();
tl.set({}, {}, END);
window.__timelines = window.__timelines || {}; window.__timelines['main'] = tl;
</script></body></html>
