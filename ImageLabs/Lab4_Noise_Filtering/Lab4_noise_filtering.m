%% Lab 4: Noise and Filtering
% Author: Md Mehrab Hasan Rafy - based on the course lab code.
close all; clear; clc;
outdir = fileparts(mfilename('fullpath')); if isempty(outdir), outdir = pwd; end
addpath(fullfile(outdir,'..','..'));
rng(4);

I = im2double(rgb2gray(imread('peppers.png')));

%% 1) Add noise
I_gauss = imnoise(I,'gaussian',0,0.01);
I_sp    = imnoise(I,'salt & pepper',0.05);
figure; montage({I, I_gauss, I_sp},'Size',[1 3]);                         % fig 1
title('Original | Gaussian noise | Salt & pepper noise');

%% 2) Metrics before filtering
snr_db = @(X) 10*log10(sum(I(:).^2)/sum((X(:)-I(:)).^2));

%% 3) Linear filters
h_avg = fspecial('average',3);
h_g   = fspecial('gaussian',[3 3],0.7);
I_avg_gauss   = imfilter(I_gauss,h_avg,'replicate');
I_avg_sp      = imfilter(I_sp,h_avg,'replicate');
I_gauss_gauss = imfilter(I_gauss,h_g,'replicate');
I_gauss_sp    = imfilter(I_sp,h_g,'replicate');

%% 4) Median filter
I_med_gauss = medfilt2(I_gauss,[3 3]);
I_med_sp    = medfilt2(I_sp,[3 3]);
figure; montage({I_avg_sp, I_med_sp, I_avg_gauss, I_med_gauss},'Size',[2 2]);    % fig 2
title('Top: Avg vs Median (S&P) | Bottom: Avg vs Median (Gaussian)');

% zoom to see edges
r = 150:270; c = 200:320;
figure; montage({I(r,c), I_sp(r,c), I_avg_sp(r,c), I_med_sp(r,c)},'Size',[1 4]);  % fig 3
title('Zoom: original | S&P | mean 3x3 | median 3x3');

%% 5) Metrics table
names = {'Noisy';'Mean 3x3';'Gaussian 3x3';'Median 3x3'};
G = {I_gauss, I_avg_gauss, I_gauss_gauss, I_med_gauss};
P = {I_sp,    I_avg_sp,    I_gauss_sp,    I_med_sp};
fid = fopen(fullfile(outdir,'results.txt'),'w');
fprintf(fid,'%-13s | Gaussian noise: MSE     SNR(dB) | Salt&pepper: MSE     SNR(dB)\n', 'Method');
for k = 1:4
    fprintf(fid,'%-13s | %20.5f %8.2f | %17.5f %8.2f\n', names{k}, ...
        immse(G{k},I), snr_db(G{k}), immse(P{k},I), snr_db(P{k}));
end
fclose(fid); type(fullfile(outdir,'results.txt'));

savefigs(outdir);
