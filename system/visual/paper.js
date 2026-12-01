/* Motion Styles · приёмы стиля Soft Paper. Подключать после moves.js:
     const M = moMoves(tl, END); const P = moPaper(tl, S);
   S — начала сцен (массив из build.py, последний элемент = END).
   Шапка сцены k: #e{k} надзаголовок, #h{k} .l1 .w слова заголовка, #p{k} таблетка. Обёртка сцены: #w{k}. */
function moPaper(tl, S) {
  const IR = { immediateRender: false };
  const P = {
    /* таблетка раскрывается слева направо, текст въезжает из размытия */
    pill(sel, t) {
      tl.fromTo(sel, { opacity: 0, clipPath: 'inset(0% 100% 0% 0% round 999px)' }, { opacity: 1, clipPath: 'inset(0% 0% 0% 0% round 999px)', duration: .55, ease: 'expo.out', ...IR }, t);
      tl.fromTo(sel + ' span', { x: -40, filter: 'blur(10px)' }, { x: 0, filter: 'blur(0px)', duration: .6, ease: 'power3.out', ...IR }, t + .04);
    },
    /* шапка сцены: надзаголовок, слова заголовка по одному, потом таблетка (tp — время таблетки, лучше на её слово) */
    head(k, t, tp) {
      tl.fromTo('#e' + k, { opacity: 0, y: 14 }, { opacity: 1, y: 0, duration: .45, ease: 'power3.out', ...IR }, t);
      tl.fromTo('#h' + k + ' .l1 .w', { opacity: 0, y: 40, filter: 'blur(14px)' }, { opacity: 1, y: 0, filter: 'blur(0px)', duration: .6, ease: 'power3.out', stagger: .08, ...IR }, t + .05);
      if (document.getElementById('p' + k)) P.pill('#p' + k, tp == null ? t + .3 : tp);
    },
    /* шов между сценами: текущая уходит ВЛЕВО с размытием, новая приходит справа с той же скоростью */
    seams() {
      for (let k = 1; k < S.length - 1; k++) {
        const t = S[k];
        tl.to('#w' + k, { x: -320, filter: 'blur(14px)', duration: .3, ease: 'power4.in' }, t - .3);
        tl.fromTo('#w' + (k + 1), { x: 320, filter: 'blur(14px)' }, { x: 0, filter: 'blur(0px)', duration: .42, ease: 'power4.out', ...IR }, t);
      }
    },
    /* медленный наезд на карточки сцены, один раз и в одну сторону */
    push(k, a, b, s = 1.04) { tl.fromTo('#w' + k + ' .sheet', { scale: 1 }, { scale: s, duration: b - a, ease: 'sine.inOut', ...IR }, a); },
    /* столбик растёт до высоты h */
    bar(sel, h, t) { tl.fromTo(sel, { height: 0 }, { height: h, duration: .7, ease: 'expo.out', ...IR }, t); },
    /* наклейка шлёпается сверху */
    slap(sel, t) { tl.fromTo(sel, { opacity: 0, scale: 1.6, filter: 'blur(6px)' }, { opacity: 1, scale: 1, filter: 'blur(0px)', duration: .45, ease: 'back.out(1.6)', ...IR }, t); },
    /* субтитры: каждое слово .cap .cw[data-t] проявляется в момент, когда звучит */
    caps() {
      document.querySelectorAll('.cap .cw').forEach(s => { const t = +s.dataset.t;
        tl.fromTo(s, { opacity: 0, y: 14, filter: 'blur(8px)' }, { opacity: 1, y: 0, filter: 'blur(0px)', duration: .28, ease: 'power3.out', ...IR }, Math.max(0, t - .04)); });
    },
  };
  return P;
}

// старые имена (ролики версии 1.x)
var cehPaper = moPaper;
