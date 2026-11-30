---
name: ceh-reel
description: Make a vertical reel (1080×1920, 60 fps) through «Система цеха»: topic → script → voice → Whisper word timings → HyperFrames scenes built only from the system's tokens, plates and moves → hook-checked render → revision rounds → packaging. Use when the user says "новый ролик", "сделай рилс", "следующий ролик", "предложи темы", "круг правок", "правки", or wants another reel like the previous one.
---

# Система цеха: новый ролик

PLUGIN = the folder two levels above this skill's base directory. The user's working folder (cwd) holds their reels (`video-projects/`) and their memory (`память/`).
Talk to the user in Russian, simply, one step at a time. One finished result and one short question per message. Never re-ask choices that are already settled in `память/`.

## 0. Before anything
- No `память/` in cwd → this is the first run: use the `ceh-setup` skill first.
- Read, in this order:
  1. `память/ПРАВИЛА.md`: who the author is, the voice, the CTA, style, money and file rules. They override this skill.
  2. `память/РЕШЕНИЯ.md` and `память/УРОКИ.md`: what was approved or rejected, and the technical traps.
  3. `PLUGIN/system/visual/ВИЗУАЛ.md`: themes, colours, the 1080×1920 grid, the plates (`components.css`) and the moves (`moves.js`).

## 1. Новый ролик
1. **Topic.** Offer 3 one-line options (from `память/СТАТУС.md` queue or the author's niche). The user answers «беру N».
2. **Script** → `ТЕКСТ.txt`. The first sentence is a hook with a proof number, not a soft intro. Last sentence is the CTA from ПРАВИЛА.
3. **Project:** `node PLUGIN/system/tools/new-reel.mjs NN-slug` (add `--dark` for the «живая система» style). Run it from cwd.
4. **Voice** as ПРАВИЛА says:
   - ElevenLabs: the user generates it (or you do it in their logged-in browser); downloads from the in-app browser go through `python PLUGIN/system/tools/voice-receiver.py video-projects/NN-slug/voice`.
   - Own voice: the user records on a phone and drops the file into `voice/`.
   - Convert to `assets/voice.wav` with ffmpeg. If there are two takes, transcribe both and keep the clean one.
5. **Word timings:** `python PLUGIN/system/tools/transcribe.py assets/voice.wav vraw.json medium ru` (faster-whisper, local, free). Compare the text with ТЕКСТ.txt.
6. **build.py, block НАСТРОЙКИ:** TITLE, TAG, KEYS (anchor words), KEYW (words in the box), FIX (display spellings), SFX.
7. **Scenes** in `template.tpl`: use the `ceh-montazh` skill. ONLY system plates and moves. If something is missing, write it in the reel's own `<style>` and tell the user.
8. **Build and check:**
   - `python build.py`. The PostToolUse hook `check-reel.mjs` runs after every edit of template.tpl / index.html / build.py: fix every ✗.
   - `npx hyperframes lint`
   - `npx hyperframes snapshot . --at …` and look at every beat.
   - `npx hyperframes render . --fps 60 --quality high --output renders/NN-slug-v1.mp4`
   - check duration, loudness (about −16 LUFS, peak ≤ −1 dBTP via ffmpeg `loudnorm`), black frames, 6–9 frames from the mp4.
   - write `VERIFY.md`, including what was NOT checked (for example, by ear).

## 2. Круг правок
1. The user writes a list. Copy each item into `VERIFY.md` as «правка → что сделал».
2. Change only what was asked. Keep the structure.
3. After the edits: hook, lint, frames of the changed places, a new render with a new name (`v2`, `v3`).
4. A general lesson («подписи не поверх карточек») → `память/УРОКИ.md`. A taste decision → `память/РЕШЕНИЯ.md`.

## 3. Звук
- Sounds: `assets/sfx/*.wav` (pop, whoosh, swish, ding, click, impact, riser, chord, msg, signal, stamp, type, drill, motor). All synthesized, free to use.
- They go into `SFX(C)` in build.py, tied to words. build.py spreads them over 4 tracks.
- The voice leads: sounds at 0.25–0.4 volume.

## 4. Концовка
- The last scene is the CTA (chat bubbles `.bub` or a pill «напишите слово …»).
- 2–3 s of rest after the last word (`TAIL` in build.py), so the reel does not cut off.

## 5. Упаковка
1. Copy the final render to `готовые-ролики/Ролик_NN_Название.mp4`.
2. Post caption → `ОПИСАНИЕ.txt` (2 variants).
3. Add a line to `память/СТАТУС.md`.
4. The author publishes it themself. Never upload anywhere.
