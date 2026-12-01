# Lab 3 – Frequency-Domain Filtering with fft2

Script: `Lab3_fft2_filtering.m`. Image: `peppers.png` in grayscale. Figures: `fig_01` … `fig_05`.

| Section | Figure | Explanation |
|---|---|---|
| 1 Spectrum | fig_01 | After `fftshift`, low frequencies (smooth areas) are in the centre and high frequencies (edges, fine detail) are towards the corners. The bright centre shows that most image energy is low-frequency. A log scale is needed because the DC value is huge compared to the rest. |
| 2 Masks | fig_02 | The ideal LP is a hard-edged disk (pass everything within radius 40, block everything outside). The Gaussian LP falls off smoothly. |
| 3 Low-pass | fig_03 | Both blur. The **ideal LP shows ringing** (ripples parallel to edges). The Gaussian LP gives a clean blur. |
| 4 High-pass | fig_04 | 1 − LP keeps only the high frequencies, so only edges and texture remain and flat areas become mid-grey. |
| 5 Spatial vs frequency | fig_05 | The given σ values are not equivalent (1.2 px is a light blur, 20 bins is a strong blur), so the images differ. With matched σ, the console shows the spatial and frequency results are practically identical. That is the **convolution theorem**: convolution in space = multiplication in frequency. |

## Reflections
1. **Why does the ideal LP ring?** A hard cutoff in frequency corresponds to a **sinc**-shaped kernel in space, which has oscillating side lobes. Convolving edges with it creates ripples. This is the 2D version of the Gibbs phenomenon from the Fourier-series lecture. The Gaussian transforms to a Gaussian with no side lobes, so there is no ringing.
2. **What does fftshift do?** It moves the zero-frequency (DC) component from the top-left corner to the centre of the spectrum, so the spectrum is easier to read and to mask with circles.
3. **When is frequency-domain filtering preferable?** For **large kernels**. Spatial convolution costs about K² operations per pixel, while the FFT approach costs about O(log N) per pixel regardless of kernel size. It's also convenient for filters defined directly in frequency, such as notch filters for periodic noise.

**AI usage:** Claude helped me with the σ conversion (σ_freq = N/(2π·σ_space)) used for the matched check. I verified it with the printed difference.
