%% Lab 7: Traditional vs AI Gaussian-noise filters
% Author: Md Mehrab Hasan Rafy - based on the course lab code.
% Needs Image Processing Toolbox + Deep Learning Toolbox (denoisingNetwork).
close all; clear; clc;
outdir = fileparts(mfilename('fullpath')); if isempty(outdir), outdir = pwd; end
addpath(fullfile(outdir,'..','..'));
rng(7);

originalImage = im2double(imread('cameraman.tif'));
noiseSigma = 0.04;
noisyImage = imnoise(originalImage, 'gaussian', 0, noiseSigma^2);

% Traditional filters
meanF   = imfilter(noisyImage, fspecial('average',3), 'replicate');
medianF = medfilt2(noisyImage, [3 3]);
gaussF  = imgaussfilt(noisyImage, 1);
wienerF = wiener2(noisyImage, [5 5], noiseSigma^2);

% AI filter
try
    net = denoisingNetwork('DnCNN');
    aiF = denoiseImage(noisyImage, net);
    hasAI = true;
catch err
    warning('DnCNN not available (%s). Showing traditional filters only.', err.message);
    aiF = wienerF; hasAI = false;
end

figure('Position',[50 100 1400 400]);
imgs = {originalImage, noisyImage, meanF, medianF, gaussF, wienerF, aiF};
ttl  = {'Original','Noisy (\sigma=0.04)','Mean 3x3','Median 3x3','Gaussian \sigma=1','Wiener 5x5','AI (DnCNN)'};
for k = 1:7, subplot(1,7,k); imshow(imgs{k}); title(ttl{k}); end              % fig 1

% zoom on the face / camera
r = 40:140; c = 90:190;
figure('Position',[50 100 1400 300]);
for k = 1:7, subplot(1,7,k); imshow(imgs{k}(r,c)); title(ttl{k}); end         % fig 2

% metrics
fid = fopen(fullfile(outdir,'results.txt'),'w');
fprintf(fid,'%-22s | %8s | %9s | %6s\n','Method','MSE','PSNR(dB)','SSIM');
for k = 2:7
    if k == 7 && ~hasAI, continue; end
    fprintf(fid,'%-22s | %8.5f | %9.2f | %6.3f\n', strrep(ttl{k},'\sigma','sigma'), ...
        immse(imgs{k},originalImage), psnr(imgs{k},originalImage), ssim(imgs{k},originalImage));
end
fclose(fid); type(fullfile(outdir,'results.txt'));

savefigs(outdir);
