# Hikâyelerin arka plan müzikleri: tamamen bu betikle üretilir (telif yok, dışarıdan ses kullanılmadı).
# 5 ruh hali × ~24 sn döngü + 2 kısa efekt → assets/sounds/*.mp3
# Çalıştır: python scripts/story-music.py   (numpy, scipy ve ffmpeg gerekir)
import os
import subprocess
import tempfile

import numpy as np
from scipy.io import wavfile
from scipy.signal import butter, fftconvolve, lfilter

SR = 32000
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'assets', 'sounds')
os.makedirs(OUT, exist_ok=True)
rng = np.random.default_rng(7)


def hz(note):  # MIDI nota → Hz
    return 440.0 * 2 ** ((note - 69) / 12)


def env_adsr(n, a=0.01, d=0.2, s=0.6, r=0.4):
    t = np.arange(n) / SR
    dur = n / SR
    e = np.ones(n) * s
    e[t < a] = t[t < a] / a
    m = (t >= a) & (t < a + d)
    e[m] = 1 - (1 - s) * (t[m] - a) / d
    rm = t > dur - r
    e[rm] *= np.clip((dur - t[rm]) / r, 0, 1)
    return e


def pluck(f, dur, bright=3, decay=2.2):
    n = int(dur * SR)
    t = np.arange(n) / SR
    x = sum(np.sin(2 * np.pi * f * k * t) / k ** 1.6 * np.exp(-t * decay * k * 0.7) for k in range(1, bright + 1))
    x *= np.minimum(1, t / 0.004)
    return x


def bell(f, dur):
    n = int(dur * SR)
    t = np.arange(n) / SR
    x = np.sin(2 * np.pi * f * t) * np.exp(-t * 1.6) + 0.4 * np.sin(2 * np.pi * f * 2.76 * t) * np.exp(-t * 3.5) + 0.2 * np.sin(2 * np.pi * f * 5.4 * t) * np.exp(-t * 6)
    return x * np.minimum(1, t / 0.002)


def pad(notes, dur, detune=0.18, cutoff=1400):
    n = int(dur * SR)
    t = np.arange(n) / SR
    x = np.zeros(n)
    for nt in notes:
        f = hz(nt)
        for d in (-detune, 0, detune):
            ff = f * 2 ** (d / 12)
            ph = rng.random() * 6.28
            # yumuşak testere (ilk 6 harmonik)
            x += sum(np.sin(2 * np.pi * ff * k * t + ph) / k for k in range(1, 7))
    b, a = butter(2, cutoff / (SR / 2))
    x = lfilter(b, a, x)
    return x * env_adsr(n, a=dur * 0.35, d=0.1, s=1, r=dur * 0.35)


def noise(dur, lo=None, hi=None):
    x = rng.standard_normal(int(dur * SR))
    if hi:
        b, a = butter(2, hi / (SR / 2))
        x = lfilter(b, a, x)
    if lo:
        b, a = butter(2, lo / (SR / 2), 'high')
        x = lfilter(b, a, x)
    return x


def reverb(x, secs=2.4, mix=0.35):
    n = int(secs * SR)
    t = np.arange(n) / SR
    ir = rng.standard_normal(n) * np.exp(-t * 3.2)
    b, a = butter(1, 5000 / (SR / 2))
    ir = lfilter(b, a, ir)
    ir /= np.sqrt(np.sum(ir ** 2))
    wet = fftconvolve(x, ir)[: len(x)]
    return (1 - mix) * x + mix * wet


def place(buf, x, at, gain=1.0):
    i = int(at * SR)
    j = min(len(buf), i + len(x))
    buf[i:j] += x[: j - i] * gain


def loopify(x, fade=1.5):
    # sonu başına karışsın: döngü atlamadan döner
    k = int(fade * SR)
    head = x[:k].copy()
    x[-k:] = x[-k:] * np.linspace(1, 0, k) + head * np.linspace(0, 1, k)
    return x[k:]


def save(name, x, br='64k', loop=True):
    if loop:
        x = loopify(x)
    x = x / (np.max(np.abs(x)) + 1e-9) * 0.85
    with tempfile.NamedTemporaryFile(suffix='.wav', delete=False) as f:
        wavfile.write(f.name, SR, (x * 32767).astype(np.int16))
        tmp = f.name
    out = os.path.join(OUT, f'{name}.mp3')
    subprocess.run(['ffmpeg', '-v', 'error', '-y', '-i', tmp, '-ac', '1', '-b:a', br, out], check=True)
    os.remove(tmp)
    print(f'{out}  {os.path.getsize(out) // 1024} KB')


DUR = 25.5

