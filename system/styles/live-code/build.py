"""Motion Styles · стиль Live Code · сборка: vraw.json + template.tpl -> index.html + assets/sfx_mix.wav + assets/music_bed.wav
Весь текст ролика печатается кодом в редакторе по словам озвучки, камера плывёт за курсором.
Запуск из папки ролика:  python build.py      (нужны numpy и scipy, ffmpeg — для музыки)
Меняешь только блок НАСТРОЙКИ. Пример внутри — ролик 23 «Пять фишек плагина».

Разметка строк кода (CODE):
  [k:текст] ключевое слово (красный) · [s:текст] строка (жёлтая) · [m:текст] метод (синий)
  [pb:..] [py:..] [pg:..] пилюли синяя / жёлтая / зелёная
  ! после класса ([s!:"..."]) — это печатает жёлтый курсор «ты» (слова в кавычках, которые говорит зритель)
  строка с // — комментарий (серый)
Слова кода сами привязываются к словам озвучки по порядку. Слова, которых нет в озвучке («=», «фишка(»), печатаются сразу следом.
Строки до ~26 знаков: камера сама едет за курсором, длинная строка уходит за край кадра.
"""
import json, re, sys, wave, math, os, subprocess
import numpy as np

# ===================== НАСТРОЙКИ =====================
TITLE = "Пять фишек плагина"
TAB = "plugin.js"                       # имя вкладки редактора
TAIL = 2.8                              # секунд после последнего слова
CODE = r"""
// я собрал плагин,
// и теперь клод сам
[m:делает](такие.[pb:ролики],
  под: [py:мой.голос]);
[k:внутри] = [s:5] фишек;
[k:let] пятая =
  [py:самая.важная];

первая = [k:фишка](
  [s:"настройка"]);
[m:пишешь](
  [s!:"настрой систему"]);
клод.[m:сам].[m:ставит](
  [pb:всё], что.[pg:нужно]);

вторая = [k:фишка](
  [s:"сценарий"]);
он.[m:предлагает](
  [s:3].темы);
ты.[m:выбираешь]();
он.[m:пишет](текст,
  с: [py:хуком]);

третья = [k:фишка](
  [s:"анимация под голос"]);
каждое.[m:движение]
  .[m:стоит](на.[pb:своём.слове]);
[m:сказал]([s!:"три"]) =>
  [m:выскочила]([py:цифра]);

четвёртая = [k:фишка](
  [s:"правки словами"]);
[m:говоришь](
  [s!:"сделай крупнее"]);
и.[m:дальше].он.[m:делает](
  [pg:так.же]);

// и пятая, самая важная
пятая = [k:фишка](
  [s:"стили"]);
[m:выбираешь]([pb:стиль]),
и.весь.ролик.[m:собирается](
  в.[py:нём]);
// этот ролик, кстати,
// тоже [pg:новый.стиль]

[m:подпишись](); // чтобы
// не пропустить новые стили
[m:напиши](в.комментариях,
  [s!:"плагин"]);
"""
# Пункты: (слово начала пункта, слово карточки, заголовок, подпись моно, строка «что делает», эмодзи из assets/emoji, значок или "")
# 3–6 пунктов. Каждый: наезд камеры → карточка на закате → карточка летит в слот вокруг шара → цепочка, счётчик N/всего → назад в код.
BLOCKS = [
    ("первая", "настройка", "Настройка", "«настрой систему»", "Клод сам ставит всё нужное", "gear", ""),
    ("вторая", "сценарий", "Сценарий", "3 темы → текст", "выбираешь тему, он пишет текст", "memo", ""),
    ("третья", "анимация", "Анимация", "под твой голос", "каждое движение — на своём слове", "clapper_board", ""),
    ("четвертая", "правки", "Правки словами", "«сделай крупнее»", "дальше он делает так же", "speech_balloon", ""),
    ("пятая", "стили", "Стили", "Dark Glass · Soft Paper · Red Grid", "весь ролик собирается в нём", "artist_palette", "★ самая важная"),
]
ORB = "claude"                          # подпись шара
READY = "Клод готов делать ролики"      # надпись, когда подключены все пункты ("" — без неё)
POP = [("выскочила", "3")]              # на слове над кодом выскакивает большая жёлтая плашка с текстом
GROW = ["крупнее"]                      # слово из кода, которое растёт, когда его говорят
PULL = ("этот", "подпишись")            # камера отъезжает и показывает весь код (слово начала, слово возврата) или None
CTA = dict(word="напиши", typed="плагин", send="ссылку",      # окно комментария в конце или None
           title="Написать в комментариях?", sub="пришлю ссылку на плагин")
