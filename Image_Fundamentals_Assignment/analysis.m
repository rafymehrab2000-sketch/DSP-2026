%% Individual Assignment - Image Processing Fundamentals
% Option C - Compare edge detectors (cameraman.tif)
% Author: Md Mehrab Hasan Rafy
% Tip: open in MATLAB and "Save As" analysis.mlx (Live Script), run it,
% then Export to PDF -> analysis.pdf
clear; close all; clc;
root = fileparts(mfilename('fullpath')); if isempty(root), root = pwd; end
res = fullfile(root,'results'); if ~exist(res,'dir'), mkdir(res); end

%% Data
I = im2double(imread('cameraman.tif'));      % 256x256 grayscale sample image
rng(42);
In = imnoise(I,'gaussian',0,0.01);

%% Three detectors on clean and noisy image (default thresholds)
det = @(X) {edge(imgaussfilt(X,1),'sobel'), edge(X,'canny',[],1), edge(X,'canny',[],3)};
Ec = det(I); En = det(In);
names = {'Sobel (Gauss \sigma=1 first)','Canny \sigma=1','Canny \sigma=3'};

figure('Color','w','Position',[50 50 1100 750]);
for k = 1:3
    subplot(2,3,k);   imshow(Ec{k}); title(['Clean: ' names{k}]);
    subplot(2,3,k+3); imshow(En{k}); title(['Noisy: ' names{k}]);
end
saveas(gcf, fullfile(res,'edge_maps_6.png'));

%% Edge-pixel counts
T = table(string(strrep(names,'\sigma','sigma'))', ...
    cellfun(@nnz,Ec)', cellfun(@nnz,En)', ...
    'VariableNames',{'Detector','EdgePixels_Clean','EdgePixels_Noisy'});
T.Increase_pct = round(100*(T.EdgePixels_Noisy - T.EdgePixels_Clean)./T.EdgePixels_Clean,1);
disp(T);
writetable(T, fullfile(res,'edge_counts.csv'));

%% Zoom on one region: sky (top-left) and camera/tripod (centre)
r1 = 1:80; c1 = 1:80;          % sky: should have NO edges
r2 = 60:180; c2 = 90:200;      % camera + hand: fine details
figure('Color','w','Position',[50 50 1100 500]);
for k = 1:3
    subplot(2,3,k);   imshow(En{k}(r1,c1)); title(['Noisy sky: ' names{k}]);
    subplot(2,3,k+3); imshow(Ec{k}(r2,c2)); title(['Clean camera: ' names{k}]);
end
saveas(gcf, fullfile(res,'zoom_regions.png'));
