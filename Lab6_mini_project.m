%% Lab 6 - Mini Project: Integrated Image Processing Pipeline
% Author: Md Mehrab Hasan Rafy
% PROBLEM: a cheap camera gives a dark, low-contrast and noisy photo.
%   Goal: make the object outlines clearly visible (e.g. for counting/inspection).
% IMAGE: pout.tif (MATLAB sample, low-contrast) + simulated camera noise.
% PIPELINE: denoise (median) -> enhance contrast (imadjust) -> edges (Canny)
%           + frequency-domain low-pass for comparison.
close all; clear; clc;
outdir = fileparts(mfilename('fullpath')); if isempty(outdir), outdir = pwd; end
addpath(fullfile(outdir,'..','..'));
rng(6);

%% 1) Load image and simulate a poor camera
I_ref = im2double(imread('pout.tif'));                 % low-contrast reference
I = imnoise(I_ref, 'salt & pepper', 0.03);             % dead / hot pixels
I = imnoise(I, 'gaussian', 0, 0.002);                  % sensor noise

%% 2) Pre-process: noise removal (median 3x3 -> good for impulses, keeps edges)
I_filt = medfilt2(I, [3 3]);

%% 3) Enhance contrast (linear stretch of the used grey range to 0..1)
lims  = stretchlim(I_filt, [0.01 0.99]);
I_enh = imadjust(I_filt, lims, [0 1]);

%% 4) Features: edges (Canny) on noisy vs processed image
edges_raw = edge(I, 'Canny', [0.1 0.25]);
edges     = edge(I_enh, 'Canny', [0.1 0.25]);

%% 5) Frequency domain: ideal low-pass (radius 60) on the enhanced image
F = fftshift(fft2(I_enh)); [M,N] = size(F);
[u,v] = meshgrid((-floor(N/2)):(ceil(N/2)-1), (-floor(M/2)):(ceil(M/2)-1));
H = double(sqrt(u.^2 + v.^2) < 60);
I_lp = real(ifft2(ifftshift(F .* H)));

%% 6) Visualisation
figure; montage({I, I_filt, I_enh, edges, mat2gray(I_lp)}, 'Size', [1 5]);       % fig 1
title('Noisy input | Median denoised | Contrast enhanced | Canny edges | Frequency LP');
figure; montage({edges_raw, edges}, 'Size', [1 2]);                               % fig 2
title(sprintf('Canny on noisy input (%d px) | Canny after pipeline (%d px)', nnz(edges_raw), nnz(edges)));
figure;                                                                            % fig 3
subplot(1,2,1); imhist(I_filt); title('Histogram before imadjust (narrow)');
subplot(1,2,2); imhist(I_enh);  title('Histogram after imadjust (full range)');
figure; imshow(log(1 + abs(F)), []); title('Log spectrum of the enhanced image');  % fig 4

%% 7) Numbers for the report
fid = fopen(fullfile(outdir,'results.txt'),'w');
fprintf(fid,'PSNR vs clean reference: noisy %.2f dB | median %.2f dB\n', psnr(I, I_ref), psnr(I_filt, I_ref));
fprintf(fid,'Grey range used: before imadjust %.2f..%.2f | after %.2f..%.2f\n', ...
    min(I_filt(:)), max(I_filt(:)), min(I_enh(:)), max(I_enh(:)));
fprintf(fid,'Edge pixels: Canny on noisy input %d | after pipeline %d\n', nnz(edges_raw), nnz(edges));
fclose(fid); type(fullfile(outdir,'results.txt'));

savefigs(outdir);
cd ..
zip('Lab6.zip','Lab6_Mini_Project')
