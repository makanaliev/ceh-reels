"""Motion Styles · стиль Weave · сборка: vraw.json (слова озвучки) + template.tpl -> index.html.
Тёмный холст, белые нити, синий огонёк. Подпись сверху: слова выходят из размытия, ключевые — в синей рамке.
Меняешь только блок НАСТРОЙКИ. Запуск из папки ролика:  python build.py
Пример настроек ниже — ролик 19 «Нити» (6 смысловых сцен, 5 блоков в шаблоне).
"""
import json, re, sys

# ===================== НАСТРОЙКИ =====================
TITLE = "Название ролика"
# Ключевые моменты: имя -> начало слова (ищется по порядку, после предыдущего найденного)
KEYS = [("spark", "один"), ("burst", "нужно"),
        ("c1", "текст"), ("c2", "голос"), ("c3", "анимировать"), ("c4", "эффекты"), ("c5", "рамки"),
        ("c6", "звуки"), ("c7", "субтитры"), ("c8", "плашки"), ("c9", "смонтировать"),
        ("gather", "я"), ("pull", "собрал"), ("ring", "один"), ("flash", "плагин"), ("sub", "claude"),
        ("s2", "ты"), ("type", "пишешь"), ("typeEnd", "ролик"), ("fan", "выбираешь"), ("pick", "стиль"),
        ("s3", "дальше"), ("k1", "claude"), ("k2", "сам"), ("k3", "анимирует"), ("err", "ролик"), ("fix", "под"),
        ("k6", "твой"), ("k7", "голос"),
        ("s4", "ты"), ("e1", "делаешь"), ("e2", "правки"), ("e3", "дальше"), ("done", "так"),
        ("s5", "подпишись"), ("click", "ссылку")]
# Блок 1 «Пучок»: карточки на нитях. Каждая появляется ровно на своём слове: (ключ, иконка из assets/icons, слово, подпись)
# 3–9 карточек, шахматкой сверху вниз. Иконки — только настоящие (Lucide, лицензия в assets/icons).
CARDS = [("c1", "file-text", "текст", "сценарий.txt"), ("c2", "mic", "голос", "voice.wav"),
         ("c3", "wand-sparkles", "анимация", "6 сцен"), ("c4", "sparkles", "эффекты", "blur · glow"),
         ("c5", "frame", "рамки", "на словах"), ("c6", "audio-lines", "звуки", "sfx × 30"),
         ("c7", "captions", "субтитры", "78 слов"), ("c8", "layers", "плашки", "под голос"),
         ("c9", "clapperboard", "монтаж", "60 к/с")]
# Блок 3 «Код»: на каком слове зеленеет каждая строка окна. Можно сдвиг: "k3+0.26".
CODE = ["k1", "k2", "k3", "k3+0.26", "fix+0.2", "k6", "k7"]
CODE_ERR = (4, "err")          # (номер строки с 0, слово) — строка краснеет «исправляю…», зеленеет по своему времени из CODE
# Блок 4 «Правки»: на каком слове прилетает каждая правка; ролик готов на DONE
EDITS = ["e1", "e2", "e3-0.2"]
DONE = "done+0.15"
# Блок 5 «Финал»: щелчок курсора (вся стена резкая) и таблетка с названием
CLICK = "click"
PILL = "s5-0.1"
# Швы-нити между блоками: пучок вертикальных нитей справа налево открывает следующий блок
SEAMS = {"W1": "s2-0.28", "W2": "s3-0.2", "W3": "s4-0.28", "W4": "s5-0.27"}
SEAM_DUR = .7
# Фон блока 3: None = тёмный холст с нитями; или своё видео без звука, напр. "assets/stock/forest.mp4"
BG3 = None
# Стена финала: None = плитки из шаблона; или пара своих видео ("assets/wall/wall.mp4", "assets/wall/wall_blur.mp4")
WALL = None
# Слова, которые в подписи берутся в синюю рамку
KEYW = re.compile(r"^(плагин|стиль|правки)$", re.I)
FIX = {"motion": "моушн-", "клод": "Claude", "Клод": "Claude"}   # как распозналось -> как показать
GROUP_MIN = 4                  # подпись: делить на запятой, если в куске уже столько слов
TAIL = 2.8                     # секунд покоя после последнего слова
# Звуки: (файл из assets/sfx без .wav, время, громкость). 4 дорожки, наложения build.py пропускает сам.
def SFX(C):
    s = [("swish", .05, .18), ("signal", C["spark"] - .05, .12)]
    s += [("pop", C[k] - .03, .22) for k, *_ in CARDS]
    s += [("riser", C["gather"] - .35, .22), ("impact", C["flash"] - .08, .3), ("ding", C["sub"] + .02, .18)]
    s += [("whoosh", C[k] - .02, .3) for k in ("W1", "W2", "W3", "W4")]
    s += [("type", C["type"], .2), ("type", C["type"] + .55, .2), ("click", C["fan"] + .02, .35),
          ("swish", C["fan"] + .1, .3), ("ding", C["pick"] + .32, .2)]
    s += [("click", t, .2) for t in C["CODE"]] + [("signal", C["err"], .28)]
    s += [("pop", t, .2) for t in C["EDITS"]] + [("swish", t + .58, .22) for t in C["EDITS"]]
    s += [("ding", C["DONE"], .22), ("swish", C["W4"] + .5, .16), ("ding", C["PILL"], .18),
          ("click", C["CLICK"], .3), ("whoosh", C["CLICK"] + .08, .2)]
    return s