MUSIC = "house-vibez"                   # фоновая музыка assets/mx/<имя>.mp3 (Mixkit) или None
MUSIC_LEVEL = .2                        # громкость музыки (под голосом она ещё сама приседает)
# =====================================================

RAW = json.load(open("vraw.json", encoding="utf-8"))["words"]
norm = lambda s: re.sub(r"[^\w]", "", s.lower().replace("ё", "е"))
W = [dict(n=norm(w["text"]), s=w["start"], e=w["end"]) for w in RAW if norm(w["text"])]
VEND = RAW[-1]["end"]
END = round(VEND + TAIL, 2)


def word_at(word, after=0.0):
    for w in W:
        if w["s"] >= after - 1e-6 and w["n"].startswith(norm(word)):
            return w
    sys.exit(f"Слово не найдено: {word} после {after:.2f} с. Проверь настройки и vraw.json")


# ---------- код: разбор разметки и время каждой буквы ----------
wp, clock, LINES = 0, 0.0, []
for raw in CODE.strip("\n").split("\n"):
    comment = raw.lstrip().startswith("//")
    toks, pos = [], 0
    for m in re.finditer(r"\[(\w+)(!?):(.*?)\]", raw):
        if m.start() > pos:
            toks.append(("c" if comment else "p", "", raw[pos:m.start()]))
        toks.append((m.group(1), m.group(2), m.group(3)))
        pos = m.end()
    if pos < len(raw):
        toks.append(("c" if comment else "p", "", raw[pos:]))
    line = []
    for cls, who, text in toks:
        tok = dict(x="", c=cls, w=who, t=[])
        for piece in re.findall(r"\w+|\s+|[^\w\s]+", text):
            n = norm(piece)
            t0 = t1 = None
            if n:
                for k in range(wp, min(wp + 4, len(W))):
                    if W[k]["n"] == n or (len(n) > 3 and W[k]["n"].startswith(n[:4])):
                        t0, t1 = W[k]["s"], W[k]["e"]; wp = k + 1; break
            if t0 is None:
                t0, per = clock, .028
            else:
                t0 = max(t0, clock)
                per = min(.07, max(.025, (max(t1, t0 + .12) - t0) / max(1, len(piece))))
            times = [round(t0 + i * per, 3) for i in range(len(piece))]
            clock = times[-1] + .005 if times else clock
            if piece.isspace():
                times = [round(t0, 3)] * len(piece)
            tok["x"] += piece; tok["t"] += times
        line.append(tok)
    LINES.append(line)

# ---------- пункты: время переходов ----------
BL, after = [], 0.0
for i, (w0, wc, title, sub, desc, icon, badge) in enumerate(BLOCKS):
    a = word_at(w0, after)
    c = word_at(wc, a["s"])
    last = i == len(BLOCKS) - 1
    t0 = round(c["s"] - .12, 3)                       # наезд в карточку
    t1 = round(t0 + .6 + (1.05 if last else .82), 3)  # карточка летит в слот
    land = round(t1 + .55, 3)
    conn = round(land + .08, 3)                       # цепочка к шару
    t2 = round(conn + (1.25 if last else .72), 3)     # назад в код
    BL.append(dict(i=i, a=a["s"], t0=t0, t1=t1, land=land, conn=conn, t2=t2,
                   title=title, sub=sub, desc=desc, icon=icon, badge=badge))
    after = t2
hidden = [(b["t0"] + .3, b["t2"]) for b in BL]        # когда код спрятан за карточкой


def visible_at(t):  # эффект на слове не ставим, пока код за карточкой: переносим на возврат
    for a, b in hidden:
        if a - .3 <= t < b:
            return b + .12
    return t


C = dict(END=END)
POPS = [dict(text=txt, t=visible_at(word_at(w)["s"])) for w, txt in POP]
GROWS = [dict(w=w, t=visible_at(word_at(w)["s"])) for w in GROW]
if PULL:
    C["pull"] = word_at(PULL[0], BL[-1]["a"] if BL else 0)["s"]
    C["back"] = word_at(PULL[1], C["pull"])["s"]
if CTA:
    C["dlg"] = word_at(CTA["word"], C.get("back", BL[-1]["t2"] if BL else 0))["s"]
    C["plg"] = word_at(CTA["typed"], C["dlg"])["s"]
    C["send"] = word_at(CTA["send"], C["plg"])["s"]
    hidden.append((C["dlg"] + .3, END + 1))

