# Lab 1 – Image as a 2D Signal

Script: `Lab1_image_as_2d_signal.m`. Image: `peppers.png` (MATLAB sample, 384 × 512, uint8 0–255). Figures are saved as `fig_01.png` … `fig_07.png`.

| Section | Figure | What it shows |
|---|---|---|
| 0 Load | fig_01, fig_02 | RGB image and its grayscale (luminance) version. An image is a 2D signal I[m,n] with amplitude 0–255. |
| 1 Quantization | fig_03 | 8, ~6, ~4 and ~2 bits |
| 2 Histogram | fig_04, fig_05 | Histogram before and after stretching |
| 3 Gamma | fig_06 | γ = 0.6 brightens, γ = 1.6 darkens |
| 4 Sampling | fig_07 | Aggressive downsampling causes blocky aliasing |

## Reflections
1. **Bit depth and banding:** 8-bit and 6-bit look the same to the eye. At about 4 bits (16 levels), smooth regions like the pepper surfaces show visible **banding / posterization**, with steps instead of gradients. At 2 bits only 4 grey levels are left. Fewer bits means bigger quantization steps and more quantization error.
2. **Contrast stretching:** values between 0.2 and 0.8 of the range are mapped linearly to 0–1, so the histogram is **spread out** over the full 0–255 range. Mid-tone details get more contrast, while the darkest and brightest 20 % are clipped to black and white.
3. **Gamma:** a non-linear mapping, out = in^γ. With γ < 1 the dark values are lifted the most, so the image gets brighter and shadow detail appears. With γ > 1 the image gets darker.
4. **Downsampling and aliasing:** taking every 10th pixel means the sampling rate is 1/10. Fine textures and sharp edges have spatial frequencies above the new Nyquist limit, so they fold into false blocky and jagged patterns. With `imresize`'s default **anti-aliasing** low-pass filter first, the result is blurry but has no false patterns. This is the same rule as fs ≥ 2·fmax in 1D.

**AI usage:** Claude helped me add the 2-bit example and the anti-aliased comparison. I checked the figures by eye.
