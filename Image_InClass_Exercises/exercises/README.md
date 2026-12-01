# Image Processing – In-Class Exercises 1–6

Script: `exercises.m`, with one section per exercise. To get the required files: open it in MATLAB, **Save As → `exercises.mlx`**, run it, then **Export → PDF** (`exercises.pdf`).
Images used (MATLAB samples, not uploaded): `cameraman.tif`, `pout.tif`, `coins.png`.

| Ex | Figures | Short answers ("Think about") |
|---|---|---|
| 1 Quantization | ex1_quantization, ex1_downsampling | Still recognisable at **2 bits**. At 1 bit only the silhouette is left. Plain `I(1:8:end)` decimation shows **aliasing** (jagged edges, false patterns in the grass). `imresize` low-pass filters first, so there is no aliasing. |
| 2 Degradations | ex2_degradations | Gaussian and S&P noise are **additive**. The brightness ramp is **multiplicative**. Motion blur is a **convolution**. The **median filter** fixes salt & pepper. |
| 3 Contrast/geometry | ex3_histogram, ex3_contrast, ex3_interpolation | pout's histogram is squeezed into a narrow middle range. `histeq` and `imadjust` look best. γ < 1 brightens because x^0.5 > x for 0 < x < 1. **Bicubic** interpolates smooth values between pixels, while **nearest** just repeats blocks. |
| 4 Filter & compare | ex4_psnr.csv, ex4_spectrum | Gaussian and mean filters win for Gaussian noise, and the **median wins clearly for S&P** (see the PSNR table). Blurring **removes the outer high-frequency part** of the spectrum. |
| 5 Edges | ex5_edges | A larger Canny σ gives fewer, smoother, longer edges. Smoothing the noisy image first removes many false edge pixels. The printed count shows how many. |
| 6 Coins | ex6_cleaning, ex6_labels | imopen removes small specks, imfill fills dark holes inside coins, and bwareaopen removes the remaining small blobs. The area of each coin and the largest coin are printed. In coins.png the coins don't touch, so they stay separate. Touching coins would merge and would need watershed. |

**AI usage:** Claude helped me write the exercise code. I ran each section and wrote the answers from my figures and printed values.