# 1) warm — roman/klasik: yumuşak piyano benzeri arpejler (Cmaj7 – Am7 – Fmaj7 – G6)
buf = np.zeros(int(DUR * SR))
chords = [[48, 55, 59, 64, 67], [45, 52, 55, 60, 64], [41, 48, 52, 57, 60], [43, 50, 55, 59, 62]]
beat = 60 / 72
for bar in range(7):
    ch = chords[bar % 4]
    place(buf, pad([n + 12 for n in ch[1:4]], beat * 4.2, cutoff=900), bar * beat * 4, 0.05)
    for i, step in enumerate([0, 2, 3, 4, 3, 2, 1, 2]):
        place(buf, pluck(hz(ch[step] + 12), 2.2), bar * beat * 4 + i * beat / 2, 0.22 if i % 2 == 0 else 0.15)
    place(buf, pluck(hz(ch[0]), 3, bright=2, decay=1.2), bar * beat * 4, 0.3)
save('story-warm', reverb(buf, mix=0.4))

# 2) mystery — polisiye: alçak dron, uzak çan, hafif yağmur
buf = np.zeros(int(DUR * SR))
place(buf, pad([38, 45, 50], DUR, detune=0.12, cutoff=500), 0, 0.12)
place(buf, noise(DUR, lo=900, hi=6000) * (0.6 + 0.4 * np.sin(np.linspace(0, 9, int(DUR * SR)))), 0, 0.01)
for i, nt in enumerate([74, 77, 73, 70, 74, 81, 77]):
    place(buf, bell(hz(nt), 3.5), 1.2 + i * 3.4 + rng.random() * 0.4, 0.13)
for i in range(6):
    place(buf, pluck(hz(38), 2, bright=2, decay=2.5), 0.5 + i * 4.2, 0.25)
save('story-mystery', reverb(buf, secs=3, mix=0.45))

# 3) epic — fantastik/tarih: yükselen pad, davul vuruşları (Dm – Bb – F – C)
buf = np.zeros(int(DUR * SR))
prog = [[50, 57, 62, 65], [46, 53, 58, 62], [41, 48, 53, 57], [48, 55, 60, 64]]
for i, ch in enumerate(prog * 2):
    place(buf, pad(ch, 3.6, detune=0.22, cutoff=1800), i * 3.2, 0.1)
    place(buf, pad([ch[0] - 12], 3.6, cutoff=300), i * 3.2, 0.12)
for i in range(16):
    t0 = i * 1.6
    hit = np.sin(2 * np.pi * 55 * np.arange(int(0.6 * SR)) / SR * np.exp(-np.arange(int(0.6 * SR)) / SR * 3)) * np.exp(-np.arange(int(0.6 * SR)) / SR * 7)
    place(buf, hit, t0, 0.5 if i % 2 == 0 else 0.3)
save('story-epic', reverb(buf, secs=2.8, mix=0.35))

# 4) dreamy — şiir/öykü: pentatonik çanlar + yumuşak pad
buf = np.zeros(int(DUR * SR))
penta = [72, 74, 76, 79, 81, 84, 86]
place(buf, pad([60, 64, 67, 71], DUR / 2 + 1, cutoff=1100), 0, 0.06)
place(buf, pad([57, 60, 64, 67], DUR / 2 + 1, cutoff=1100), DUR / 2 - 1, 0.06)
t0 = 0.3
while t0 < DUR - 1:
    place(buf, bell(hz(penta[rng.integers(len(penta))]), 3), t0, 0.1 + rng.random() * 0.06)
    t0 += 0.45 + rng.random() * 0.9
save('story-dreamy', reverb(buf, secs=3.2, mix=0.5))

# 5) space — bilimkurgu/felsefe: yavaş titreşen sinüs pad, parıltılar
buf = np.zeros(int(DUR * SR))
t = np.arange(int(DUR * SR)) / SR
for f, ph in ((hz(45), 0), (hz(52), 1), (hz(57), 2), (hz(64), 3)):
    buf += np.sin(2 * np.pi * f * t + ph) * (0.5 + 0.5 * np.sin(2 * np.pi * 0.07 * t + ph)) * 0.08
t0 = 0.5
while t0 < DUR - 1:
    place(buf, bell(hz(84 + rng.integers(12)), 1.5), t0, 0.05)
    t0 += 0.3 + rng.random() * 1.2
save('story-space', reverb(buf, secs=3.5, mix=0.55))

# efektler: geçiş "vuuş" ve son sahne "pıt"
n = int(0.55 * SR)
w = noise(0.55, lo=300, hi=5000) * np.sin(np.linspace(0, np.pi, n)) ** 2
save('story-whoosh', w * 0.6, br='48k', loop=False)
p = pluck(hz(84), 0.4, bright=2, decay=9) + 0.5 * pluck(hz(91), 0.4, bright=1, decay=12)
save('story-pop', p, br='48k', loop=False)
