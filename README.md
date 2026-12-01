# ceh-reels · Claude Code монтирует рилсы за вас

[![Лицензия: MIT](https://img.shields.io/badge/лицензия-MIT-blue.svg)](LICENSE)
[![Claude Code](https://img.shields.io/badge/для-Claude_Code-d97757.svg)](https://claude.com/claude-code)
[![Telegram](https://img.shields.io/badge/Telegram-janclaude__ai-26a5e4.svg)](https://t.me/janclaude_ai)

*English: a free Claude Code plugin that edits vertical reels (1080×1920, 60 fps) from your script and voiceover, in the editing style you pick. [Jump to English](#english)*

<p align="center"><img src="docs/styles.gif" width="100%" alt="Один и тот же текст в двух стилях: слева Dark Glass (тёмный, стекло, слова по центру), справа Soft Paper (бумага, заголовок с таблеткой, субтитры внизу)"></p>
<p align="center"><sub>один и тот же текст и голос · слева <b>Dark Glass</b> · справа <b>Soft Paper</b></sub></p>

Вы пишете текст и записываете голос, выбираете стиль, Claude собирает ролик: слова в такт речи, карточки, звуки, переходы. Правите словами, система запоминает ваш вкус и дальше делает так же.

## Стили

Скажите Claude **«покажи стили»** — он покажет обложки и спросит, какой взять. Или сразу: **«сделай ролик в стиле Soft Paper про …»**.

| | Стиль | Что получится | Для чего |
|---|---|---|---|
| <img src="system/styles/dark-glass/cover.png" width="140"> | **Dark Glass** | тёмный экран, слова по центру из размытия, стеклянные карточки, хром-иконки, камера без склеек | «как это устроено», ролики про ИИ и технологии |
| <img src="system/styles/soft-paper/cover.png" width="140"> | **Soft Paper** | тёплая бумага, огромный заголовок с тёмной таблеткой, белая карточка, субтитры внизу, сцены как страницы | советы, цифры, «было → стало», сравнения |

Стиль — это не только цвет: где стоит текст, как идут подписи, как сменяются сцены, какие карточки. Цвет внутри стиля меняется просьбой: «сделай светлее», «акцент оранжевый». Новые стили добавляются в `system/styles/` — следите за обновлениями.

## Быстрый старт

В Claude Code введите по очереди:

```
/plugin marketplace add makanaliev/ceh-reels
/plugin install ceh-reels@ceh-reels
```

Откройте пустую папку и напишите: **«настрой систему цеха»**. Потом: **«сделай новый ролик про …»**.

Плагин бесплатный. Сам Claude Code нужен свой (платная подписка). Подробные требования ниже.

Новости, материалы и примеры роликов: [Telegram @janclaude_ai](https://t.me/janclaude_ai).

## Что внутри

Это не один скилл, а система из четырёх частей:

| Часть | Что внутри |
|---|---|
| **Стили** | готовые стили монтажа на выбор (сейчас Dark Glass и Soft Paper): у каждого свои подписи, сетка кадра, карточки и переходы |
| **Визуал** | общие цвета, шрифты, плашки и приёмы движения, на которых построены стили |
| **Скиллы** | `ceh-setup` (первая настройка), `ceh-reel` (ролик от темы до рендера), `ceh-montazh` (сцены) |
| **Хук** | автопроверка после каждой правки: ловит внешние ссылки, случайность в анимации, неподключённый таймлайн, вылезание под интерфейс Instagram |
| **Память** | папка `память/` у вас: правила, что одобрено и отвергнуто, технические уроки, статус роликов. Система запоминает ваш вкус |

## Как работает

1. **Текст** — сценарий ролика.
2. **Озвучка** — ElevenLabs или свой голос на телефон.
3. **Разметка** — Whisper (бесплатно, на вашем компьютере) отмечает время каждого слова.
4. **Сборка** — каждое движение привязано к слову озвучки.
5. **Проверка** — хук, линтер, кадры, рендер.
6. **Правки** — вы пишете список, Claude правит и сохраняет новую версию.

## Установка

В Claude Code (в терминале или в приложении) введите по очереди:

```
/plugin marketplace add makanaliev/ceh-reels
/plugin install ceh-reels@ceh-reels
```

Потом откройте пустую папку для роликов и напишите Claude: **«настрой систему цеха»**. Он проверит, что всё нужное установлено, создаст папку `память/` и задаст 4 вопроса про ваш блог.

Дальше просто: **«сделай новый ролик про …»**.

## Что нужно на компьютере

| Программа | Зачем |
|---|---|
| [Node.js](https://nodejs.org) 22+ | HyperFrames и скрипты системы |
| [Python](https://python.org) 3.10+ | сборка ролика и Whisper |
| [ffmpeg](https://ffmpeg.org) | звук и проверка готового видео |
| [HyperFrames](https://github.com/heygen-com/hyperframes) | превращает HTML-сцены в видео |
| faster-whisper | разметка слов (`pip install faster-whisper librosa`) |

Не знаете, как ставить? Скилл `ceh-setup` проверит и подскажет по шагам.

## Что лежит в плагине

```
skills/        ceh-setup · ceh-reel · ceh-montazh
hooks/         автопроверка после каждой правки
system/
  styles/      стили монтажа: dark-glass/ · soft-paper/ (STYLE.md, шаблон, обложка, превью) · СТИЛИ.md
  visual/      tokens.css · components.css · moves.js · paper.css/js · ВИЗУАЛ.md (какая плашка когда)
  template/    общие файлы ролика: шрифты, звуки, 3D-эмодзи, хром-иконки, логотипы
  tools/       new-reel.mjs · check-reel.mjs · transcribe.py · voice-receiver.py · генераторы звуков
  memory-template/   пустые файлы памяти, копируются к вам при первом запуске
```

## Хотите поменять систему под себя

Сделайте форк репозитория, правьте `system/visual/` или добавьте свой стиль в `system/styles/` (как — в [СТИЛИ.md](system/styles/СТИЛИ.md)) и ставьте плагин из своего форка.

## Лицензии

Код системы — MIT. Основа сделана на базе Herk Edit Kit (Nate Herk, MIT), HyperFrames (Apache-2.0), GSAP (стандартная бесплатная лицензия). Шрифты Onest и JetBrains Mono — SIL OFL. 3D-эмодзи — Microsoft Fluent Emoji (MIT). Логотипы — Simple Icons (CC0), товарные знаки принадлежат владельцам. Звуки синтезированы скриптами из `system/tools/sfx`. Подробно: [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).


## English

**ceh-reels** is a free [Claude Code](https://claude.com/claude-code) plugin that edits vertical reels for you. You write a script and record (or generate) a voiceover; Claude transcribes it locally with Whisper, builds every scene on the spoken words with [HyperFrames](https://github.com/heygen-com/hyperframes), checks it with a hook after every edit and renders 1080×1920 at 60 fps.

**Pick a style.** Ask *"show me the styles"*, or say *"make a reel in Soft Paper about …"*:
- **Dark Glass**: dark grid, centred word-by-word captions, glass cards, chrome icons, one continuous camera.
- **Soft Paper**: warm paper, a huge headline with a dark pill, one white card per scene, captions at the bottom, page-turn transitions.

**It remembers your taste.** Approvals, rejections and lessons go into a `память/` (memory) folder in your project, so the next reel starts where the last one ended.

**Install** (inside Claude Code):
```
/plugin marketplace add makanaliev/ceh-reels
/plugin install ceh-reels@ceh-reels
```
Then open an empty folder and say *"настрой систему цеха"* (set up the workshop). The skills talk Russian by default; ask Claude to answer in English and it will.
