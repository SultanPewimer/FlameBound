"""Create original, deterministic synthetic Flamebound sounds. Requires numpy.

No downloaded samples, speech, or third-party recordings. 44.1 kHz stereo PCM.
Loop sources use periodic oscillators/noise and circular reverb, without a fade
or silent padding at the loop boundary. Run from any working directory.
"""
from pathlib import Path
import wave
import numpy as np

RATE = 44100
ROOT = Path(__file__).resolve().parents[1] / "assets/audio"
RNG = np.random.default_rng(7122026)


def noise(n, low, high):
    f = np.fft.rfftfreq(n, 1 / RATE)
    spectrum = np.fft.rfft(RNG.normal(size=n))
    band = (1 - np.exp(-(f / max(low, 1)) ** 4)) * np.exp(-(f / high) ** 4)
    x = np.fft.irfft(spectrum * band, n)
    return x / max(np.std(x), 1e-8)


def echo(x, loop):
    stereo = np.stack([x, x], axis=1)
    for delay, gain, pan in [(0.071, .17, 0), (.113, .14, 1), (.229, .09, 0), (.337, .07, 1)]:
        shift = int(delay * RATE)
        if loop:
            stereo[:, pan] += np.roll(x, shift) * gain
        elif shift < len(x):
            stereo[shift:, pan] += x[:-shift] * gain
    return stereo


def save(name, x, peak, loop=False):
    x = echo(x, loop)
    if not loop:
        fade = min(int(.012 * RATE), len(x) // 3)
        x[:fade] *= np.linspace(0, 1, fade)[:, None]
        x[-fade:] *= np.linspace(1, 0, fade)[:, None]
    x *= peak / max(np.max(np.abs(x)), 1e-8)
    p = ROOT / name
    p.parent.mkdir(parents=True, exist_ok=True)
    with wave.open(str(p), "wb") as out:
        out.setparams((2, 2, RATE, len(x), "NONE", "not compressed"))
        out.writeframes(np.round(x * 32767).astype("<i2").tobytes())
    print(f"{name}: {len(x) / RATE:.3f}s; peak {peak:.2f}")


# A small flame, with soft air and sparse embers; all envelopes wrap in time.
duration = 6
t = np.arange(RATE * duration) / RATE
x = .12 * noise(len(t), 180, 3000) * (1 + .25 * np.sin(2*np.pi*t/duration*7))
for center in RNG.uniform(0, duration, 28):
    age = (t - center) % duration
    x += .14 * noise(len(t), 1200, 6500) * np.exp(-age / .014)
x += .018 * np.sin(2*np.pi*120*t) * (1 + .4*np.sin(2*np.pi*t/duration*3))
save("ambience/candle_loop.wav", x, .45, True)

# Ritual ignition: airy flame burst with a short ascending, bell-like shimmer.
t = np.arange(RATE) / RATE
phase = 2*np.pi*(380*t + 240*t*t)
x = .36*noise(len(t), 250, 6500)*np.exp(-7*t)
for ratio, gain in [(1,.5),(1.5,.22),(2.01,.12),(3,.07)]:
    x += gain*np.sin(phase*ratio)*np.exp(-4*t)*(1-np.exp(-65*t))
save("sfx/ritual_ignite.wav", x, .8)

# Damage: a short body impact and dark magical scrape, without spoken voice.
t = np.arange(RATE//2) / RATE
x = .7*np.sin(2*np.pi*(135*t-100*t*t))*np.exp(-20*t)
x += .32*noise(len(t), 150, 4500)*np.exp(-15*t)
x += .1*np.sin(2*np.pi*480*t)*np.exp(-12*t)
save("sfx/player_hit.wav", x, .85)

# Wrath recoils: breathy spectral hiss and falling, wavering spectral harmonics.
t = np.arange(RATE) / RATE
envelope = np.sin(np.pi*t)**1.4 * np.exp(-2*t)
phase = 2*np.pi*(650*t-210*t*t+2*np.sin(2*np.pi*9*t))
x = (.36*noise(len(t), 1000, 6000)+.3*np.sin(phase)+.12*np.sin(phase*1.49))*envelope
save("sfx/wrath_fear.wav", x, .65)

# Restrained underworld bed in D: low drones, distant dissonant strings, air,
# slow pulses and resonant bells. Quantized frequencies wrap exactly at 16 s.
duration = 16
t = np.arange(RATE * duration) / RATE
x = np.zeros(len(t))
for frequency, gain in [(36.6875,.3),(55,.12),(73.4375,.15),(110,.06),(146.8125,.06),(155.5625,.025),(220,.025)]:
    f = round(frequency*duration)/duration
    amp = 1+.18*np.sin(2*np.pi*t/duration*3 + frequency)
    x += gain*np.sin(2*np.pi*f*t+frequency)*amp
x += .025*noise(len(t), 90, 1800)*(1+.3*np.sin(2*np.pi*t/duration))
pulse = (.5+.5*np.cos(2*np.pi*t))**20
x += .12*pulse*np.sin(2*np.pi*49*t)
for center, frequency in [(1,293.6875),(5,349.25),(9,440),(13,311.125)]:
    age=(t-center)%duration
    x += .07*np.sin(2*np.pi*frequency*t)*np.exp(-age/1.3)*(1-np.exp(-age*40))
save("music/underworld_loop.wav", x, .65, True)

t = np.arange(round(RATE*.16)) / RATE
x = .45*np.sin(2*np.pi*(880*t+650*t*t))*np.exp(-45*t)
x += .18*np.sin(2*np.pi*1320*t)*np.exp(-35*t)
x += .05*noise(len(t), 2000, 8500)*np.exp(-150*t)
save("ui/click.wav", x, .6)
