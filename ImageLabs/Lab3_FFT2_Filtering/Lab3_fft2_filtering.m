%% Lab 3: Frequency-Domain Filtering with fft2
% Author: Md Mehrab Hasan Rafy - based on the course lab code.
close all; clear; clc;
outdir = fileparts(mfilename('fullpath')); if isempty(outdir), outdir = pwd; end
addpath(fullfile(outdir,'..','..'));

if exist('peppers.png','file'), I0 = imread('peppers.png');
else, I0 = repmat(imread('cameraman.tif'),1,1,3); end
I = im2double(rgb2gray(I0)); [M,N] = size(I);

%% 1) Magnitude spectrum
F = fft2(I); Fshift = fftshift(F); S = log(1 + abs(Fshift));
figure; subplot(1,2,1); imshow(I,[]); title('Image');                    % fig 1
subplot(1,2,2); imshow(S,[]); title('Log-magnitude spectrum (centered)');

%% 2) Ideal & Gaussian low-pass masks
[u,v] = meshgrid((-floor(N/2)):(ceil(N/2)-1), (-floor(M/2)):(ceil(M/2)-1));
D = sqrt(u.^2 + v.^2);
D0 = 40; H_ideal_LP = double(D <= D0);
sigma = 20; H_gauss_LP = exp(-(D.^2)/(2*sigma^2));
figure; subplot(1,2,1); imshow(H_ideal_LP); title('Ideal LP mask (D0 = 40)');   % fig 2
subplot(1,2,2); imshow(H_gauss_LP); title('Gaussian LP mask (\sigma = 20)');

%% 3) Apply LP filters
G_ideal = real(ifft2(ifftshift(H_ideal_LP .* Fshift)));
G_gauss = real(ifft2(ifftshift(H_gauss_LP .* Fshift)));
figure; montage({I, G_ideal, G_gauss}, 'Size', [1 3]);                   % fig 3
title('Original | Ideal LP | Gaussian LP (ringing vs smooth)');

%% 4) High-pass via complement
H_gauss_HP = 1 - H_gauss_LP;
G_hp = mat2gray(real(ifft2(ifftshift(H_gauss_HP .* Fshift))));
figure; montage({I, G_hp}, 'Size', [1 2]); title('Original | Gaussian High-pass result');   % fig 4

%% 5) Spatial vs frequency-domain Gaussian LP
g1d = fspecial('gaussian',[1 7], 1.2);
I_spatial_gauss = imfilter(I, g1d'*g1d, 'replicate');
figure; montage({I_spatial_gauss, G_gauss}, 'Size', [1 2]);              % fig 5
title('Spatial Gaussian (\sigma=1.2 px) | Frequency Gaussian (\sigma=20 bins)');

% matched check: spatial sigma s corresponds to frequency sigma N/(2*pi*s)
s = 1.2;
Hm = exp(-((u/N).^2 + (v/M).^2) * (2*pi^2*s^2));
G_match = real(ifft2(ifftshift(Hm .* Fshift)));
I_match = imfilter(I, fspecial('gaussian', 9, s), 'circular');
fprintf('Matched spatial vs frequency Gaussian, mean abs diff = %.2e\n', mean(abs(G_match(:)-I_match(:))));

savefigs(outdir);
