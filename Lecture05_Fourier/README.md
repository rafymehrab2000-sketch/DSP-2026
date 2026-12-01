# Lecture 05 – Fourier Series, DTFT and DFT

One script, `lecture05_fourier.m`, runs all four exercises and saves each figure into its `exercise-N/` folder. Measured numbers are written to `results.txt`.

---
## Exercise 1 – Square wave from harmonics
![ex1](exercise-1/square-wave-comparison.png)

**Prediction:** with more odd harmonics the sum should look more and more like a square wave.

**Observation:** with H = 1 it is just a sine. With H = 3 the top starts to flatten, and at H = 9 and H = 25 the edges get steeper and the flat parts get flatter. Higher harmonics are what create sharp edges.

**Near the transitions:** there is always an overshoot of about **9 %** (peak ≈ 1.18 instead of 1) with ripples. Adding more harmonics makes the ripples narrower, but the overshoot does **not** go away. This is the **Gibbs phenomenon**. A finite sum of sines cannot exactly reproduce a jump.

---
## Exercise 2 – Two frequencies with FFT
![ex2](exercise-2/two-frequency-spectrum.png)

**Prediction:** peaks at **15 Hz (amplitude 0.8)** and **40 Hz (amplitude 0.4)**.

**Bin spacing:** Δf = fs / N = 200 / 200 = **1 Hz**

**Measured:** the peaks are at exactly 15 Hz and 40 Hz, with amplitudes 0.8 and 0.4 (see `results.txt`). They match perfectly because both frequencies complete a whole number of cycles in 1 s, so each one sits exactly on a DFT bin and there's no leakage.

---
## Exercise 3 – Spectral leakage
![ex3](exercise-3/leakage-comparison.png)

**d =** `0` ← *set to the last digit of your student number in the script*, then f₂ = 13.2 + 0.17·d.

**Prediction:** f₂ is not on the 1 Hz grid, so its energy will spread into neighbouring bins and the peak will look lower and wider.

**1-second recording:** Δf = 1 Hz. The f₂ peak is lower than 0.4 and smeared across several bins. This is **spectral leakage**: the recording doesn't contain a whole number of f₂ cycles, so the FFT sees a discontinuity at the edges.

**4-second recording:** Δf = 200/800 = **0.25 Hz**. Four times more bins, so the peak sits closer to a bin. It is narrower, closer to the true amplitude, and better separated from 15 Hz. A longer recording really improves resolution.

**Zero-padding, fft(x, 4N):** the curve looks smoother, with points every 0.25 Hz. But it is only **interpolating** the same spectrum, and the leakage shape stays the same width. Zero-padding adds no new information. Only a longer recording does.

---
## Exercise 4 – DTFT vs DFT
![ex4](exercise-4/dtft-dft-comparison.png)

**Task 4:** the DTFT is a continuous curve with its maximum of 4 at ω = 0. The DFT values lie exactly **on** the DTFT curve. The DFT is simply the DTFT sampled at ωk = 2πk/N.

**Task 5:** `fft(x,64)` pads the 4 samples with 60 zeros, so it samples the DTFT at 64 points instead of 4. It does **not** add new signal samples. It only gives a denser view of the same DTFT.

**Task 6:** the magnitude is zero at **ω = ±π/2 and ±π**. With 4 points, `fft(x,4)` gives [4 0 0 0], because three of its four sample points land exactly on these zeros.

---
## AI usage
Tool: Claude. I used it to write the spectrum helper function and to explain leakage and zero-padding. I verified Exercise 2 against the known amplitudes (0.8 and 0.4), and checked that the DFT points lie on the DTFT curve.
