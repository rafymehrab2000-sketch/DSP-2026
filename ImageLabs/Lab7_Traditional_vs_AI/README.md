# Lab 7 – Traditional vs AI Gaussian-Noise Filters

Script: `Lab7_traditional_vs_ai.m`. Image: `cameraman.tif` with Gaussian noise (σ = 0.04). Figures: `fig_01` (all results) and `fig_02` (zoom). Metrics: `results.txt` (MSE, PSNR, SSIM).

I compared the **mean, median, Gaussian and Wiener** filters (traditional) with the pre-trained **DnCNN** network (AI).

## Metrics
- **MSE**: average squared error against the original. Lower is better.
- **PSNR** = 10·log10(1/MSE) in dB. Higher is better.
- **SSIM**: structural similarity (luminance, contrast and structure), from 0 to 1, where 1 is identical. It is closer to how humans judge quality.

## Observations
- **Mean / Gaussian:** remove much of the noise but blur the edges of the coat and camera tripod.
- **Median:** less effective on Gaussian noise. It's designed for impulse noise and leaves a blotchy texture.
- **Wiener:** the best traditional filter. It is *adaptive*: it smooths strongly in flat areas like the sky, where local variance is close to the noise variance, and smooths less near edges.
- **DnCNN:** expected to have the highest PSNR and SSIM (check `results.txt`), and visibly the cleanest sky while keeping the edges sharp. The network learned to predict the noise (residual learning) from many training images.

(Exact values are in `results.txt`.)

## When would I choose which?
- **Traditional (Wiener / Gaussian):** fast, no GPU or large model, predictable, and runs on embedded hardware. Good when the noise model is known.
- **AI (DnCNN):** best quality for the Gaussian noise it was trained on, but slower, needs the Deep Learning Toolbox and model weights, and can produce unexpected artefacts on noise types or images it never saw.

**AI usage:** Claude helped me extend the code with mean, median and Gaussian filters, a zoom figure and a metrics table. I ran it and compared the metrics with the images.
