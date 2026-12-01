"""Motion Styles · стиль Red Grid · сборка: vraw.json (слова озвучки) + template.tpl -> index.html.
Подписи не караоке: куски КАПСОМ по центру, кусок меняется на кусок, слова внутри появляются в такт речи.
Меняешь только блок НАСТРОЙКИ. Запуск из папки ролика:  python build.py
"""
import json, os, re, shutil, sys, wave

# ===================== НАСТРОЙКИ =====================
TITLE = "Название ролика"
# Ключевые моменты: имя -> начало слова (ищется по порядку, после предыдущего найденного)
KEYS = [("seven", "7"), ("w1", "найти"), ("back", "а"), ("p1", "первое"), ("cta", "подпишись")]
# Белые сцены: (ключ начала, ключ конца). Всё остальное время фон красный.
WHITE = [("w1", "back")]
# Где стоят подписи с какого ключа: mid — по центру над большой цифрой, low — внизу (1195), top — сверху, end — 1400
ZONES = [(None, "mid"), ("p1", "low"), ("cta", "top")]
# Куски подписи: None = автоматически (до CHUNK_WORDS слов, рвём на знаках препинания).
# Ручной вариант, как в ролике 18: [(сколько слов, зона или None, как показать или None, или "" = скрыть), ...]
CHUNKS = None
CHUNK_WORDS = 3
FIX = {"клод": "Claude", "Клод": "Claude"}   # как распозналось -> как показать
# Подписи из букв: (id блока в template.tpl, текст, ключ, задержка от ключа)
LABELS = [("lb1", "Текст → голос → ролик", "p1", .4)]
LSTEP = .045                                  # шаг между буквами, с
TAIL = 2.8                                    # секунд после последнего слова
# Звуки (v3 ролика 18: «перебор звуков, неприятно» -> 6–10 мягких акцентов, без щелчков на буквах и плитках).
# Файлы: assets/sfx_el/*_s.wav — impact, whoosh, logo, pop, card, swap, success.
def SFX(C):
    s = []
    T = lambda n, t, v: s.append(("sfx_el/" + n + "_s", t, v))
    T("impact", C["seven"] - .03, .24)        # падает большая цифра
    T("whoosh", C["w1"] - .2, .14)            # в белую сцену
    T("whoosh", C["back"] - .2, .14)          # обратно в красную
    T("whoosh", C["p1"] - .2, .12)            # пункт 1
    T("logo", C["cta"] - .17, .3)             # большое слово в конце
    return s
# =====================================================

if not os.path.exists("assets/fonts/Bahnschrift.ttf"):   # шрифт Windows: берём с компьютера, в плагин не кладём
    win = os.path.join(os.environ.get("WINDIR", "C:/Windows"), "Fonts", "bahnschrift.ttf")
    if os.path.exists(win):
        os.makedirs("assets/fonts", exist_ok=True); shutil.copy(win, "assets/fonts/Bahnschrift.ttf")
    else:
        print("Нет Bahnschrift (только в Windows): заголовки будут узким системным шрифтом")

RAW = json.load(open("vraw.json", encoding="utf-8"))["words"]
toks = []
for w in RAW:
    t = w["text"].strip()
    if not t:
        continue
    if toks and t.startswith("-"):
        toks[-1]["text"] += t; toks[-1]["end"] = w["end"]; continue
    toks.append(dict(text=t, start=round(w["start"], 3), end=round(w["end"], 3)))
norm = lambda s: re.sub(r"[^\w]", "", s.lower().replace("ё", "е"))
pos = 0


def find(*pre):
    global pos
    for i in range(pos, len(toks)):
        if any(norm(toks[i]["text"]) == norm(p) or (len(norm(p)) > 2 and norm(toks[i]["text"]).startswith(norm(p))) for p in pre):
            pos = i + 1
            return toks[i]["start"]
    sys.exit(f"Слово не найдено: {pre} (после слова №{pos}). Проверь KEYS и vraw.json")


C = {k: find(*p) for k, *p in KEYS}
VEND = toks[-1]["end"]
END = round(VEND + TAIL, 2)
C["END"] = END
WH = [[round(C[a] - .1, 3), round(C[b] - .1, 3)] for a, b in WHITE]
ZT = [(C[k] - .15 if k else -1, z) for k, z in ZONES]

