%% Image Processing In-Class Exercises 1-6
% Author: Md Mehrab Hasan Rafy
% Open in MATLAB -> Save As exercises.mlx -> Run -> Export to PDF (exercises.pdf)
clear; close all; clc;
root = fileparts(mfilename('fullpath')); if isempty(root), root = pwd; end

%% Exercise 1: pixels and quantization
I = imread('cameraman.tif');
fprintf('Size: %d x %d | class: %s\n', size(I,1), size(I,2), class(I));
q = @(X,b) uint8(floor(double(X)/2^(8-b))*2^(8-b) + 2^(8-b)/2);   % keep b bits
figure; montage({I, q(I,4), q(I,2), q(I,1)}, 'Size',[1 4]);
title('8 bit | 4 bit | 2 bit | 1 bit');
saveas(gcf, fullfile(root,'ex1_quantization.png'));
Inaive = I(1:8:end, 1:8:end);              % plain decimation -> aliasing
Iaa    = imresize(I, 1/8);                 % anti-aliasing low-pass first
figure; montage({imresize(Inaive,8,'nearest'), imresize(Iaa,8,'nearest')}, 'Size',[1 2]);
title('Downsample by 8: plain I(1:8:end) | imresize (anti-aliased)');
saveas(gcf, fullfile(root,'ex1_downsampling.png'));
% Think about: image is still recognisable at 2 bits, the 1-bit version only shows
% the silhouette. Aliasing is visible in the plain decimation (jagged tripod, grass).

%% Exercise 2: degrade an image
rng(1);
Id = im2double(I);
Ig  = imnoise(Id,'gaussian',0,0.01);
Isp = imnoise(Id,'salt & pepper',0.05);
Imb = imfilter(Id, fspecial('motion',15,30), 'replicate');
ramp = repmat(linspace(0.3,1,size(Id,2)), size(Id,1), 1);
Ir  = Id .* ramp;
figure; montage({Ig, Isp, Imb, Ir}, 'Size',[1 4]);
title('Gaussian | Salt & pepper | Motion blur | Brightness ramp');
saveas(gcf, fullfile(root,'ex2_degradations.png'));
% Think about: Gaussian noise is ADDITIVE (x + n); the ramp is MULTIPLICATIVE (x .* r).
% Motion blur is a convolution. The median filter will fix salt & pepper.

%% Exercise 3: contrast and geometry
P = imread('pout.tif');
figure; imhist(P); title('Histogram of pout.tif (narrow range = low contrast)');
saveas(gcf, fullfile(root,'ex3_histogram.png'));
Pd = im2double(P);
figure; montage({P, imadjust(P), imadjust(Pd,[],[],0.5), imadjust(Pd,[],[],2), histeq(P)}, 'Size',[1 5]);
title('Original | imadjust | gamma 0.5 | gamma 2 | histeq');
saveas(gcf, fullfile(root,'ex3_contrast.png'));
patch = P(100:139, 100:139);                            % 40x40 patch
figure; montage({imresize(patch,8,'nearest'), imresize(patch,8,'bicubic')}, 'Size',[1 2]);
title('40x40 patch x8: nearest | bicubic');
saveas(gcf, fullfile(root,'ex3_interpolation.png'));
% Think about: histeq/imadjust look best. Gamma < 1 brightens because x^0.5 > x for 0<x<1.
% Bicubic interpolates smoothly between pixels; nearest just copies blocks.

%% Exercise 4: filter and compare
F = {@(X) imfilter(X, fspecial('average',3),'replicate'), ...
     @(X) imgaussfilt(X,1), ...
     @(X) medfilt2(X,[3 3])};
fn = {'Mean 3x3';'Gaussian s=1';'Median 3x3'};
psnrG = zeros(3,1); psnrSP = zeros(3,1);
for k = 1:3
    psnrG(k)  = psnr(F{k}(Ig),  Id);
    psnrSP(k) = psnr(F{k}(Isp), Id);
end
T = table(fn, round(psnrG,2), round(psnrSP,2), 'VariableNames',{'Filter','PSNR_Gaussian','PSNR_SaltPepper'});
disp(T); writetable(T, fullfile(root,'ex4_psnr.csv'));
S0 = log(1+abs(fftshift(fft2(Id))));  S1 = log(1+abs(fftshift(fft2(imgaussfilt(Id,3)))));
figure; montage({mat2gray(S0), mat2gray(S1)}, 'Size',[1 2]);
title('Spectrum: original | blurred (Gaussian \sigma=3)');
saveas(gcf, fullfile(root,'ex4_spectrum.png'));
% Think about: Gaussian/mean win for Gaussian noise, median wins clearly for S&P.
% Blurring removes the outer (high-frequency) part of the spectrum: it becomes darker
% away from the centre.

%% Exercise 5: edges
Es = edge(Id,'sobel'); Ec1 = edge(Id,'canny',[],1); Ec2 = edge(Id,'canny',[],2); Ec3 = edge(Id,'canny',[],3);
figure; montage({Es, Ec1, Ec2, Ec3}, 'Size',[1 4]); title('Sobel | Canny \sigma=1 | \sigma=2 | \sigma=3');
saveas(gcf, fullfile(root,'ex5_edges.png'));
nNo = nnz(edge(Ig,'canny')); nSm = nnz(edge(imgaussfilt(Ig,2),'canny'));
fprintf('Canny on noisy image: %d edge px without smoothing, %d with smoothing (%d removed)\n', nNo, nSm, nNo-nSm);
% Think about: larger sigma -> fewer, smoother, longer edges. Smoothing removes most false
% edges caused by noise (see printed difference).

%% Exercise 6: segment and measure coins
C = imread('coins.png');
BW0 = imbinarize(C, graythresh(C));
BW1 = imopen(BW0, strel('disk',2));      % removes small bright specks
BW2 = imfill(BW1,'holes');               % fills dark spots inside coins
BW3 = bwareaopen(BW2, 100);              % removes remaining small blobs
[L, n] = bwlabel(BW3);
st = regionprops(L,'Area','Centroid');
figure; montage({BW0, BW1, BW2, BW3}, 'Size',[1 4]); title('Otsu | imopen | imfill | bwareaopen');
saveas(gcf, fullfile(root,'ex6_cleaning.png'));
figure; imshow(label2rgb(L,'jet','k','shuffle')); hold on;
for k = 1:n, text(st(k).Centroid(1), st(k).Centroid(2), num2str(k), 'Color','w','FontWeight','bold'); end
title(sprintf('%d coins labelled', n));
saveas(gcf, fullfile(root,'ex6_labels.png'));
areas = [st.Area]';
disp(table((1:n)', areas, 'VariableNames',{'Coin','Area_px'}));
[~, big] = max(areas); fprintf('Largest coin: #%d (%d px)\n', big, areas(big));
% Think about: imopen removes specks, imfill closes holes inside coins, bwareaopen removes
% leftover small objects. In coins.png the coins do not touch, so they stay separate;
% touching coins would merge into one label (would need watershed).
