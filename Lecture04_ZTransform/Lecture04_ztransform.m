%% Lecture 04 - Z-Transform and Sample Delays
% Author: Md Mehrab Hasan Rafy
clear; clc; close all;
outdir = fileparts(mfilename('fullpath'));
if isempty(outdir), outdir = pwd; end

%% Part 1: x[n] = [1 2 1]  ->  X(z) = 1 + 2z^-1 + z^-2
x = [1 2 1];
n = 0:length(x)-1;
xDelayed = [0 x];                       % x[n-1]
nDelayed = 0:length(xDelayed)-1;

figure('Color','w');
subplot(2,1,1); stem(n, x, 'filled'); xlim([-0.5 3.5]);
title('Original Signal x[n]'); xlabel('Sample n'); ylabel('Amplitude'); grid on;
subplot(2,1,2); stem(nDelayed, xDelayed, 'filled'); xlim([-0.5 3.5]);
title('One-Sample Delay x[n-1]'); xlabel('Sample n'); ylabel('Amplitude'); grid on;
saveas(gcf, fullfile(outdir,'original_and_delayed.png'));

%% Part 2: H(z) = 0.5 + 0.5 z^-1
xInput = [x 0];
nOutput = 0:length(xInput)-1;
systems = {[0.5 0.5], [0.8 0.2]};
names   = {'H(z) = 0.5 + 0.5z^{-1}', 'H(z) = 0.8 + 0.2z^{-1}'};
files   = {'output_05_05.png', 'output_08_02.png'};
for k = 1:2
    b = systems{k}; a = 1;
    y = filter(b, a, xInput);
    figure('Color','w');
    subplot(2,1,1); stem(nOutput, xInput, 'filled');
    title('Input x[n]'); xlabel('Sample n'); ylabel('Amplitude'); grid on;
    subplot(2,1,2); stem(nOutput, y, 'filled');
    title(['Output y[n], ' names{k}]); xlabel('Sample n'); ylabel('Amplitude'); grid on;
    saveas(gcf, fullfile(outdir, files{k}));
    fprintf('%s  ->  y = %s\n', names{k}, mat2str(y));
end
