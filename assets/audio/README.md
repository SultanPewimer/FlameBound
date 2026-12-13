# Flamebound audio

Original procedural synthesis, generated locally by `tools/generate_audio.py`.
No external samples or recordings. Runway was checked but no Runway audio was
generated because the connected plan does not enable audio generation.

All files are stereo 16-bit PCM WAV at 44,100 Hz:

| File | Duration | Trigger |
| --- | --- | --- |
| ambience/candle_loop.wav | 6 s | Loops while carrying a candle during play |
| sfx/ritual_ignite.wav | 1 s | An unlit ritual point is activated |
| sfx/player_hit.wav | 0.5 s | Damage is accepted, respecting invulnerability |
| sfx/wrath_fear.wav | 1 s | Wrath enters the carried flame's fear radius |
| music/underworld_loop.wav | 16 s | Continuous underworld ambience/music |
| ui/click.wav | 0.16 s | Start, Retry, Tutorial, or Back is pressed |

The two loops use periodic synthesis and circular reverb, with no boundary
silence. AudioManager sets full-file forward loop regions explicitly. Music
continues through menu/stage changes; candle audio stops on placement, death,
completion, or reset. Fear reactions use a shared 1.2 s and per-enemy 3 s
cooldown plus 20 px hysteresis. Esc closing Tutorial is not a button click.

Mix levels and loop settings live in `scripts/audio/audio_manager.gd`.
