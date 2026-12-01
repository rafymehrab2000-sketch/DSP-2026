%% Lab 1: Image as a 2D Signal (Sampling, Quantization, Histograms, Enhancement)
% Author: Md Mehrab Hasan Rafy - based on the course lab code.
% All figures are saved as fig_NN.png in this folder.
close all; clear; clc;
outdir = fileparts(mfilename('fullpath')); if isempty(outdir), outdir = pwd; end
addpath(fullfile(outdir,'..','..'));          % for savefigs.m

%% 0) Load and inspect an image
if exist('peppers.png','file'), I_rgb = imread('peppers.png');
else, I_rgb = repmat(imread('cameraman.tif'),1,1,3); end
figure; imshow(I_rgb); title('Original RGB');                         % fig 1
if size(I_rgb,3)==3, I = rgb2gray(I_rgb); else, I = I_rgb; end
figure; imshow(I); title('Grayscale');                                 % fig 2
fprintf('Class: %s | Range: [%g, %g] | Size: %d x %d\n', class(I), ...
    double(min(I(:))), double(max(I(:))), size(I,1), size(I,2));

%% 1) Quantization and dynamic range
I8 = I;
I6 = uint8(floor(double(I)/4)*4);      % ~6 bits (64 levels)
I4 = uint8(floor(double(I)/16)*16);    % ~4 bits (16 levels)
I2 = uint8(floor(double(I)/64)*64);    % extra: ~2 bits (4 levels)
figure; montage({I8,I6,I4,I2},'Size',[1 4]);                            % fig 3
title('Quantization: 8-bit | ~6-bit | ~4-bit | ~2-bit');

%% 2) Histogram and contrast stretching
figure; subplot(1,2,1); imhist(I); title('Histogram (original)');      % fig 4
I_norm = mat2gray(I);
I_stretch = imadjust(I,[0.2 0.8],[0 1]);
subplot(1,2,2); imhist(I_stretch); title('Histogram (stretched)');
figure; montage({I, im2uint8(I_norm), im2uint8(I_stretch)},'Size',[1 3]);   % fig 5
title('Original | Normalized | Contrast-stretched');

%% 3) Gamma correction
I_gamma_low  = imadjust(I,[],[],0.6);
I_gamma_high = imadjust(I,[],[],1.6);
figure; montage({I,I_gamma_low,I_gamma_high},'Size',[1 3]);             % fig 6
title('Gamma: original | gamma=0.6 | gamma=1.6');

%% 4) Sampling and aliasing
scale = 0.1;
I_small = imresize(I, scale, 'nearest');
I_back  = imresize(I_small, size(I), 'nearest');
I_small_aa = imresize(I, scale);                 % default = bicubic + anti-aliasing
I_back_aa  = imresize(I_small_aa, size(I), 'nearest');
figure; montage({I, I_back, I_back_aa}, 'Size', [1 3]);                 % fig 7
title('Original | 10% nearest (aliasing) | 10% with anti-aliasing');

savefigs(outdir);
