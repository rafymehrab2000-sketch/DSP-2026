%% Lab 5: Edge Detection and Segmentation
% Author: Md Mehrab Hasan Rafy - based on the course lab code.
close all; clear; clc;
outdir = fileparts(mfilename('fullpath')); if isempty(outdir), outdir = pwd; end
addpath(fullfile(outdir,'..','..'));

I = im2double(rgb2gray(imread('peppers.png')));

%% 1) Sobel, Prewitt
edges_sobel   = edge(I,'Sobel');
edges_prewitt = edge(I,'Prewitt');
figure; montage({edges_sobel, edges_prewitt},'Size',[1 2]); title('Sobel | Prewitt edges');   % fig 1

%% 2) Canny
edges_canny = edge(I,'Canny',[0.05 0.2]);
figure; imshow(edges_canny); title('Canny edges');                        % fig 2

%% 3) LoG
edges_log = edge(I,'log');
figure; imshow(edges_log); title('Laplacian of Gaussian edges');          % fig 3

%% 4) Otsu threshold
level = graythresh(I);
BW = imbinarize(I,level);
figure; montage({I,BW},'Size',[1 2]); title(sprintf('Original | Otsu mask (level = %.3f)', level));   % fig 4

%% 5) Label regions (raw and cleaned)
[L,num] = bwlabel(BW);
BWc = bwareaopen(imfill(imopen(BW, strel('disk',3)),'holes'), 500);
[Lc,numc] = bwlabel(BWc);
figure; montage({label2rgb(L,'jet','k','shuffle'), label2rgb(Lc,'jet','k','shuffle')},'Size',[1 2]);   % fig 5
title(sprintf('Labeled regions: raw = %d | cleaned = %d', num, numc));

%% numbers
fid = fopen(fullfile(outdir,'results.txt'),'w');
fprintf(fid,'Edge pixels: Sobel %d | Prewitt %d | Canny %d | LoG %d\n', ...
    nnz(edges_sobel), nnz(edges_prewitt), nnz(edges_canny), nnz(edges_log));
fprintf(fid,'Otsu level = %.3f | regions raw = %d | regions after cleaning = %d\n', level, num, numc);
fclose(fid); type(fullfile(outdir,'results.txt'));

savefigs(outdir);
