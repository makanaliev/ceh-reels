"""Local, free transcription with word timestamps (faster-whisper).

Usage: python transcribe.py <audio> [out.json] [model] [lang]
Install once: pip install faster-whisper librosa
Writes {"text": ..., "segments": [...], "words": [{"text","start","end"}]} and prints the text.
"""
import json
import sys

from faster_whisper import WhisperModel

audio = sys.argv[1]
out = sys.argv[2] if len(sys.argv) > 2 else None
model_name = sys.argv[3] if len(sys.argv) > 3 else "medium"
lang = sys.argv[4] if len(sys.argv) > 4 else "ru"

import librosa  # decode via librosa: older av builds break faster-whisper's own decoder

samples, _ = librosa.load(audio, sr=16000, mono=True)
model = WhisperModel(model_name, device="cpu", compute_type="int8")
segments, _ = model.transcribe(samples, language=lang, word_timestamps=True, vad_filter=True)

segs, words = [], []
for s in segments:
    segs.append({"start": round(s.start, 2), "end": round(s.end, 2), "text": s.text.strip()})
    for w in s.words or []:
        words.append({"text": w.word.strip(), "start": round(w.start, 3), "end": round(w.end, 3)})

text = " ".join(s["text"] for s in segs)
if out:
    with open(out, "w", encoding="utf-8") as f:
        json.dump({"text": text, "segments": segs, "words": words}, f, ensure_ascii=False, indent=2)
sys.stdout.reconfigure(encoding="utf-8")
for s in segs:
    print(f"[{s['start']:6.1f}-{s['end']:6.1f}] {s['text']}")
