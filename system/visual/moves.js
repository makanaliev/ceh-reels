/* Motion Styles · приёмы движения. Подключение в шаблоне:
     в <head> после gsap.min.js подключить assets/system/moves.js (тегом script с src),
     const tl = gsap.timeline({ paused: true }); const M = moMoves(tl, END);
   Все функции детерминированные (без Math.random и времени), только transform / opacity / filter.
   Описание и правила: system/visual/ВИЗУАЛ.md */
function moMoves(tl, END) {
  const IR = { immediateRender: false };
  const M = {
    /* появление снизу из размытия: карточки, блоки */
    rise(sel, t, d = .7, dy = 110) { tl.fromTo(sel, { opacity: 0, y: dy, filter: 'blur(12px)' }, { opacity: 1, y: 0, filter: 'blur(0px)', duration: d, ease: 'expo.out', ...IR }, t); },
    /* уход вверх в размытие */
    out(sel, t, d = .35, dy = -30) { tl.to(sel, { opacity: 0, y: dy, filter: 'blur(10px)', duration: d, ease: 'power2.in' }, t); },
    /* выпрыгивание: эмодзи, иконки */
    pop(sel, t, s = .5) { tl.fromTo(sel, { opacity: 0, scale: s, filter: 'blur(6px)' }, { opacity: 1, scale: 1, filter: 'blur(0px)', duration: .5, ease: 'back.out(1.6)', ...IR }, t); },
    /* то же для плашки, выровненной по центру (left:50%) */
    popX(sel, t) { gsap.set(sel, { xPercent: -50 }); tl.fromTo(sel, { opacity: 0, scale: .5, xPercent: -50, filter: 'blur(6px)' }, { opacity: 1, scale: 1, xPercent: -50, filter: 'blur(0px)', duration: .5, ease: 'back.out(1.6)', ...IR }, t); },
    /* счётчик цифры */
    count(id, a, b, t, d, ease = 'power2.out', fmt = v => Math.round(v).toLocaleString('ru-RU')) { const e = document.getElementById(id), o = { v: a };
      tl.fromTo(o, { v: a }, { v: b, duration: d, ease, ...IR, onUpdate: () => { e.textContent = fmt(o.v); } }, t); },
    /* тряска на «плохо» */
    shake(sel, t, n = 7, a = 10) { tl.fromTo(sel, { x: 0 }, { x: a, duration: .05, yoyo: true, repeat: n, ease: 'none', ...IR }, t); tl.set(sel, { x: 0 }, t + .05 * (n + 1)); },
    /* толчок-акцент без смены места */
    bump(sel, t, s = 1.08) { tl.fromTo(sel, { scale: 1 }, { scale: s, duration: .15, yoyo: true, repeat: 1, ease: 'power2.out', ...IR }, t); },
    /* печать текста по буквам (заметки, директ, строка ввода) */
    type(id, text, t, d = .5) { const e = document.getElementById(id), o = { n: 0 };
      tl.fromTo(o, { n: 0 }, { n: text.length, duration: d, ease: 'none', ...IR, onUpdate: () => { e.textContent = text.slice(0, Math.round(o.n)); } }, t); },
    /* пункты списка появляются по одному (стеклянная карточка, чек-лист) */
    list(sel, times) { document.querySelectorAll(sel).forEach((el, i) => { const t = times[i] ?? times[times.length - 1] + (i - times.length + 1) * .25; gsap.set(el, { opacity: 0 });
      tl.fromTo(el, { opacity: 0, x: -24, filter: 'blur(6px)' }, { opacity: 1, x: 0, filter: 'blur(0px)', duration: .4, ease: 'power3.out', ...IR }, t); }); },
    /* линия рисуется (svg path со stroke-dasharray = длина) */
    draw(sel, t, d = 1) { document.querySelectorAll(sel).forEach(p => { const L = Math.ceil(p.getTotalLength());
      gsap.set(p, { strokeDasharray: L, strokeDashoffset: L });
      tl.to(p, { strokeDashoffset: 0, duration: d, ease: 'power2.inOut' }, t); }); },
    /* пунктирная связь проявляется сверху вниз (svg.link), пунктир не ломается */
    reveal(sel, t, d = .6) { tl.fromTo(sel, { clipPath: 'inset(0 0 100% 0)' }, { clipPath: 'inset(0 0 0% 0)', duration: d, ease: 'power2.out', ...IR }, t); },
    /* камера: плавный проезд всего слоя (а не склейка). sel = обёртка сцены */
    camera(sel, t, to, d = 1.1, ease = 'power3.inOut') { tl.to(sel, { ...to, duration: d, ease }, t); },
    /* шов «хлыст»: быстрый уход слоя в сторону с размытием, новый приходит с той же скоростью */
    whip(outSel, inSel, t, dir = -1, d = .5) {
      tl.to(outSel, { x: dir * 1080, filter: 'blur(18px)', duration: d, ease: 'power4.in' }, t);
      tl.fromTo(inSel, { x: -dir * 1080, filter: 'blur(18px)', opacity: 1 }, { x: 0, filter: 'blur(0px)', duration: d, ease: 'power4.out', ...IR }, t + d); },
    /* вспышка в белое (переход «шутка → правда», смена темы) */
    flash(sel, t, d = .25) { tl.fromTo(sel, { opacity: 0 }, { opacity: 1, duration: d * .4, ease: 'power2.in', ...IR }, t); tl.to(sel, { opacity: 0, duration: d, ease: 'power2.out' }, t + d * .4 + .05); },
    /* заголовок-караоке: группы .hl[data-a], слова .w[data-t], ключевые .w.k с <i> рамкой */
    karaoke(sel = '.hl', inkVar = '--ink') {
      const ink = getComputedStyle(document.getElementById('main')).getPropertyValue(inkVar).trim() || '#14161C';
      const groups = [...document.querySelectorAll(sel)];
      groups.forEach((g, i) => { const a = +g.dataset.a, nxt = groups[i + 1] ? +groups[i + 1].dataset.a : END;
        tl.fromTo(g, { opacity: 0, y: 26, filter: 'blur(10px)' }, { opacity: 1, y: 0, filter: 'blur(0px)', duration: .35, ease: 'power3.out', ...IR }, a);
        g.querySelectorAll('.w').forEach(w => { const t = +w.dataset.t; tl.to(w, { color: ink, duration: .16, ease: 'none' }, t);
          const box = w.querySelector(':scope > i'); if (box) tl.to(box, { scaleX: 1, duration: .4, ease: 'expo.out' }, t + .05); });
        if (groups[i + 1]) tl.to(g, { opacity: 0, y: -22, filter: 'blur(10px)', duration: .22, ease: 'power2.in' }, nxt - .2); });
    },
    /* ===== v2: приёмы референса 18 ===== */
    /* подпись по центру (.cap-say): каждое слово проявляется из размытия в момент, когда звучит;
       через .7 с обычные слова гаснут до серого, ключевые (.k) остаются белыми с рамкой */
    say(sel = '.hl') {
      const ink2 = getComputedStyle(document.getElementById('main')).getPropertyValue('--ink-2').trim() || '#8E939E';
      const groups = [...document.querySelectorAll(sel)];
      groups.forEach((g, i) => { const nxt = groups[i + 1] ? +groups[i + 1].dataset.a : END;
        tl.set(g, { opacity: 1 }, +g.dataset.a);
        g.querySelectorAll(':scope > .w').forEach(w => { const t = +w.dataset.t, k = w.querySelector('.k');
          tl.fromTo(w, { opacity: 0, y: 18, filter: 'blur(10px)' }, { opacity: 1, y: 0, filter: 'blur(0px)', duration: .5, ease: 'expo.out', ...IR }, t - .06);
          if (!k) tl.to(w, { color: ink2, duration: .5, ease: 'power1.out' }, t + .7);
          else { const box = k.querySelector('i'); if (box) tl.to(box, { scaleX: 1, duration: .45, ease: 'expo.out' }, t + .08); } });
        if (groups[i + 1]) tl.to(g, { opacity: 0, y: -40, filter: 'blur(12px)', duration: .3, ease: 'power2.in' }, nxt - .3); });
    },
    /* текст заливается светом слева направо (класс .wipe) */
    wipe(sel, t, d = .45) { tl.to(sel, { backgroundPosition: '0% 0', duration: d, ease: 'power2.out' }, t); },
    /* разложить объекты по местам: states = { '#a': {x, y, scale}, ... } — плавная перестановка группы */
    layout(states, t, d = .8, ease = 'expo.inOut') { Object.entries(states).forEach(([s, v]) => tl.to(s, { ...v, duration: d, ease }, t)); },
    /* новый объект «отпочковывается» из-за старого: стартует на его месте, позади, и уезжает к себе */
    emerge(sel, fromSel, t, d = .8, to = { x: 0, y: 0 }) {
      const a = document.querySelector(sel), b = document.querySelector(fromSel);
      const dx = (b.offsetLeft + (gsap.getProperty(b, 'x') || 0)) - a.offsetLeft, dy = (b.offsetTop + (gsap.getProperty(b, 'y') || 0)) - a.offsetTop;
      tl.fromTo(sel, { x: dx, y: dy, scale: .94, opacity: 0, filter: 'blur(4px)' }, { ...to, scale: 1, opacity: 1, filter: 'blur(0px)', duration: d, ease: 'expo.inOut', ...IR }, t); },
    /* перелёт с размытием в движении: быстро-медленно, пик размытия посередине */
    fly(sel, t, to, d = .7, blur = 8) {
      tl.to(sel, { ...to, duration: d, ease: 'expo.inOut' }, t);
      tl.fromTo(sel, { filter: 'blur(0px)' }, { filter: `blur(${blur}px)`, duration: d * .45, ease: 'power2.in', ...IR }, t);
      tl.to(sel, { filter: 'blur(0px)', duration: d * .55, ease: 'power2.out' }, t + d * .45); },
    /* окно вырастает из точки (центр объекта-источника) */
    growFrom(sel, fromSel, t, d = .75) {
      const a = document.querySelector(sel), b = document.querySelector(fromSel);
      const ox = b.offsetLeft + b.offsetWidth / 2 - a.offsetLeft, oy = b.offsetTop + b.offsetHeight / 2 - a.offsetTop;
      tl.fromTo(sel, { scale: .08, opacity: 0, transformOrigin: `${ox}px ${oy}px`, borderRadius: 60 },
        { scale: 1, opacity: 1, borderRadius: 30, duration: d, ease: 'expo.out', ...IR }, t); },
    /* медленный проезд камеры внутри сцены (не «дыхание»: один раз, в одну сторону) */
    push(sel, t, d, scale = 1.04) { tl.fromTo(sel, { scale: 1 }, { scale, duration: d, ease: 'none', ...IR }, t); },
    /* обязательная концовка: зафиксировать длину и зарегистрировать таймлайн */
    finish(id = 'main') { tl.set({}, {}, END); window.__timelines = window.__timelines || {}; window.__timelines[id] = tl; },
  };
  return M;
}

// старые имена (ролики версии 1.x)
var cehMoves = moMoves;
