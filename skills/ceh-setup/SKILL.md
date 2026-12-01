---
name: ceh-setup
description: First-time setup of «Система цеха» in the user's folder: check Node, Python, ffmpeg, HyperFrames and faster-whisper, install what is missing (with the user's OK), create the `память/` folder and fill in the author's rules by asking a few questions. Use when the user says "установи систему цеха", "настрой цех", "первый запуск", or when `ceh-reel` finds no `память/` folder.
---

# Система цеха: первая настройка

PLUGIN = the folder two levels above this skill's base directory. Talk in Russian, simply. Most users are not programmers: explain each install in one line before running it, and ask before installing anything.

## 1. Check the tools
Run each and report a short table «есть / нет»:

| Что | Проверка | Если нет |
|---|---|---|
| Node.js 22+ | `node -v` | https://nodejs.org (LTS) |
| Python 3.10+ | `python --version` | https://python.org (on Windows tick «Add to PATH») |
| ffmpeg | `ffmpeg -version` | Windows: `winget install Gyan.FFmpeg`; Mac: `brew install ffmpeg` |
| HyperFrames | `npx hyperframes --version` | `npm i -g hyperframes` (or let npx fetch it) |
| faster-whisper | `python -c "import faster_whisper, librosa"` | `pip install faster-whisper librosa` |

HyperFrames' own skills (`hyperframes`, `hyperframes-cli`, `gsap`) help a lot. If they are not installed, point the user to the install steps in https://github.com/heygen-com/hyperframes and explain them in one line. The system works without them, just with fewer hints.

## 2. Create the memory
From the user's working folder: `node PLUGIN/system/tools/new-reel.mjs --init`. It creates `память/` with ПРАВИЛА, РЕШЕНИЯ, УРОКИ, СТАТУС.

## 3. Fill in ПРАВИЛА.md
Ask at most 4 short questions, one message:
1. О чём блог и для кого?
2. Какой призыв в конце ролика (например «напишите в директ слово X»)?
3. Озвучка: ElevenLabs (какой голос) или свой голос на телефон?
4. Чего в роликах точно не должно быть?

Write the answers into the `…` lines of `память/ПРАВИЛА.md`.

## 4. Стили
Show the style covers (`node PLUGIN/system/tools/new-reel.mjs --styles` lists them with their cover paths) and say in one line each what it is for. The user may pick a default now or later. Then offer: «Делаем первый ролик?» and hand over to `ceh-reel`.