# ---------- камера: едет за курсором, наезды, наклоны (считается здесь, страница только читает кадр) ----------
FPS, FS, LH = 60, 66, 96
CW = FS * .6                          # ширина буквы JetBrains Mono
NF = int(END * FPS) + 2
ev = []
for r, line in enumerate(LINES):
    col = 0
    for tok in line:
        for ch, t in zip(tok["x"], tok["t"]):
            col += 1
            if ch.strip():
                ev.append((t, col * CW, r * LH))
ev.sort()
tx, ty = np.zeros(NF), np.zeros(NF)
k, cx, cy = 0, 330.0, 0.0
for f in range(NF):
    while k < len(ev) and ev[k][0] <= f / FPS:
        cx, cy = max(330.0, ev[k][1] - 130), ev[k][2]; k += 1
    tx[f], ty[f] = cx, cy


def spring(target, w):               # плавное догоняние без перелёта
    out = np.zeros_like(target); x = target[0]; v = 0.0; sub = 4; dt = 1 / FPS / sub
    for f in range(len(target)):
        for _ in range(sub):
            v += (w * w * (target[f] - x) - 2 * w * v) * dt; x += v * dt
        out[f] = x
    return out


camx, camy = spring(tx, 5.0), spring(ty, 6.5)
ANG = [(-7, -20, 6), (-5, -16, -5), (-9, -22, 8), (-5.5, -17, -6), (-8, -21, 5), (-6, -18, 4)]
ang = lambda i: ANG[i % len(ANG)]
K = [(0, .8, -11, -25, 10), (min(6.2, BL[0]["a"] - .2) if BL else 6.2, 1.0, *ang(0))]
for i, b in enumerate(BL):
    an, nx = ang(i), ang(i + 1)
    K += [(b["a"] - .05, 1.03, *an), (b["a"] + .5, 1.14, *an), (b["t0"] + .7, 1.16, *an), (b["t2"] - .05, 1.0, *nx)]
    if i < len(BL) - 1:
        K.append((BL[i + 1]["a"] - .1, 1.05, *nx))
fin = ang(len(BL))
if PULL:
    K += [(C["pull"] - .1, 1.04, *fin), (C["pull"] + 1.25, .6, -4, -13, 2), (C["back"] - .35, .62, -4, -13, 2), (C["back"] + .45, 1.06, *fin)]
if CTA:
    K += [(C["dlg"], 1.08, *fin), (C["dlg"] + .8, 1.15, -7, -20, 6)]
K.append((END, K[-1][1] + .02, *K[-1][2:]))
K.sort()
Kt = np.array([q[0] for q in K])


def track(j):
    out = np.zeros(NF)
    for f in range(NF):
        t = f / FPS
        i = np.searchsorted(Kt, t) - 1
        if i < 0: out[f] = K[0][j]; continue
        if i >= len(K) - 1: out[f] = K[-1][j]; continue
        u = (t - K[i][0]) / max(1e-6, K[i + 1][0] - K[i][0]); u = u * u * (3 - 2 * u)
        out[f] = K[i][j] + (K[i + 1][j] - K[i][j]) * u
    return out


cs, rz, rx, ry = track(1), track(2), track(3), track(4)
spd = np.zeros(NF)
spd[1:] = np.hypot(np.diff(camx), np.diff(camy)) * cs[1:] + np.abs(np.diff(cs)) * 900
mb = np.clip((spd - 5) * .28, 0, 7)  # смаз при быстром движении
CAM = dict(x=np.round(camx, 1).tolist(), y=np.round(camy, 1).tolist(), s=np.round(cs, 4).tolist(),
           rz=np.round(rz, 2).tolist(), rx=np.round(rx, 2).tolist(), ry=np.round(ry, 2).tolist(), mb=np.round(mb, 2).tolist())

# ---------- звук: клавиши, вжухи камеры, удары — всё в один файл ----------
from scipy.signal import butter, sosfilt
SR = 48000
N = int((END + .5) * SR)
mix = np.zeros((N, 2), np.float32)
_seed = [12345]


def rnd():  # детерминированный «случайный» 0..1
    _seed[0] = (_seed[0] * 1103515245 + 12345) & 0x7fffffff
    return _seed[0] / 0x7fffffff


NOISE = np.array([rnd() * 2 - 1 for _ in range(SR * 3)], np.float32)
nz = lambda n: NOISE[int(rnd() * SR):][:n].copy()


def put(sig, t, gain=1.0, pan=0.0):
    i = int(t * SR)
    if sig.ndim == 1:
        l, r = math.cos((pan + 1) * math.pi / 4) * 1.414, math.sin((pan + 1) * math.pi / 4) * 1.414
        sig = np.stack([sig * l, sig * r], 1)
    if i < 0:
        sig = sig[-i:]; i = 0
    if i >= N:
        return
    s = sig[:N - i] * gain
    mix[i:i + len(s)] += s