if CHUNKS is None:                            # авто: до CHUNK_WORDS слов, рвём после знаков препинания и на ключах
    starts = {C[k] for k, *_ in KEYS}
    CHUNKS, n = [], 0
    for i, t in enumerate(toks):
        if n and t["start"] in starts:
            CHUNKS.append((n, None, None)); n = 0
        n += 1
        if n >= CHUNK_WORDS or t["text"][-1:] in ".,!?:—":
            CHUNKS.append((n, None, None)); n = 0
    if n:
        CHUNKS.append((n, None, None))
if sum(c[0] for c in CHUNKS) != len(toks):
    sys.exit(f"CHUNKS покрывают {sum(c[0] for c in CHUNKS)} слов, а в озвучке {len(toks)}: " + " ".join(t['text'] for t in toks))

CAPS, i = [], 0
clean = lambda s: re.sub(r"[.,!?«»:]", "", s).upper()
for ci, (n, zone, show) in enumerate(CHUNKS):
    part = toks[i:i + n]; i += n
    if show == "":
        continue
    words = show.split() if show else [FIX.get(t["text"].strip(".,!?:"), t["text"]) for t in part]
    times = [t["start"] for t in part]
    if len(words) != len(times):
        times = [times[min(k, len(times) - 1)] for k in range(len(words))]
    a = times[0]
    if not zone:
        zone = "white" if any(x <= a < y for x, y in WH) else [z for t0, z in ZT if t0 <= a][-1]
    spans = " ".join(f'<span class="w" data-t="{tt:.3f}">{clean(w)}</span>' for w, tt in zip(words, times))
    CAPS.append(f'<div class="cap z-{zone}" id="c{ci}" data-a="{a:.3f}">{spans}</div>')
for k in range(len(CAPS)):                    # конец куска = начало следующего
    nxt = re.search(r'data-a="([\d.]+)"', CAPS[k + 1]).group(1) if k + 1 < len(CAPS) else f"{END}"
    CAPS[k] = CAPS[k].replace('class="cap', f'data-b="{nxt}" class="cap', 1)

LBL = {}
for lid, text, key, d in LABELS:
    t0, sp = C[key] + d, []
    for j, ch in enumerate(text):
        sp.append('<span class="sp"> </span>' if ch == " " else f'<span class="L" data-t="{t0 + j * LSTEP:.3f}">{ch}</span>')
    LBL[f"__{lid.upper()}__"] = "".join(sp)

lanes = {k: 0.0 for k in range(6, 10)}
last_t, AUD = -1.0, []
for n, (name, t, vol) in enumerate(sorted(SFX(C), key=lambda x: x[1]), 1):
    t = max(0.0, round(t, 3))
    try:
        with wave.open(f"assets/{name}.wav") as wf:
            dur = round(wf.getnframes() / wf.getframerate(), 3)
    except (FileNotFoundError, wave.Error):
        print("нет звука:", name); continue
    if t - last_t < .22:
        print("звук пропущен (слишком близко к прошлому):", name, t); continue
    lane = next((k for k, free in lanes.items() if free <= t), None)
    if lane is None:
        print("звук пропущен (нет свободной дорожки):", name, t); continue
    last_t = t; lanes[lane] = t + dur + .01
    AUD.append(f'<audio id="fx{n}" class="clip" src="assets/{name}.wav" data-start="{t:.3f}" data-duration="{dur}" data-track-index="{lane}" data-volume="{vol}"></audio>')

html = open("template.tpl", encoding="utf-8").read()
rep = {"__TITLE__": TITLE, "__CAPS__": "\n".join(CAPS), "__AUDIO__": "\n".join(AUD), "__END__": f"{END}",
       "__CUES__": json.dumps(C), "__WHITE__": json.dumps(WH), "__VDUR__": f"{VEND + .4:.2f}", **LBL}
for k, v in rep.items():
    html = html.replace(k, v)
open("index.html", "w", encoding="utf-8").write(html)
print("END", END, "кусков подписи:", len(CAPS), "звуков:", len(AUD))
print({k: round(v, 2) for k, v in C.items()})