# =====================================================

RAW = json.load(open("vraw.json", encoding="utf-8"))["words"]
toks = []
for w in RAW:
    t = w["text"].strip()
    if not t:
        continue
    if toks and t in ("–", "—"):
        toks[-1]["text"] += " —"; continue
    if toks and t.startswith("-"):
        toks[-1]["text"] += t; toks[-1]["end"] = w["end"]; continue
    toks.append(dict(text=t, start=round(w["start"], 3), end=round(w["end"], 3)))
norm = lambda s: re.sub(r"[^\w]", "", s.lower().replace("ё", "е"))
pos = 0


def find(*pre):
    global pos
    for i in range(pos, len(toks)):
        if any(norm(toks[i]["text"]).startswith(norm(p)) for p in pre):
            pos = i + 1
            return toks[i]["start"]
    sys.exit(f"Слово не найдено: {pre} (после слова №{pos}). Проверь KEYS и vraw.json")


C = {k: find(*p) for k, *p in KEYS}
VEND = toks[-1]["end"]
END = round(VEND + TAIL, 2)
C["END"] = END


def at(spec):                  # "ключ" или "ключ+0.3" / "ключ-0.2" -> секунды
    m = re.match(r"^(\w+)([+-][\d.]+)?$", spec)
    if not m or m.group(1) not in C:
        sys.exit(f"Нет ключа «{spec}» — добавь его в KEYS")
    return round(C[m.group(1)] + float(m.group(2) or 0), 3)


C.update({k: at(v) for k, v in SEAMS.items()})
C["WD"] = SEAM_DUR
C["CARDS"] = [C[k] for k, *_ in CARDS]
C["CODE"] = [at(x) for x in CODE]
C["ERR"] = [CODE_ERR[0], C[CODE_ERR[1]]]
C["EDITS"] = [at(x) for x in EDITS]
C["DONE"] = max(at(DONE), C["EDITS"][-1] + 1.35)
C["CLICK"], C["PILL"] = at(CLICK), at(PILL)

# ---- блок 1: карточки на нитях, шахматкой сверху вниз ----
n = len(CARDS)
if not 3 <= n <= 9:
    sys.exit("CARDS: от 3 до 9 карточек")
step = 830 / (n - 1)
XS = [330, 620, 300, 640]
ND = []
for i, (k, ic, b, sm) in enumerate(CARDS):
    ND.append(f'<div class="nd" id="n{i}" style="left:{XS[i % 4]}px;top:{640 + i * step:.0f}px"><i class="dot"></i><div class="bx">'
              f'<div class="ic"><img src="assets/icons/{ic}.svg"></div><div><b>{b}</b><small>{sm}</small></div></div></div>')

# ---- подпись-караоке: группа = предложение (или длинный кусок до запятой) ----
groups, cur = [], []
for t in toks:
    txt = FIX.get(t["text"], t["text"])
    cur.append((t, txt))
    if txt[-1:] in ".?!" or (txt.endswith(",") and len(cur) >= GROUP_MIN):
        groups.append(cur); cur = []
if cur:
    groups.append(cur)
