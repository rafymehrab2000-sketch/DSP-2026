# Lab 2 – 2D Convolution & FIR Filters

Script: `Lab2_2d_convolution.m`. Image: `peppers.png` in grayscale. Figures: `fig_01` … `fig_05`.

| Section | Figure | Explanation |
|---|---|---|
| 1 Impulse response | fig_01 | Convolving a single bright pixel (delta) with the 3×3 average gives a 3×3 square of value 1/9. **The kernel *is* the impulse response h[m,n]**, just like a 1D FIR filter. |
| 2 Box vs Gaussian | fig_02 | All three blur the image (low-pass). The 7×7 box blurs most and gives a slightly "blocky" blur. The Gaussian blur looks more natural. |
| 3 Unsharp masking | fig_03 | mask = I − blur(I) contains only the high frequencies (edges). Adding it back sharpens the image. |
| 4 Sobel / Laplacian | fig_04 | Sobel Gx finds vertical edges, Gy horizontal edges, and the magnitude finds all edges. The Laplacian (2nd derivative) responds to fine detail and noise. |
| 5 conv vs correlation | console | The difference is 0, because the box kernel is symmetric and flipping it changes nothing. |
| 6 Boundaries | fig_05 | Zero padding gives a dark border. Replicate and symmetric look natural. Circular wraps the opposite edge into the corner. |

## Reflections
1. **Why is Gaussian preferred over a large box?** A box kernel has a sinc-shaped frequency response with side lobes, so some high frequencies leak through and you can get ringing or blocky artefacts. The Gaussian's frequency response is also Gaussian: smooth, with no side lobes. That gives a cleaner, more natural blur.
2. **Separability:** a separable N×N kernel can be applied as two 1D passes (rows, then columns). The cost per pixel drops from N² to 2N multiplications, so 49 → 14 for 7×7. My check shows the difference between the two methods is about 1e-16 (same result).
3. **Boundary modes:** they only affect a band about half a kernel wide at the image border. Zero padding darkens the edges and corners, replicate and symmetric keep the brightness, and circular brings in pixels from the opposite side, which looks wrong for normal photos.

**AI usage:** Claude helped me add the separability check and the zoomed corner comparison. I verified the console differences and the figures.
