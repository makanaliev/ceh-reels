// Motion Styles · рендер хромированных 3D-иконок в PNG с прозрачным фоном (локально, three.js MIT).
//   node <плагин>/system/tools/icons/make-icons.cjs [папка-вывода]   (из папки, где установлен playwright: npm i playwright)
// Список иконок — ICONS ниже: имя файла, форма, материал, поворот.
const http = require('http'), fs = require('fs'), path = require('path');
const { chromium } = require(require.resolve('playwright', { paths: [process.cwd(), __dirname] }));
const ROOT = __dirname, OUT = path.resolve(process.argv[2] || path.join(ROOT, '..', '..', 'template', 'assets', 'chrome'));
const ICONS = [
  ['sphere-blob', 'blob', 'chrome', '0.3,0.5,0.2'],
  ['torus', 'torus', 'chrome', '0.9,0.5,0.2'],
  ['triangle', 'triangle', 'chrome', '0.2,0.35,0.05'],
  ['cube', 'cube', 'chrome', '0.6,0.75,0'],
  ['knot', 'knot', 'chrome', '0.4,0.3,0'],
  ['capsule', 'capsule', 'chrome', '0.2,0,0.9'],
  ['ico', 'ico', 'chrome', '0.3,0.4,0'],
  ['ring', 'ring', 'chrome', '1.1,0.3,0'],
  ['sphere', 'sphere', 'chrome', '0,0,0'],
  ['cone', 'cone', 'chrome', '0.35,0,0.25'],
];
const types = { '.html': 'text/html', '.js': 'text/javascript' };
const srv = http.createServer((q, s) => { const f = path.join(ROOT, decodeURIComponent(q.url.split('?')[0]));
  if (!f.startsWith(ROOT) || !fs.existsSync(f)) { s.writeHead(404); return s.end(); }
  s.writeHead(200, { 'Content-Type': types[path.extname(f)] || 'application/octet-stream' }); fs.createReadStream(f).pipe(s); });
srv.listen(0, '127.0.0.1', async () => {
  const port = srv.address().port; fs.mkdirSync(OUT, { recursive: true });
  const b = await chromium.launch({ args: ['--use-angle=d3d11', '--enable-gpu'] });
  const p = await b.newPage({ viewport: { width: 512, height: 512 } });
  p.on('pageerror', e => console.log('ERR', e.message));
  for (const [name, shape, mat, rot] of ICONS) {
    await p.goto(`http://127.0.0.1:${port}/chrome-icon.html?shape=${shape}&mat=${mat}&rot=${rot}`);
    await p.waitForFunction(() => window.__done === true, null, { timeout: 30000 });
    await p.locator('canvas').screenshot({ path: path.join(OUT, name + '.png'), omitBackground: true });
    console.log('icon', name);
  }
  await b.close(); srv.close();
});