def env(n, att, dec):
    t = np.arange(n) / SR
    return np.minimum(1, t / max(att, 1e-4)) * np.exp(-np.maximum(0, t - att) / dec)


bp = lambda x, lo, hi: sosfilt(butter(2, [lo, hi], "bandpass", fs=SR, output="sos"), x).astype(np.float32)
lp = lambda x, f: sosfilt(butter(2, f, "lowpass", fs=SR, output="sos"), x).astype(np.float32)


def load(path):
    with wave.open(path) as w:
        return np.frombuffer(w.readframes(w.getnframes()), "<i2").reshape(-1, w.getnchannels()).astype(np.float32) / 32768


MX = {n: load(f"assets/mx/{n}.wav") for n in ("transition-soft", "transition-snap", "swoosh-quick", "whoosh-fast", "impact-cine", "click-camera")}
PEAK = {"transition-soft": .44, "transition-snap": .11, "swoosh-quick": .33, "whoosh-fast": .72, "impact-cine": .56, "click-camera": .2}
mx = lambda name, t_peak, gain: put(MX[name], t_peak - PEAK[name], gain)   # пик звука — на t_peak


def keycap(space=False):  # механическая клавиша: нажатие + отпускание, корпус, лёгкая комната
    n = int(.16 * SR)
    f1 = 2600 + 1800 * rnd()
    t = np.arange(n) / SR
    s = bp(nz(n), f1 * .6, min(f1 * 1.6, 20000)) * env(n, .0003, .004) * 1.6
    s += np.sin(2 * math.pi * (300 + 160 * rnd()) * t) * env(n, .0008, .016) * .55
    s += np.sin(2 * math.pi * ((85 if space else 135) + 30 * rnd()) * t) * env(n, .002, .03 if space else .02) * (.9 if space else .45)
    rel = int((.045 + .03 * rnd()) * SR)
    s[rel:] += bp(nz(n - rel), 3500, 9000) * env(n - rel, .0003, .003) * .5
    return (s + lp(nz(n), 5000) * env(n, .002, .035) * .06 * np.abs(s).max()).astype(np.float32)


def sub_hit(f0=95, f1=42, dur=.7):
    n = int(dur * SR); t = np.arange(n) / SR
    f = f1 + (f0 - f1) * np.exp(-t / .06)
    return (np.sin(2 * math.pi * np.cumsum(f) / SR) * env(n, .002, .22) + bp(nz(n), 2000, 9000) * env(n, .0005, .01) * .4).astype(np.float32)


def shimmer(freqs=(880, 1320, 1760, 2640), dur=1.4):
    n = int(dur * SR); t = np.arange(n) / SR
    s = sum(np.sin(2 * math.pi * f * t + k) * (1 / (k + 1)) for k, f in enumerate(freqs)) * env(n, .004, .35)
    out = s.copy()
    for d, g in ((.07, .45), (.13, .3), (.21, .2)):
        k = int(d * SR); out[k:] += s[:-k] * g
    return (out * .35).astype(np.float32)


def pluck(f=660, dur=.35):
    n = int(dur * SR); t = np.arange(n) / SR
    return ((np.sin(2 * math.pi * f * t) + .4 * np.sin(4 * math.pi * f * t)) * env(n, .002, .07)).astype(np.float32)


def rise(dur=.4, f0=500, f1=1400):
    n = int(dur * SR); t = np.arange(n) / SR
    return (np.sin(2 * math.pi * np.cumsum(f0 + (f1 - f0) * (t / dur) ** 1.5) / SR) * np.sin(np.pi * t / dur) * .5).astype(np.float32)


KEYS = [keycap() for _ in range(10)]
SPACE = [keycap(True) for _ in range(3)]
seen = lambda t: not any(a <= t < b for a, b in hidden)
for line in LINES:
    for tok in line:
        prev_sp = True
        for ch, t in zip(tok["x"], tok["t"]):
            if seen(t):
                if ch == " " and not prev_sp:
                    put(SPACE[int(rnd() * 3)], t + .01, .16)
                elif ch.strip():
                    put(KEYS[int(rnd() * 10)], t, (.13 if prev_sp else .09) + .04 * rnd(), pan=-.35 + .7 * rnd())
            prev_sp = ch == " "
