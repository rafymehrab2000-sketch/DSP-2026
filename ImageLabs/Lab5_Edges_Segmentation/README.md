# Lab 5 – Edge Detection and Segmentation

Script: `Lab5_edges_segmentation.m`. Image: `peppers.png` in grayscale. Figures: `fig_01` … `fig_05`. Counts: `results.txt`.

| Section | Figure | Observation |
|---|---|---|
| Sobel / Prewitt | fig_01 | Similar results. Strong outlines, but broken and sometimes thick edges, and weak edges are missed. |
| Canny | fig_02 | Thin, continuous, 1-pixel-wide edges around every pepper. |
| LoG | fig_03 | Closed contours from zero crossings, but more small spurious edges from texture. |
| Otsu | fig_04 | Splits the image into bright and dark peppers. Shadows and reflections create holes and small blobs. |
| Labels | fig_05 | The raw mask gives many tiny regions. After opening, hole filling and removal of areas < 500 px, only the main objects remain. |

## Reflections
1. **Thinnest, cleanest edges?** **Canny**. It is the only one that gives single-pixel, connected outlines with few isolated noise points.
2. **Why does Canny beat simple gradient filters?** It is a multi-stage method: (1) Gaussian smoothing to suppress noise, (2) gradient magnitude and direction, (3) **non-maximum suppression**, which thins edges to 1 px, and (4) **hysteresis with two thresholds**, so weak edge pixels are kept only if they connect to strong ones. Sobel and Prewitt just threshold the gradient magnitude.
3. **How does Otsu relate to the histogram?** Otsu searches the grey-level histogram for the threshold that **maximises the between-class variance**, which is the same as minimising the within-class variance of the two groups. It works best when the histogram is bimodal (objects vs background). Peppers has many grey levels, so the split is not perfect.

**Edges as high frequencies:** an edge is a sudden change in intensity, which means large spatial derivatives and therefore strong high-frequency content. That's why edge detectors behave like high-pass filters, and why noise (also high-frequency) creates false edges unless the image is smoothed first.

**AI usage:** Claude suggested the clean-up steps (imopen, imfill, bwareaopen) to compare raw and cleaned labels. I checked the region counts.
