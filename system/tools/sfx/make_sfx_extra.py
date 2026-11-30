"""Extra synthesized SFX for explainer reels (seeded, no downloads).

Usage: python scripts/sfx/make_sfx_extra.py <out_dir>
Writes signal, riser, impact, drill, msg, motor, chord .wav files at 44.1 kHz.
"""
import os
import sys

import numpy as np
import soundfile as sf

SR = 44100
rng = np.random.default_rng(11)
out = sys.argv[1]
os.makedirs(out, exist_ok=True)


def t(sec):
    return np.arange(int(SR * sec)) / SR


def env(n, attack=0.002, decay=0.05):
    x = np.arange(n) / SR
    return np.clip(x / attack, 0, 1) * np.exp(-x / decay)


def lowpass(x, k):
    return np.convolve(x, np.ones(k) / k, mode="same")


def save(name, x, gain=0.8):
    x = x / (np.max(np.abs(x)) + 1e-9) * gain
    f = int(SR * 0.006)
    x[:f] *= np.linspace(0, 1, f)
    x[-f:] *= np.linspace(1, 0, f)
    sf.write(os.path.join(out, f"{name}.wav"), x.astype(np.float32), SR)


# signal: two soft rising sine blips (data arrived)
x = t(0.32)
sig = np.zeros(len(x))
for off, f0 in ((0.0, 880), (0.12, 1320)):
    n0 = int(off * SR)
    y = t(0.18)
    sig[n0:n0 + len(y)] += np.sin(2 * np.pi * f0 * y) * env(len(y), 0.004, 0.06)
save("signal", sig, 0.5)

# riser: filtered noise + sine sweep that accelerates (speed up)
x = t(2.2)
sweep = np.sin(2 * np.pi * np.cumsum(120 + 900 * (x / 2.2) ** 2.2) / SR)
noise = lowpass(rng.standard_normal(len(x)), 3)
shape = (x / 2.2) ** 1.6
save("riser", (0.55 * sweep + 0.35 * noise) * shape, 0.45)

# impact: low boom + click (hit at 1000)
x = t(0.9)
boom = np.sin(2 * np.pi * (48 + 90 * np.exp(-x * 18)) * x) * env(len(x), 0.001, 0.22)
crack = lowpass(rng.standard_normal(len(x)), 2) * env(len(x), 0.0005, 0.015)
save("impact", boom + 0.6 * crack, 0.85)

# drill: buzzing motor with wobble, cut off by a click at the end
x = t(0.95)
f = 210 + 25 * np.sin(2 * np.pi * 9 * x)
buzz = np.sign(np.sin(2 * np.pi * np.cumsum(f) / SR)) * 0.5 + lowpass(rng.standard_normal(len(x)), 2) * 0.4
buzz = lowpass(buzz, 4) * np.clip(x / 0.05, 0, 1)
cut = int(0.78 * SR)
buzz[cut:] = 0
y = t(0.03)
click = np.sin(2 * np.pi * 2600 * y) * env(len(y), 0.0003, 0.004) * 2.2
buzz[cut:cut + len(click)] += click
save("drill", buzz, 0.42)

# msg: friendly two-note incoming-message chime
x = t(0.5)
msg = np.zeros(len(x))
for off, f0 in ((0.0, 1046.5), (0.11, 1568.0)):
    n0 = int(off * SR)
    y = t(0.36)
    tone = np.sin(2 * np.pi * f0 * y) + 0.3 * np.sin(2 * np.pi * 2 * f0 * y)
    msg[n0:n0 + len(y)] += tone * env(len(y), 0.002, 0.09)
save("msg", msg, 0.5)

# motor: low engine rumble passing by (swell and fade)
x = t(1.8)
f = 55 + 18 * np.sin(np.pi * x / 1.8)
eng = np.sin(2 * np.pi * np.cumsum(f) / SR) + 0.5 * np.sin(4 * np.pi * np.cumsum(f) / SR)
eng += 0.5 * lowpass(rng.standard_normal(len(x)), 12)
save("motor", eng * np.sin(np.pi * x / 1.8) ** 1.5, 0.5)

# chord: warm final major chord with slow decay
x = t(2.4)
ch = sum(np.sin(2 * np.pi * fr * x) * a for fr, a in ((261.6, 1), (329.6, .8), (392.0, .7), (523.3, .5), (659.3, .25)))
save("chord", ch * env(len(x), 0.02, 0.9), 0.5)

print("sfx ->", out, sorted(os.listdir(out)))
