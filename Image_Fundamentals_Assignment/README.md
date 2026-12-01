# Individual Assignment – Image Processing Fundamentals

**Selected option:** C – Compare edge detectors
**Image:** `cameraman.tif` (MATLAB Image Processing Toolbox sample, 256 × 256 grayscale). The image itself is not uploaded.
**Noisy version:** `rng(42); In = imnoise(I,'gaussian',0,0.01);`
**Detectors (default thresholds):**
1. Sobel on `imgaussfilt(I,1)`
2. Canny with σ = 1
3. Canny with σ = 3

**MATLAB version:** *(fill in, e.g. R2025b)*

## How to run
Open `analysis.m` in MATLAB (Image Processing Toolbox needed), **Save As → `analysis.mlx`**, run it, then **Export → PDF** to create `analysis.pdf`. Results are written to `results/`:
- `edge_maps_6.png`: all six edge maps
- `edge_counts.csv`: edge-pixel counts (nnz)
- `zoom_regions.png`: zoomed regions

![edges](results/edge_maps_6.png)

## Results
Edge-pixel counts are in `results/edge_counts.csv` and the Live Script output.

**Effect of noise:** on the noisy image, Sobel and Canny σ = 1 detect many extra edge pixels: short, scattered fragments in the flat sky and the grass. Their count rises clearly compared with the clean image. Canny σ = 3 barely changes.

**Effect of σ / smoothing:** a larger Gaussian σ removes more high-frequency noise before the gradient is calculated, so fewer false edges appear. Canny σ = 3 keeps only strong, long contours (the coat, the tripod, the horizon). The cost is that fine detail disappears and contours are slightly rounded and shifted.

**A lost / invented region:** in the **sky** (top-left zoom) the noisy Sobel and Canny σ = 1 maps *invent* edges where the real image is smooth. In the **camera and hand** area, Canny σ = 3 *loses* the small details of the camera body and the fingers that σ = 1 still finds on the clean image.

## Main conclusion
For this noisy image I trust **Canny σ = 3** for the main object outlines, and **Canny σ = 1** on the clean image for fine detail. The right σ depends on the noise level: more noise needs more smoothing.

## Limitation
The **edge-pixel count does not measure correctness**. A high count can mean many false edges, and a low count can mean missed edges. There is no ground-truth edge map, so the judgement is visual. A proper evaluation would compare against hand-labelled edges (precision and recall).

## AI usage
I used Claude to structure the script and the table. I ran the code myself, checked the six edge maps and the zoomed regions, and wrote the conclusions from what I saw.
