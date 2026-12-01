# Lecture 02 – Sampling and Aliasing

## Objective
Investigate how the sampling frequency changes the digital representation of a 10 Hz vibration-sensor signal, find the Nyquist limit, and choose a sensible sampling rate for a real monitoring system.

Script: `Lecture02_sampling_aliasing.m`. It creates all figures and `results.txt`.

## Nyquist Analysis
Nyquist theorem: fs ≥ 2·fmax

fmax = 10 Hz, so **fs,min = 2 × 10 = 20 Hz**

- **Satisfy Nyquist (fs > 20 Hz):** 25, 50 and 100 Hz.
- **Exactly at the limit:** 20 Hz.
- **Violate Nyquist:** 15 Hz.

**Is sampling exactly at Nyquist recommended?** No. At fs = 20 Hz there are exactly 2 samples per cycle. In my plot the samples land on the zero crossings (sin(πn) = 0), so the samples are all ≈ 0 and the signal disappears completely. The result depends on the phase. In practice we sample well above 2·fmax, and real anti-aliasing filters also need a transition band.

## Results
| fs (Hz) | Samples per cycle | What the plot shows |
|---|---|---|
| 15 | 1.5 | Samples trace a slow **5 Hz** wave → aliasing |
| 20 | 2 | All samples ≈ 0 → information lost |
| 25 | 2.5 | Correct frequency, but the shape is very rough |
| 50 | 5 | Shape clearly recognisable |
| 100 | 10 | Smooth, close to the original |

![15 Hz](sampling_15Hz.png)
![100 Hz](sampling_100Hz.png)

## Aliasing Discussion
Aliasing occurs at **15 Hz**. The 20 Hz case is the critical borderline where the signal is lost. With fewer than two samples per cycle the samples cannot tell the 10 Hz wave apart from a lower-frequency wave that passes through the same points. The 10 Hz component "folds" around fs/2 = 7.5 Hz and appears at |10 − 15| = 5 Hz. After sampling, the 5 Hz and 10 Hz waves give identical samples, so the error cannot be fixed later.

## Engineering Recommendation
I recommend **100 Hz** (10× fmax). It gives an accurate waveform shape for amplitude measurements, leaves room for a real anti-aliasing filter, and handles small increases in vibration frequency. The data rate is still tiny for a microcontroller. 50 Hz would be the minimum acceptable choice if processing power were very limited.

## AI Usage
- **AI tool used:** Claude
- **Prompt:** "Explain aliasing for a 10 Hz sine sampled at 15 Hz and write MATLAB to overlay the samples on the continuous signal."
- **Summary of AI response:** It explained the folding formula fa = |f − k·fs| and gave a `stem` + `plot` loop.
- **What I modified:** I added the apparent-frequency calculation to the titles and wrote the results table to `results.txt`.
- **How I verified:** In the 15 Hz figure I counted 5 cycles of the dashed line in 1 s, which matches the formula (5 Hz). I also checked that the 20 Hz samples are all close to zero.
