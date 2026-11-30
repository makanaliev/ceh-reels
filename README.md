# ceh-reels · Claude Code монтирует рилсы за вас

[![Лицензия: MIT](https://img.shields.io/badge/лицензия-MIT-blue.svg)](LICENSE)
[![Claude Code](https://img.shields.io/badge/для-Claude_Code-d97757.svg)](https://claude.com/claude-code)
[![Telegram](https://img.shields.io/badge/Telegram-janclaude__ai-26a5e4.svg)](https://t.me/janclaude_ai)

*English: a free Claude Code plugin that turns your script and voiceover into a finished vertical reel (1080×1920, 60 fps) with word-synced captions, glass cards and chrome icons.*

![Демо: слова в такт речи, стеклянные карточки, плавная камера](docs/demo.gif)

Вы пишете текст и записываете голос, Claude собирает ролик: слова появляются в такт речи, карточки и иконки вырастают друг из друга, камера едет без склеек. Правите словами, система запоминает ваш вкус и дальше делает так же.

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
| **Визуал** | цвета, шрифты, плашки (стекло, карточки, списки, чат) и приёмы движения. Две темы: светлая и тёмная «живая система» |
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
  visual/      tokens.css · components.css · moves.js · ВИЗУАЛ.md (какая плашка когда)
  template/    заготовка ролика: template.tpl, build.py, шрифты, звуки, 3D-эмодзи, хром-иконки, логотипы
  tools/       new-reel.mjs · check-reel.mjs · transcribe.py · voice-receiver.py · генераторы звуков
  memory-template/   пустые файлы памяти, копируются к вам при первом запуске
```

## Хотите поменять систему под себя

Сделайте форк репозитория, правьте `system/visual/` и ставьте плагин из своего форка.

## Лицензии

Код системы — MIT. Основа сделана на базе Herk Edit Kit (Nate Herk, MIT), HyperFrames (Apache-2.0), GSAP (стандартная бесплатная лицензия). Шрифты Onest и JetBrains Mono — SIL OFL. 3D-эмодзи — Microsoft Fluent Emoji (MIT). Логотипы — Simple Icons (CC0), товарные знаки принадлежат владельцам. Звуки синтезированы скриптами из `system/tools/sfx`. Подробно: [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
