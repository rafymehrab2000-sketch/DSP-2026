%% Lab 2: 2D Convolution & FIR Filters (Blur, Sharpen, Edges)
% Author: Md Mehrab Hasan Rafy - based on the course lab code.
close all; clear; clc;
outdir = fileparts(mfilename('fullpath')); if isempty(outdir), outdir = pwd; end
addpath(fullfile(outdir,'..','..'));

if exist('peppers.png','file'), I0 = imread('peppers.png');
else, I0 = repmat(imread('cameraman.tif'),1,1,3); end
I = im2double(rgb2gray(I0));

%% 1) Delta image & impulse response
delta = zeros(101,101); delta(51,51) = 1;
h_avg = ones(3,3)/9;
H_vis = conv2(delta, h_avg, 'same');
figure; imagesc(H_vis(46:56,46:56)); axis image off; colorbar;           % fig 1
title('Impulse response of 3x3 average (zoom)');

%% 2) Low-pass: box vs Gaussian, separability
h_box3 = ones(3,3)/9; h_box7 = ones(7,7)/49;
sigma = 1.2; g1d = fspecial('gaussian',[1 7], sigma);
h_gauss = g1d'*g1d;                                    % separable 2D kernel
I_box3  = imfilter(I, h_box3, 'replicate');
I_box7  = imfilter(I, h_box7, 'replicate');
I_gauss = imfilter(I, h_gauss, 'replicate');
figure; montage({I, I_box3, I_box7, I_gauss},'Size',[1 4]);              % fig 2
title('Original | Box 3x3 | Box 7x7 | Gaussian (separable)');
% separability check: two 1D passes = one 2D pass
I_sep = imfilter(imfilter(I, g1d, 'replicate'), g1d', 'replicate');
fprintf('Separable vs 2D Gaussian max difference: %g\n', max(abs(I_sep(:)-I_gauss(:))));

%% 3) Unsharp masking
I_blur = imfilter(I, h_gauss, 'replicate');
mask = I - I_blur; gain = 1.0;
I_sharp = max(min(I + gain*mask,1),0);
figure; montage({I, I_blur, mat2gray(mask), I_sharp},'Size',[1 4]);      % fig 3
title('Original | Blur | High-freq mask | Sharpened');

%% 4) Edges: Sobel & Laplacian
h_sobel_x = fspecial('sobel'); h_sobel_y = h_sobel_x';
Gx = imfilter(I, h_sobel_x, 'replicate'); Gy = imfilter(I, h_sobel_y, 'replicate');
Gmag = hypot(Gx, Gy);
h_lap = fspecial('laplacian', 0.2); I_lap = imfilter(I, h_lap, 'replicate');
figure; montage({mat2gray(Gx), mat2gray(Gy), mat2gray(Gmag), mat2gray(I_lap)},'Size',[1 4]);   % fig 4
title('Sobel Gx | Sobel Gy | Gradient magnitude | Laplacian');

%% 5) Correlation vs convolution
C1 = conv2(I, h_box3, 'same');
C2 = imfilter(I, h_box3, 'conv', 'same');
fprintf('Max difference (conv2 vs imfilter conv): %g\n', max(abs(C1(:)-C2(:))));

%% 6) Boundary handling
I_zero = imfilter(I, h_box7);                     % default: zero padding
I_rep = imfilter(I, h_box7, 'replicate');
I_sym = imfilter(I, h_box7, 'symmetric');
I_cir = imfilter(I, h_box7, 'circular');
figure; montage({I_zero(1:60,1:60), I_rep(1:60,1:60), I_sym(1:60,1:60), I_cir(1:60,1:60)},'Size',[1 4]);  % fig 5
title('Top-left corner: zero | replicate | symmetric | circular');

savefigs(outdir);
