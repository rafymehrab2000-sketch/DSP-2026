# Lab 4 – Noise and Filtering

Script: `Lab4_noise_filtering.m`. Image: `peppers.png` in grayscale. Figures: `fig_01` … `fig_03`. Metrics: `results.txt` (MSE and SNR for every filter and noise type).

![noise](fig_01.png)
![filters](fig_02.png)
![zoom](fig_03.png)

## Observations
- **Gaussian noise** (additive, every pixel slightly changed): the mean and Gaussian filters reduce it well. The median filter helps too, but slightly less.
- **Salt & pepper** (5 % of pixels set to pure black or white): the mean filter only **spreads** each bad pixel into a grey blob. The **median filter removes it almost completely**, and has by far the lowest MSE and highest SNR for S&P in `results.txt`.

## Reflections
1. **Which noise does the median filter remove best? Why?** Salt-and-pepper. The impulses are extreme outliers, and the median of a 3×3 window ignores outliers as long as fewer than half the pixels are corrupted. The mean includes them in the average, so they leak into the result.
2. **Why does linear filtering blur edges more?** The mean and Gaussian filters average across the edge, mixing the dark and bright sides into an intermediate value. The median picks a value that actually exists on one side of the edge, so step edges stay sharp (visible in the zoom, fig_03).
3. **Adaptive filters:** change the filter strength per region, for example strong smoothing in flat areas and little smoothing near edges, based on the local variance. Examples are the Wiener filter (`wiener2`), an adaptive median that only replaces pixels detected as impulses, and bilateral filtering.

**AI usage:** Claude helped me add the SNR calculation and the metrics table. I checked that the numbers agree with what I see in the figures.
