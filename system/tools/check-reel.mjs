#!/usr/bin/env node
// Motion Styles · линтер ролика. Работает двумя способами:
//  1) хук Claude Code после каждой правки (Edit/Write): читает JSON из stdin, проверяет только
//     template.tpl / index.html / build.py внутри video-projects/<ролик>/;
//  2) вручную:  node <плагин>/system/tools/check-reel.mjs video-projects/01-tema
// Ошибки и предупреждения уходят в stderr с кодом 2: Claude их видит и обязан исправить.
// Правила взяты из памяти системы. Хочешь новую автоматическую проверку — добавь её сюда.
import { existsSync, readFileSync, statSync } from 'node:fs';
import { dirname, join, resolve, sep } from 'node:path';

const errs = [], warns = [];
const lineOf = (s, i) => s.slice(0, i).split('\n').length;

function checkHtml(file, proj) {
  const s = readFileSync(file, 'utf8');
  const isTpl = file.endsWith('.tpl');
  const name = file.split(/[\\/]/).pop();
  const each = (re, fn) => { for (const m of s.matchAll(re)) fn(m, lineOf(s, m.index)); };

  // 1. всё локально: никаких ссылок в интернет (шрифты, картинки, скрипты)
  each(/(?:src|href)\s*=\s*["'](https?:)?\/\/[^"']+["']/gi, (m, l) => errs.push(`${name}:${l} внешняя ссылка ${m[0]} — скачай файл в assets/`));
  each(/url\(\s*["']?https?:\/\//gi, (m, l) => errs.push(`${name}:${l} внешний url() — скачай в assets/`));
  // 2. файлы, на которые ссылаемся, должны существовать
  each(/(?:src|href)\s*=\s*["'](assets\/[^"'?#]+)["']/gi, (m, l) => {
    if (!existsSync(join(proj, m[1]))) errs.push(`${name}:${l} нет файла ${m[1]}`);
  });
  // 2б. HyperFrames вклеивает скрипты в страницу: текст </script внутри .js ломает всё (урок витрины 00)
  each(/<script[^>]*src\s*=\s*["'](assets\/[^"']+\.js)["']/gi, (m, l) => {
    const p = join(proj, m[1]); if (existsSync(p) && /<\/script/i.test(readFileSync(p, 'utf8'))) errs.push(`${name}:${l} в ${m[1]} есть текст </script — HyperFrames оборвёт скрипт, убери его`);
  });
  // 3. детерминизм: рендер кадр за кадром, случайность и часы запрещены
  each(/Math\.random\s*\(|Date\.now\s*\(|performance\.now\s*\(|new Date\s*\(/g, (m, l) => errs.push(`${name}:${l} ${m[0]} — анимация должна быть одинаковой при каждом рендере`));
  each(/repeat\s*:\s*-1/g, (m, l) => errs.push(`${name}:${l} бесконечный повтор (repeat:-1) — задай конечное число`));
  each(/requestAnimationFrame|setTimeout|setInterval/g, (m, l) => errs.push(`${name}:${l} ${m[0]} — время ведёт только таймлайн GSAP`));
  // 4. таймлайн зарегистрирован
  if (!/window\.__timelines\s*\[/.test(s)) errs.push(`${name}: нет строки window.__timelines['main'] = tl — HyperFrames не увидит анимацию`);
  each(/url\(\s*['"]?\.\.\//g, (m, l) => errs.push(`${name}:${l} путь через ../ — пиши от корня ролика: assets/…`));
  if (/gsap\.timeline\(\s*\)/.test(s)) errs.push(`${name}: gsap.timeline() без { paused: true }`);
  // 5. видео без звука, звук отдельной дорожкой
  each(/<video\b[^>]*>/gi, (m, l) => { if (!/\bmuted\b/.test(m[0])) errs.push(`${name}:${l} <video> без muted — звук ролика только через <audio>`); });
  // 6. корневая композиция
  if (!/data-composition-id\s*=\s*["']main["']/.test(s)) warns.push(`${name}: нет корневого div с data-composition-id="main"`);
  // 7. стиль: отвергнутые приёмы
  // data-real-3d — одобренный настоящий 3D-круг (карусель Ember Glass), его не трогаем
  if (!/data-real-3d/.test(s)) each(/preserve-3d/g, (m, l) => warns.push(`${name}:${l} preserve-3d — «фальшивые CSS-3D стопки» пользователь отверг; нужен настоящий 3D или плоская подача`));
  each(/font-family\s*:\s*['"]?(Arial|Helvetica|Times|Roboto|Inter)\b/gi, (m, l) => warns.push(`${name}:${l} шрифт ${m[1]} — в Motion Styles Onest / JBMono`));
  // 8. сетка: низ кадра закрывает интерфейс Instagram
  each(/top\s*:\s*(\d{3,4})px/g, (m, l) => { const y = +m[1]; if (y > 1700 && y <= 1920) warns.push(`${name}:${l} top:${y}px — ниже 1700 закрывает интерфейс Instagram`); });
  // 9. без шаблонных заглушек в готовом index.html
  if (!isTpl) each(/__[A-Z0-9]+__/g, (m, l) => errs.push(`${name}:${l} осталась заглушка ${m[0]} — запусти python build.py`));
  // 10. время из озвучки, а не руками: много «магических» секунд в tl → предупреждение
  if (isTpl) { const hard = [...s.matchAll(/\}\s*,\s*(\d{1,3}\.\d+)\s*\)/g)].filter(m => +m[1] > 1.5).length;
    if (hard > 3) warns.push(`${name}: ${hard} анимаций с временем «руками» — привязывай к словам через C.имя`); }
}

function checkBuild(file) {
  const s = readFileSync(file, 'utf8');
  if (/random\./.test(s) || /import random/.test(s)) errs.push(`build.py: random — сборка должна давать одинаковый результат`);
  if (/https?:\/\//.test(s)) warns.push(`build.py: ссылка в интернет — всё должно быть локально`);
}

function projectOf(file) {           // ближайшая папка с hyperframes.json, иначе папка файла
  let d = dirname(resolve(file));
  for (let k = 0; k < 4; k++) { if (existsSync(join(d, 'hyperframes.json'))) return d; const up = dirname(d); if (up === d) break; d = up; }
  return dirname(resolve(file));
}

function run(files) {
  for (const f of files) {
    if (!existsSync(f)) continue;
    const proj = projectOf(f) ?? dirname(f);
    if (/\.(tpl|html)$/i.test(f)) checkHtml(f, proj);
    else if (/build\.py$/i.test(f)) checkBuild(f);
  }
}

const arg = process.argv[2];
let files = [];
if (arg) {
  const p = resolve(arg);
  if (statSync(p).isDirectory()) files = ['template.tpl', 'index.html', 'build.py'].map(n => join(p, n));
  else files = [p];
} else {
  let input = '';
  try { input = readFileSync(0, 'utf8'); } catch { process.exit(0); }
  let fp = '';
  try { const j = JSON.parse(input); fp = j?.tool_input?.file_path || j?.tool_input?.path || ''; } catch { process.exit(0); }
  if (!fp || !/video-projects/.test(fp.replace(/\\/g, '/'))) process.exit(0);
  if (!/(template\.tpl|index\.html|build\.py)$/i.test(fp)) process.exit(0);
  if (/[\\/](_test|старое-[^\\/]*)[\\/]/.test(fp)) process.exit(0);
  files = [fp];
}
run(files);
if (!errs.length && !warns.length) { if (arg) console.log('Проверка Motion Styles: чисто ✓'); process.exit(0); }
const out = ['Проверка Motion Styles (check-reel.mjs):',
  ...errs.map(e => '  ✗ ' + e), ...warns.map(w => '  ! ' + w)].join('\n');
if (arg) { console.log(out); process.exit(errs.length ? 1 : 0); }
// хук: ошибки блокируют (код 2, Claude обязан исправить), предупреждения просто подсказываются
if (errs.length) { console.error(out); process.exit(2); }
console.log(JSON.stringify({ hookSpecificOutput: { hookEventName: 'PostToolUse', additionalContext: out } }));
process.exit(0);
