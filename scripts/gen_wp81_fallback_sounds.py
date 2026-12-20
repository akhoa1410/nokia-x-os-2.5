#!/usr/bin/env python3
"""
Synthesize minimal WP 8.1-style fallback UI sounds (44.1 kHz mono Ogg Vorbis)
ONLY for files missing from patch_out/ready/media/audio/ui/.
Existing user-provided files are NEVER overwritten.
"""

import math
import os
import struct
import subprocess
import tempfile
import wave

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT_DIR = os.path.join(ROOT, "patch_out", "ready", "media", "audio", "ui")
SAMPLE_RATE = 44100


def _env_ad(t, dur, attack=0.004, decay=0.04):
    if t < 0.0 or t >= dur:
        return 0.0
    if t < attack:
        return t / attack
    rem = dur - t
    if rem < decay:
        return max(0.0, rem / decay)
    return 1.0


def _render_notes(notes, total_dur):
    n_samples = int(SAMPLE_RATE * total_dur)
    samples = [0.0] * n_samples
    for start, dur, freq_start, freq_end, amp, harm2 in notes:
        i0 = max(0, int(start * SAMPLE_RATE))
        i1 = min(n_samples, int((start + dur) * SAMPLE_RATE))
        phase = 0.0
        for i in range(i0, i1):
            t = (i - i0) / SAMPLE_RATE
            frac = t / max(dur, 1e-6)
            freq = freq_start + (freq_end - freq_start) * frac
            phase += 2.0 * math.pi * freq / SAMPLE_RATE
            env = _env_ad(t, dur, attack=min(0.004, dur * 0.15), decay=dur * 0.72)
            val = math.sin(phase) + harm2 * math.sin(2.0 * phase)
            samples[i] += amp * env * val
    peak = max((abs(s) for s in samples), default=1.0)
    scale = min(1.0, 0.85 / max(peak, 1e-6))
    return [int(max(-32767, min(32767, s * scale * 32767))) for s in samples]


def _write_ogg(path, pcm_samples):
    with tempfile.NamedTemporaryFile(suffix=".wav", delete=False) as tf:
        wav_path = tf.name
    try:
        with wave.open(wav_path, "wb") as wf:
            wf.setnchannels(1)
            wf.setsampwidth(2)
            wf.setframerate(SAMPLE_RATE)
            wf.writeframes(struct.pack("<" + "h" * len(pcm_samples), *pcm_samples))
        subprocess.run(
            [
                "ffmpeg", "-y", "-v", "error",
                "-i", wav_path,
                "-c:a", "libvorbis", "-q:a", "4",
                "-ar", str(SAMPLE_RATE), "-ac", "1",
                path,
            ],
            check=True,
        )
    finally:
        if os.path.exists(wav_path):
            os.remove(wav_path)


def synth_lock():
    # Crisp short downward wooden/glass click-tock
    return _render_notes(
        [
            (0.000, 0.045, 520.0, 190.0, 0.75, 0.20),
            (0.012, 0.030, 1450.0, 920.0, 0.22, 0.0),
        ],
        total_dur=0.075,
    )


def synth_unlock():
    # Crisp short upward tick-tock
    return _render_notes(
        [
            (0.000, 0.042, 340.0, 680.0, 0.65, 0.18),
            (0.016, 0.040, 880.0, 1280.0, 0.28, 0.0),
        ],
        total_dur=0.085,
    )


def synth_charging():
    # Warm 2-note ascending WP 8.1 chime (E5 -> B5)
    return _render_notes(
        [
            (0.000, 0.190, 659.25, 659.25, 0.60, 0.16),
            (0.095, 0.340, 987.77, 987.77, 0.55, 0.12),
        ],
        total_dur=0.48,
    )


def synth_low_battery():
    # Short 3-note descending WP 8.1 alert (G5 -> E5 -> C5)
    return _render_notes(
        [
            (0.000, 0.110, 783.99, 783.99, 0.55, 0.15),
            (0.115, 0.110, 659.25, 659.25, 0.52, 0.15),
            (0.230, 0.240, 523.25, 515.00, 0.58, 0.12),
        ],
        total_dur=0.52,
    )


def main():
    os.makedirs(OUT_DIR, exist_ok=True)
    targets = [
        ("Lock.ogg", synth_lock),
        ("Unlock.ogg", synth_unlock),
        ("ChargingStarted.ogg", synth_charging),
        ("LowBattery.ogg", synth_low_battery),
    ]
    for name, fn in targets:
        out_path = os.path.join(OUT_DIR, name)
        if os.path.isfile(out_path) and os.path.getsize(out_path) > 0:
            print(f"SKIP (exists): {os.path.relpath(out_path, ROOT)} ({os.path.getsize(out_path)} bytes)")
            continue
        _write_ogg(out_path, fn())
        print(f"CREATED fallback: {os.path.relpath(out_path, ROOT)} ({os.path.getsize(out_path)} bytes)")


if __name__ == "__main__":
    main()
