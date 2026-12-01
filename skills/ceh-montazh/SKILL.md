---
name: ceh-montazh
description: Монтаж «Системы цеха» в стиле Dark Glass — how to turn a voiced script into a vertical reel in the "живая система" style: centred word-by-word captions, objects that grow out of each other (no cuts), glass cards with chrome 3D icons, letter-wipe lists, real logos, a camera that regroups the scene. Use when the user says "смонтируй", "монтаж", "собери ролик под голос", "сделай сцены", or after `ceh-reel` has a voice + vraw.json and needs the scenes designed.
---

# Монтаж цеха: стиль Dark Glass («живая система»)

This skill is for the `dark-glass` style. Other styles have their own rules in `PLUGIN/system/styles/<name>/STYLE.md` (for `soft-paper`: scenes as pages, a header with a pill, one white card, captions at the bottom).

Talk to the user in Russian, simply. This skill designs and builds the SCENES. The pipeline around it (topic, voice, packaging) is the `ceh-reel` skill.
PLUGIN = the folder two levels above this skill's base directory. Read `PLUGIN/system/visual/ВИЗУАЛ.md` for the plates and moves, and `память/ПРАВИЛА.md` + `память/УРОКИ.md` in the user's working folder for the rules.
The starting point is the reel's own `template.tpl` + `build.py` (copied from `PLUGIN/system/template`).

## 1. Монтажный лист before any code
Write a table into `VERIFY.md` with one row per sentence of the voice:

| Время | Фраза | Объект-герой | Откуда он появляется | Ключевое слово в рамке |
|---|---|---|---|---|

Rules for that table:
- **One sentence = one hero object.** A phone frame, a button, a folder, a window, a card, a chain of steps, a chat.
- **Every new hero comes OUT of the previous one.** It might grow from its centre, slide from behind it, or the old one might collapse into a point that becomes the new one. The table's «Откуда» column must never say «просто появляется».
- **A joke or turn** («но кнопки нет») gets a break: the hero shakes and collapses into a point, and the answer blooms out of that point with a light flash.
- **Lists are spoken, not shown at once.** Each item lights up on its word.
- **Hold the last 2–3 s on the CTA.**

## 2. Слои кадра (тёмная тема, класс `cap-say` на #main)
- 0–140: empty. 150: `.tag`. 388–530: caption `.hl` (≤ 2 lines, ~50px Onest 600, centred).
- 560–1450: the hero zone inside `<div class="world">` (the camera). Nothing below 1500 except a CTA pill.
- Background: `.bg` (dark, faint 90px grid, soft centre light). Never a flat colour.

## 3. Как выглядят вещи
- Cards: `.glass2` — near-transparent fill, a gradient border that is bright at the top edge, a deep shadow, radius 34. Header `.hd` with its own border, a chrome icon (`assets/chrome/*.png`), a bold title and a grey subtitle.
- Icons:
  - abstract ideas → chrome 3D (10 ready shapes in `assets/chrome/`);
  - brands → real logos from `assets/logos` (Simple Icons, CC0), white on a brand-coloured tile `.lg`;
  - objects → Fluent 3D emoji. Never hand-draw logos.
- Lists: `li > span.wipe` with a paper icon. Done items use `li.ok` (green ✓), forbidden `li.no` (red ✕), warnings `li.warn`.
- Steps of a process: `.glass2.st` + `.step2`, zig-zag left/right. Link them with `svg.arc` dotted curves carrying a «2 шаг» textPath. The path must run left-to-right so the text is upright.
- Chat / DM: `.glass2` + `.b2.me` (blue, typed with a caret) / `.b2.cl` (dark, with a logo tile).

## 4. Движение (moves.js, all tied to word times `C.*`)
| Задача | Приём | Тайминг |
|---|---|---|
| Caption words | `M.say()` — each word rises 18px out of 10px blur at its spoken time. It greys after .7 s; keywords stay white with a Figma selection box | built by build.py |
| Hero enters | `fromTo {opacity0, scale .8, y 60, blur 14}` → normal, `expo.out` | .8–.9 s |
| Object → point → new object | old: `scale .15, blur 14, power3.in` .45 s; new: `popX` / bloom at the same point | overlap .1 s |
| Window grows from icon | `M.growFrom('#win', '#icon', t)` | .75–.8 s |
| Icon flies into the window corner | `M.fly(sel, t, {x, y, scale}, .75, 10)` — motion blur peaks mid-flight | .7–.8 s |
| A new card slides out from behind | `M.emerge('#new', '#old', t, .8, {x, y})` | .8 s, `expo.inOut` |
| The group makes room | `M.layout({'#a': {x, y}}, t, .8)` at the same moment as emerge | .8 s |
| A list item on its word | `M.list(...)` + `M.wipe(span, t)` (light fills left→right) | .4–.6 s |
| Accent | `M.bump` (scale 1.04–1.07); bad → `M.shake`; success → green ring glow (boxShadow yoyo) | .15–.3 s |
| Camera | `M.push('#world', t, d, 1.035)` across a long scene. A `y` drift follows a growing chain | whole scene |
| Scene exit | collapse into the hero of the next scene (cards are sucked into the folder) or `blur + y-50` with stagger .03 | .35–.55 s |

Never: idle wobble, springs on text, two tweens on the same property at the same time (`bump` then `camera` → put the bump first), `Math.random`, infinite repeats.

## 5. Сборка и проверка
1. `build.py`:
   - KEYS: one anchor per hero beat and per list item;
   - KEYW: the words that get the box;
   - FIX: display spellings (Клод → Claude, виспер → Whisper);
   - GROUP_MIN 4 (short caption lines);
   - SFX on the same anchors (pop / click for items, whoosh for scene moves, impact for turns, riser → chord on the payoff).
2. The hook runs on every save. Then:
   - `npx hyperframes lint`;
   - `npx hyperframes snapshot . --at <one time per row of the монтажный лист>`;
   - look at every frame: overlap, z-order (a flying icon must be above the window: `z-index`), upside-down arc text, empty space at the bottom of cards.
3. Render at 60 fps. Check the duration, loudness and black frames, look at 8–12 frames from the mp4, and note what was not checked by ear.

## 6. После одобрения
A new technique the user liked → note it in `память/РЕШЕНИЯ.md` and reuse it in the next reel (the plugin files themselves are read-only; the user can fork the repo to change the system).
Anything rejected → `память/РЕШЕНИЯ.md`.
