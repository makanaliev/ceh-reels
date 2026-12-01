---
name: mo-setup
description: First-time setup of Motion Styles in the user's folder: check Node, Python, ffmpeg, HyperFrames and faster-whisper, install what is missing (with the user's OK), create the `память/` folder and fill in the author's rules by asking a few questions. Use when the user says "настрой Motion Styles", "установи Motion Styles", "настрой систему", "первый запуск", "настрой систему цеха" (old phrase), or when `mo-video` finds no `память/` folder.
---

# Motion Styles: первая настройка

PLUGIN = the folder two levels above this skill's base directory. Talk in Russian, simply. Most users are not programmers: YOU install everything yourself. Never send the user to a website to download something. Ask ONE time for the whole list («Поставлю вот это, ок?»), then run the installs one by one and report «готово / не вышло» in one short line each.

## 1. Check the tools
Detect the OS first (`uname -s` or `$env:OS`). Run each check and show a short table «есть / нет»:

| Что | Проверка | Windows (winget) | Mac (brew) | Linux (apt) |
|---|---|---|---|---|
| Node.js 22+ | `node -v` | `winget install -e --id OpenJS.NodeJS.LTS` | `brew install node` | `sudo apt install -y nodejs npm` (or NodeSource for 22+) |
| Python 3.10+ | `python --version` (Mac/Linux: `python3`) | `winget install -e --id Python.Python.3.12` | `brew install python` | `sudo apt install -y python3 python3-pip` |
| ffmpeg | `ffmpeg -version` | `winget install -e --id Gyan.FFmpeg` | `brew install ffmpeg` | `sudo apt install -y ffmpeg` |
| HyperFrames | `npx -y hyperframes --version` | `npm i -g hyperframes` | same | same |
| faster-whisper | `python -c "import faster_whisper, librosa"` | `python -m pip install faster-whisper librosa` | `python3 -m pip install …` | same |
| HyperFrames skills | `hyperframes` skill is in the available skills list | `npx -y skills add heygen-com/hyperframes` | same | same |

Rules:
- Add `--accept-source-agreements --accept-package-agreements` to winget only after the user said «ок» to the list (that «ок» is their consent to the licences; say so in the question).
- No `brew` on Mac → install Homebrew first with the official one-line command from brew.sh, after the user's OK.
- After winget installs Node/Python/ffmpeg the current terminal does not see them yet: on Windows refresh PATH (`$env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User')`) or call them by full path; if that fails, ask the user to restart Claude Code once and say «настрой систему» again (the checks will skip what is already there).
- `sudo` needs the user's password: never type it. Ask the user to run that one line in their terminal.
- The HyperFrames skills (`hyperframes`, `hyperframes-cli`, `hyperframes-registry`, `gsap`) come from the official repo heygen-com/hyperframes and update there, so they are installed from it, not copied into this plugin. They give Claude the full HyperFrames reference; the system works without them, but worse.
- Whisper downloads its speech model (~1.5 GB, `medium`) on the first transcription. Warn the user once.

Finish with a check run of the whole table: everything «есть» → go on.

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
Show the style covers (`node PLUGIN/system/tools/new-reel.mjs --styles` lists them with their cover paths) and say in one line each what it is for. The user may pick a default now or later. Then offer: «Делаем первый ролик?» and hand over to `mo-video`.
