%% Lecture 03 - Discrete-Time Signal Operations and Convolution
% Author: Md Mehrab Hasan Rafy
clear; close all; clc;
outdir = fileparts(mfilename('fullpath'));
if isempty(outdir), outdir = pwd; end

rng(1);                                   % same noise each run

%% Clean and noisy signal
n = 0:100;
clean = sin(0.1*pi*n);                    % period = 20 samples
noise = 0.4*randn(size(n));
measured = clean + noise;

figure('Color','w');
plot(n,clean,'b','LineWidth',1.5); hold on;
plot(n,measured,'Color',[0.6 0.6 0.6]);
grid on; xlabel('Sample index n'); ylabel('Amplitude');
title('Clean and Noisy Signals'); legend('Clean Signal','Noisy Signal');
saveas(gcf, fullfile(outdir,'clean_and_noisy.png'));

%% Task 1: Amplitude scaling (x2)
scaled = 2*measured;

%% Task 2: Delay by 5 samples (zeros in front)
delay = 5;
delayed = [zeros(1,delay) measured];
n_measured = 0:length(measured)-1;
n_delayed  = 0:length(delayed)-1;

figure('Color','w');
subplot(2,1,1);
plot(n, measured, 'Color',[0.5 0.5 0.5]); hold on;
plot(n, scaled, 'r', 'LineWidth', 1.2);
grid on; xlabel('Sample index n'); ylabel('Amplitude');
title('Task 1: Amplitude scaling (y[n] = 2x[n])'); legend('Noisy x[n]','Scaled 2x[n]');
subplot(2,1,2);
stem(n_measured(1:30), measured(1:30), 'b'); hold on;
stem(n_delayed(1:30), delayed(1:30), 'r', 'filled');
grid on; xlabel('Sample index n'); ylabel('Amplitude');
title('Task 2: Delay by 5 samples (y[n] = x[n-5]), first 30 samples');
legend('Noisy x[n]','Delayed x[n-5]');
saveas(gcf, fullfile(outdir,'signal_operations.png'));

%% Task 3: 5-point moving average
h5 = ones(1,5)/5;                         % impulse response h[n]
filtered5 = conv(measured,h5,'same');

figure('Color','w');
plot(n,clean,'b','LineWidth',1.5); hold on;
plot(n,measured,'Color',[0.7 0.7 0.7]);
plot(n,filtered5,'r','LineWidth',1.5);
grid on; xlabel('Sample index n'); ylabel('Amplitude');
title('Task 3: 5-point moving-average filter');
legend('Clean','Noisy','5-point filtered');
saveas(gcf, fullfile(outdir,'noise_filtering.png'));

%% Task 4: 15-point moving average
h15 = ones(1,15)/15;
filtered15 = conv(measured,h15,'same');

figure('Color','w');
plot(n,clean,'b','LineWidth',1.5); hold on;
plot(n,measured,'Color',[0.75 0.75 0.75]);
plot(n,filtered5,'r-','LineWidth',1.4);
plot(n,filtered15,'g--','LineWidth',1.8);
grid on; xlabel('Sample index n'); ylabel('Amplitude');
title('Task 4: 5-point vs 15-point moving average');
legend('Clean','Noisy','5-point','15-point');
saveas(gcf, fullfile(outdir,'filter_comparison.png'));

%% Numbers to support the README
rmse = @(a) sqrt(mean((a-clean).^2));
fid = fopen(fullfile(outdir,'results.txt'),'w');
fprintf(fid,'RMSE vs clean:  noisy = %.3f | 5-point = %.3f | 15-point = %.3f\n', ...
    rmse(measured), rmse(filtered5), rmse(filtered15));
fprintf(fid,'Peak amplitude (samples 20-80): clean = %.2f | 5-point = %.2f | 15-point = %.2f\n', ...
    max(abs(clean(20:80))), max(abs(filtered5(20:80))), max(abs(filtered15(20:80))));
% theoretical gain of an N-point moving average at w = 0.1*pi
for N = [5 15]
    g = abs(sum(exp(-1j*0.1*pi*(0:N-1))))/N;
    fprintf(fid,'Gain of %d-point MA at the signal frequency: %.2f\n', N, g);
end
fclose(fid);
type(fullfile(outdir,'results.txt'));
