"""Synthesize a small royalty-free UI sound kit (no downloads, no licences).

Usage: python scripts/sfx/make_sfx.py <out_dir>
Writes click, type, pop, whoosh, ding, stamp, swish .wav files at 44.1 kHz.
"""
import os
import sys

import numpy as np
import soundfile as sf

SR = 44100
rng = np.random.default_rng(7)  # seeded: identical files every run
out = sys.argv[1]
os.makedirs(out, exist_ok=True)


def t(sec):
    return np.arange(int(SR * sec)) / SR


def env(n, attack=0.002, decay=0.05):
    x = np.arange(n) / SR
    a = np.clip(x / attack, 0, 1)
    return a * np.exp(-x / decay)


def lowpass(x, k):
    return np.convolve(x, np.ones(k) / k, mode="same")


def save(name, x, gain=0.8):
    x = x / (np.max(np.abs(x)) + 1e-9) * gain
    fade = int(SR * 0.004)
    x[-fade:] *= np.linspace(1, 0, fade)
    sf.write(os.path.join(out, f"{name}.wav"), x.astype(np.float32), SR)


# mouse click: two tiny transients (press + release)
n = int(SR * 0.09)
click = np.zeros(n)
for off, g in ((0, 1.0), (int(SR * 0.045), 0.55)):
    burst = rng.standard_normal(int(SR * 0.012)) * env(int(SR * 0.012), 0.0003, 0.002)
    tone = np.sin(2 * np.pi * 2400 * t(0.012)) * env(int(SR * 0.012), 0.0003, 0.003)
    click[off:off + len(burst)] += g * (0.6 * burst + 0.5 * tone)
save("click", click, 0.7)

# keyboard tick
tick = lowpass(rng.standard_normal(int(SR * 0.03)), 3) * env(int(SR * 0.03), 0.0005, 0.006)
tick += 0.4 * np.sin(2 * np.pi * 1800 * t(0.03)) * env(int(SR * 0.03), 0.0005, 0.004)
save("type", tick, 0.45)

# pop: fast downward pitch blip
x = t(0.12)
freq = 900 * np.exp(-x * 25) + 220
pop = np.sin(2 * np.pi * np.cumsum(freq) / SR) * env(len(x), 0.001, 0.035)
save("pop", pop, 0.75)

# whoosh: band-limited noise swelling and fading with a moving filter
x = t(0.45)
noise = rng.standard_normal(len(x))
shape = np.sin(np.pi * np.clip(x / 0.45, 0, 1)) ** 2
k = (40 - 34 * np.sin(np.pi * x / 0.45)).astype(int)
wh = np.array([noise[max(0, i - kk):i + 1].mean() for i, kk in enumerate(k)])
save("whoosh", wh * shape, 0.5)

# swish: shorter, brighter whoosh for small UI moves
x = t(0.22)
sw = lowpass(rng.standard_normal(len(x)), 4) * np.sin(np.pi * x / 0.22) ** 3
save("swish", sw, 0.35)

# ding: bell with two partials
x = t(1.2)
ding = (np.sin(2 * np.pi * 1318 * x) + 0.5 * np.sin(2 * np.pi * 1975 * x) + 0.25 * np.sin(2 * np.pi * 2637 * x)) * env(len(x), 0.002, 0.35)
save("ding", ding, 0.55)

# stamp: low thud + crunchy noise
x = t(0.35)
thud = np.sin(2 * np.pi * (70 + 60 * np.exp(-x * 30)) * x) * env(len(x), 0.001, 0.09)
crunch = lowpass(rng.standard_normal(len(x)), 6) * env(len(x), 0.001, 0.03)
save("stamp", thud + 0.5 * crunch, 0.9)

print("sfx ->", out, sorted(os.listdir(out)))
