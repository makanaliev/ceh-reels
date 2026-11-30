#!/usr/bin/env node
// Система цеха · новый ролик из шаблона.
// Запускать из своей рабочей папки (там появятся video-projects/ и память/):
//   node <плагин>/system/tools/new-reel.mjs --init                 первый раз: создать память/ с правилами
//   node <плагин>/system/tools/new-reel.mjs 01-tema                светлая тема
//   node <плагин>/system/tools/new-reel.mjs 01-tema --dark         тёмная тема («живая система»)
//   node <плагин>/system/tools/new-reel.mjs 01-tema --update       обновить только визуал в готовом ролике
import { cpSync, existsSync, mkdirSync, readFileSync, readdirSync, writeFileSync } from 'node:fs';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const SYS = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const ROOT = process.cwd();
const args = process.argv.slice(2);

function initMemory() {
  const mem = join(ROOT, 'память');
  mkdirSync(mem, { recursive: true });
  for (const f of readdirSync(join(SYS, 'memory-template'))) {
    const dst = join(mem, f);
    if (existsSync(dst)) { console.log('Уже есть, не трогаю:', dst); continue; }
    cpSync(join(SYS, 'memory-template', f), dst);
    console.log('Создан:', dst);
  }
}

if (args.includes('--init')) { initMemory(); process.exit(0); }

const slug = args.find(a => !a.startsWith('--'));
if (!slug || !/^\d{2}-[a-z0-9-]+$/.test(slug)) {
  console.error('Нужно имя вида 01-tema (номер-латиница).'); process.exit(1);
}
const dst = join(ROOT, 'video-projects', slug);
const sysAssets = join(dst, 'assets', 'system');
const copyVisual = () => {
  mkdirSync(sysAssets, { recursive: true });
  for (const f of ['tokens.css', 'components.css', 'moves.js']) cpSync(join(SYS, 'visual', f), join(sysAssets, f));
};

if (args.includes('--update')) {
  if (!existsSync(dst)) { console.error('Нет такого ролика:', dst); process.exit(1); }
  copyVisual(); console.log('Обновлён визуал системы в', sysAssets); process.exit(0);
}
if (existsSync(dst)) { console.error('Папка уже есть, не трогаю:', dst); process.exit(1); }
if (!existsSync(join(ROOT, 'память'))) initMemory();

cpSync(join(SYS, 'template'), dst, { recursive: true });
copyVisual();
mkdirSync(join(dst, 'voice'), { recursive: true });
mkdirSync(join(dst, 'renders'), { recursive: true });
if (args.includes('--dark')) {
  const b = join(dst, 'build.py');
  writeFileSync(b, readFileSync(b, 'utf8').replace('THEME = "theme-light"', 'THEME = "theme-dark"'));
}
writeFileSync(join(dst, 'ТЕКСТ.txt'), '');
writeFileSync(join(dst, 'VERIFY.md'), `# ${slug}: проверка\n- Стиль:\n- Озвучка:\n- Lint:\n- Рендер:\n- Кадры:\n- Не проверено:\n`);
console.log('Готово:', dst);
console.log('Дальше: ТЕКСТ.txt → озвучка в voice/ → vraw.json → настройки в build.py → python build.py');
