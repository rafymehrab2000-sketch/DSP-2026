# Lecture 06 In-Class – Inspect and filter a WAV file

Script: `Lecture06_wav_filter.m`. Figure: `original_vs_filtered.png`

**File:** if the teacher's WAV is saved as `input.wav` in this folder, the script uses it. Otherwise it creates a test file from MATLAB's `handel` sample (Fs = 8192 Hz, mono, about 8.9 s) with added high-frequency hiss above 2.5 kHz.

**Inspection:** the sample rate, duration and channels are printed. In the spectrogram, the music energy is mostly below about 2 kHz, and there is a uniform band of noise (hiss) from about 2.5 kHz up to fs/2.

**What I filtered:** high-frequency hiss.
**Filter:** 6th-order Butterworth **low-pass**, cutoff **2 kHz**, applied with `filtfilt` (zero phase).

![result](original_vs_filtered.png)

**What changed:** the bright band above 2.5 kHz in the spectrogram is gone, and the waveform looks smoother at the same scale. When played at the same gain the hiss is clearly reduced.

**Side effect:** the music's own content above 2 kHz (harmonics and brightness) was also removed, so the sound is a little duller. I think the filter improved the recording, because the hiss was more disturbing than the small loss in brightness.

**AI usage:** I used Claude to help write the spectrogram comparison, then checked the result by looking at and listening to both versions.