for gi in range(1, len(groups)):
    if groups[gi - 1][-1][1][-1:] in ".?!":
        t0, w0 = groups[gi][0]; groups[gi][0] = (t0, w0[:1].upper() + w0[1:])
HL = []
for gi, g in enumerate(groups):
    a = g[0][0]["start"] - .12
    spans = []
    for t, txt in g:
        core = txt.rstrip(".,?!— ").strip("«»")
        if KEYW.match(core):
            m = re.match(r"^(«?)(.*?)([».,?!— ]*)$", txt)
            spans.append(f'<span class="w" data-t="{t["start"]:.3f}">{m.group(1)}<span class="w k" data-t="{t["start"]:.3f}">{m.group(2)}<i></i></span>{m.group(3)}</span>')
        else:
            spans.append(f'<span class="w" data-t="{t["start"]:.3f}">{txt}</span>')
    HL.append(f'<div class="hl" id="g{gi}" data-a="{max(0, a):.3f}">{" ".join(spans)}</div>')

# ---- звуки по 4 дорожкам без наложений ----
L = {"pop": .12, "whoosh": .45, "swish": .22, "signal": .32, "ding": 1.2, "stamp": .35, "msg": .5, "chord": 2.4,
     "click": .09, "riser": 2.2, "impact": .9, "type": .6, "drill": 1.0, "motor": 1.5}
lanes = {6: 0.0, 7: 0.0, 8: 0.0, 9: 0.0}
AUD = []
for k, (name, t, vol) in enumerate(sorted(SFX(C), key=lambda x: x[1]), 1):
    t = max(0.0, round(t, 3))
    lane = next((q for q, free in lanes.items() if free <= t), None)
    if lane is None:
        print("звук пропущен (нет свободной дорожки):", name, t); continue
    lanes[lane] = t + L.get(name, 1.0) + .01
    AUD.append(f'<audio id="fx{k}" class="clip" src="assets/sfx/{name}.wav" data-start="{t:.3f}" data-duration="{L.get(name, 1.0)}" data-track-index="{lane}" data-volume="{vol}"></audio>')

# ---- длительности блоков: каждый живёт от своего шва до конца следующего шва ----
WD = SEAM_DUR
TT = {"W1": C["W1"], "W2": C["W2"], "W3": C["W3"], "W4": C["W4"],
      "D1": C["W1"] + WD + .05, "D2": C["W2"] + WD + .05 - C["W1"], "D3": C["W3"] + WD + .05 - C["W2"],
      "D4": C["W4"] + WD + .05 - C["W3"], "D5": END - C["W4"]}
TV = lambda k: f'{TT[k]:.3f}'
BG = (f'<video id="vbg3" src="{BG3}" muted playsinline data-start="{TV("W2")}" data-duration="{TV("D3")}" data-track-index="11"></video>'
      if BG3 else '')
if WALL:
    WL = (f'<video id="vwb" src="{WALL[1]}" muted playsinline data-start="{TV("W4")}" data-duration="{TV("D5")}" data-track-index="12"></video>'
          f'<div id="wls"><video id="vws" src="{WALL[0]}" muted playsinline data-start="{TV("W4")}" data-duration="{TV("D5")}" data-track-index="13"></video></div>')
else:                          # плитки строит шаблон (две копии: размытая и резкая под линзой)
    WL = '<div class="wg bl" id="wgb"></div><div id="wls"><div class="wg" id="wgs"></div></div>'

html = open("template.tpl", encoding="utf-8").read()
for k in TT:
    html = html.replace(f"__T_{k}__", TV(k))
for k, v in {"__TITLE__": TITLE, "__CARDS__": "\n    ".join(ND), "__HL__": "\n".join(HL), "__AUDIO__": "\n".join(AUD),
             "__BG3__": BG, "__BG3ON__": "1" if BG3 else "0", "__WALL__": WL, "__END__": f"{END}",
             "__CUES__": json.dumps(C), "__VDUR__": f"{VEND + .4:.2f}"}.items():
    html = html.replace(k, v)
html = html.replace('моушн-</span> <span', 'моушн-</span><span')
open("index.html", "w", encoding="utf-8").write(html)
print("END", END, "карточек:", n, "групп подписи:", len(groups))
for g in groups:
    print("  ", " ".join(x for _, x in g))