# «вжух» на каждый зум и быстрый проезд камеры
zoomv = np.abs(np.diff(cs, prepend=cs[0])) * FPS
panv = np.hypot(np.diff(camx, prepend=camx[0]), np.diff(camy, prepend=camy[0])) * FPS
last = -9
for f in range(1, NF - 1):
    t = f / FPS
    if not seen(t) or t - last < .7:
        continue
    if zoomv[f] > .25 and zoomv[f] >= zoomv[f - 1] and zoomv[f] >= zoomv[f + 1]:
        mx("transition-soft", t, min(.55, .18 + zoomv[f] * .5)); last = t
    elif panv[f] > 900 and panv[f] >= panv[f - 1] and panv[f] >= panv[f + 1]:
        mx("swoosh-quick", t, min(.32, .1 + panv[f] / 6000)); last = t
for b in BL:
    mx("whoosh-fast", b["t0"] + .35, .5); put(sub_hit(), b["t0"] + .42, .55)
    mx("swoosh-quick", b["t1"] + .3, .45); put(pluck(990), b["land"], .22)
    put(shimmer(), b["conn"] + .3, .35); put(sub_hit(70, 36, .9), b["conn"] + .3, .45)
    mx("transition-snap", b["t2"] + .02, .45)
if BL:
    fin_t = BL[-1]["conn"] + .3
    mx("impact-cine", fin_t, .55); put(shimmer((523, 784, 1046, 1568, 2093), 2.4), fin_t, .5)
for p in POPS:
    put(pluck(784), p["t"], .4); put(sub_hit(120, 60, .4), p["t"], .35)
for g in GROWS:
    put(rise(.45), g["t"], .25)
if CTA:
    mx("whoosh-fast", C["dlg"] + .3, .4); put(sub_hit(), C["dlg"] + .4, .4)
    for k in range(len(CTA["typed"])):
        put(KEYS[k % 10], C["plg"] + k * .07, .16)
    mx("click-camera", C["send"] + .3, .9); put(pluck(1320, .5), C["send"] + .32, .25)
    put(shimmer((1046, 1568, 2093), 1.2), C["send"] + .35, .25)


def wav_out(path, a):
    with wave.open(path, "wb") as wf:
        wf.setnchannels(2); wf.setsampwidth(2); wf.setframerate(SR)
        wf.writeframes((np.clip(a, -1, 1) * 32767).astype("<i2").tobytes())


mix *= min(1.0, .8 / (np.abs(mix).max() or 1))
wav_out("assets/sfx_mix.wav", mix)

# ---------- музыка: тихо и с приседанием под голос ----------
if MUSIC:
    src = f"assets/mx/{MUSIC}.wav"
    if not os.path.exists(src):
        subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", f"assets/mx/{MUSIC}.mp3", "-ar", str(SR), "-ac", "2", "-t", str(END + 2), src], check=True)
    mus = load(src)
    mus = mus[:N] if len(mus) >= N else np.pad(mus, ((0, N - len(mus)), (0, 0)))
    vo = load("assets/voice.wav").mean(1)
    vo = np.pad(vo, (0, max(0, N - len(vo))))[:N]
    act = np.clip(np.sqrt(np.convolve(vo ** 2, np.ones(1920) / 1920, "same")) / .03, 0, 1)
    sm, acc = np.zeros(N), 0.0
    for i in range(0, N, 480):       # быстро приседает, медленно отпускает
        acc += (act[i] - acc) * (.35 if act[i] > acc else .04); sm[i:i + 480] = acc
    t = np.arange(N) / SR
    gain = MUSIC_LEVEL * (1 - .45 * sm) * np.clip(t, 0, 1) * np.clip((END - t) / 2.5, 0, 1)
    wav_out("assets/music_bed.wav", mus * gain[:, None])
else:
    wav_out("assets/music_bed.wav", np.zeros((SR, 2), np.float32))

DATA = dict(lines=LINES, blocks=BL, C=C, end=END, cam=CAM, fps=FPS, fs=FS, lh=LH, tab=TAB, orb=ORB, ready=READY,
            pops=POPS, grows=GROWS, cta=CTA)
html = open("template.tpl", encoding="utf-8").read()
for k, v in {"__TITLE__": TITLE, "__END__": f"{END}", "__DATA__": json.dumps(DATA, ensure_ascii=False),
             "__VDUR__": f"{VEND + .4:.2f}"}.items():
    html = html.replace(k, v)
open("index.html", "w", encoding="utf-8").write(html)
print("END", END, "строк кода", len(LINES))
for b in BL:
    print(f"  {b['i'] + 1}. {b['title']:<15} начало {b['a']:.2f}  карточка {b['t0']:.2f}  слот {b['land']:.2f}  код {b['t2']:.2f}")
print("  ", {k: round(v, 2) for k, v in C.items()})
