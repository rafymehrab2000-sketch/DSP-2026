# Lab 6 – Mini Project: Integrated Image Processing Pipeline

Script: `Lab6_mini_project.m`. Figures: `fig_01` … `fig_04`. Numbers: `results.txt`.

## Problem
A cheap camera gives a **dark, low-contrast and noisy** photo (dead/hot pixels plus sensor noise). The goal is to make the object outlines clearly visible, e.g. for inspection or counting.
**Image:** `pout.tif` (MATLAB sample, already low-contrast). I added 3 % salt-and-pepper noise and light Gaussian noise to simulate the camera.

## Pipeline
| Stage | MATLAB | DSP idea |
|---|---|---|
| 1. Denoise | `medfilt2(I,[3 3])` | **Non-linear filter**: removes impulse noise while keeping edges (a mean filter would smear the dots) |
| 2. Enhance | `imadjust(I, stretchlim(I), [0 1])` | **Point operation / amplitude mapping**: stretches the narrow grey range to the full 0–1 range |
| 3. Edges | `edge(I,'Canny')` | **High-pass / gradient**: edges are high spatial frequencies. Canny smooths, then uses 2 thresholds |
| 4. Frequency LP | `fft2`, circular mask r < 60, `ifft2` | **Convolution theorem**: low-pass by multiplying in the frequency domain |

![pipeline](fig_01.png)
![edges](fig_02.png)
![histograms](fig_03.png)

## Results
- **Denoising:** PSNR against the clean reference rises after the median filter (`results.txt`), and the black/white dots disappear.
- **Contrast:** the histogram goes from a narrow peak in the middle to the full range (fig 3), so faces, clothes and background separate clearly.
- **Edges:** Canny on the raw noisy image finds many false edges at the noise dots. After the pipeline, the edge count drops a lot, and the remaining edges are the real outlines (fig 2).
- **Frequency low-pass:** smooths the image but shows slight **ringing** next to strong edges, because the ideal mask has a hard cut-off (sinc in space).

## Discussion
- **Order matters:** denoise **before** enhancing. `imadjust` would also stretch the noise, and Canny would turn noise into edges.
- **Limitations:** the Canny thresholds and the low-pass radius were chosen by eye for this image. The noise is simulated. There's no ground-truth edge map, so "better edges" is judged visually plus by the edge count.
- **Improvements:** a Gaussian low-pass instead of the ideal one (no ringing), adaptive thresholds, or the Wiener filter / a denoising network (Lab 7) for Gaussian noise.

**AI usage:** Claude helped structure the pipeline script. I ran it in MATLAB and checked the figures and the numbers in `results.txt`.
