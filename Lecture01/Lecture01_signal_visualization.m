%% Lecture 01 - Signal Visualization with MATLAB
% Author: Md Mehrab Hasan Rafy
% Creates sine waves, compares frequency / amplitude, adds noise,
% and saves the figures into this folder.
clear; close all; clc;
outdir = fileparts(mfilename('fullpath'));
if isempty(outdir), outdir = pwd; end

fs = 1000;                 % sampling frequency (Hz) - fine enough to look continuous
t  = 0:1/fs:1-1/fs;        % 1 second time axis

%% Task 1: Sine wave, A = 1, f = 5 Hz
A = 1; f = 5;
x = A*sin(2*pi*f*t);
figure('Color','w');
plot(t, x, 'LineWidth', 1.5);
title('Task 1: Sine wave, A = 1, f = 5 Hz');
xlabel('Time (s)'); ylabel('Amplitude'); grid on;
saveas(gcf, fullfile(outdir, 'sine_5Hz.png'));

%% Task 2: Different frequencies (2, 5, 10 Hz)
freqs = [2 5 10];
figure('Color','w');
for k = 1:3
    subplot(3,1,k);
    plot(t, sin(2*pi*freqs(k)*t), 'LineWidth', 1.2);
    title(sprintf('f = %d Hz', freqs(k)));
    xlabel('Time (s)'); ylabel('Amplitude'); grid on;
end
sgtitle('Task 2: Frequency comparison');
saveas(gcf, fullfile(outdir, 'frequency_comparison.png'));

%% Task 3: Different amplitudes (0.5, 1, 2), same frequency 5 Hz
amps = [0.5 1 2];
figure('Color','w');
for k = 1:3
    subplot(3,1,k);
    plot(t, amps(k)*sin(2*pi*5*t), 'LineWidth', 1.2);
    ylim([-2.2 2.2]);              % same scale so the difference is visible
    title(sprintf('A = %.1f, f = 5 Hz', amps(k)));
    xlabel('Time (s)'); ylabel('Amplitude'); grid on;
end
sgtitle('Task 3: Amplitude comparison');
saveas(gcf, fullfile(outdir, 'amplitude_comparison.png'));

%% Task 4: Add noise
rng(1);                           % same noise every run
clean = sin(2*pi*5*t);
noisy = clean + 0.3*randn(size(t));
figure('Color','w');
subplot(2,1,1); plot(t, clean, 'LineWidth', 1.2);
title('Clean signal (5 Hz)'); xlabel('Time (s)'); ylabel('Amplitude'); grid on;
subplot(2,1,2); plot(t, noisy);
title('Noisy signal (clean + Gaussian noise, \sigma = 0.3)');
xlabel('Time (s)'); ylabel('Amplitude'); grid on;
saveas(gcf, fullfile(outdir, 'clean_vs_noisy_signal.png'));

disp('Lecture 01 done - figures saved.');
