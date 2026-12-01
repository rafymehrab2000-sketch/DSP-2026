%% Lecture 06 In-Class - Inspect and filter a WAV file
% Author: Md Mehrab Hasan Rafy
% If "input.wav" (teacher's file) is in this folder it is used.
% Otherwise a test WAV is created from MATLAB's 'handel' sample with
% added high-frequency hiss, so the script always runs.
clear; close all; clc;
outdir = fileparts(mfilename('fullpath'));
if isempty(outdir), outdir = pwd; end
wavFile = fullfile(outdir,'input.wav');

if ~isfile(wavFile)
    load handel; rng(3);
    hiss = highpass(0.05*randn(size(y)), 2500, Fs);   % hiss above 2.5 kHz
    audiowrite(wavFile, 0.9*(y+hiss)/max(abs(y+hiss)), Fs);
end

%% 1) Inspect
[x, fs] = audioread(wavFile);
info = audioinfo(wavFile);
fprintf('Fs = %d Hz | duration = %.2f s | channels = %d\n', fs, info.Duration, info.NumChannels);
if size(x,2) > 1, x = mean(x,2); end                 % stereo -> mono

%% 2) Unwanted component = high-frequency hiss -> low-pass filter
fc = 2000;                                           % cutoff (Hz)
[b,a] = butter(6, fc/(fs/2), 'low');
y = filtfilt(b, a, x);

%% 3) Compare (same scales)
t = (0:numel(x)-1)/fs; idx = t>1 & t<1.05;
figure('Color','w','Position',[100 100 1000 700]);
subplot(2,2,1); plot(t(idx), x(idx)); ylim([-1 1]); grid on; title('Original waveform'); xlabel('Time (s)');
subplot(2,2,2); plot(t(idx), y(idx)); ylim([-1 1]); grid on; title(sprintf('Filtered (low-pass %d Hz)',fc)); xlabel('Time (s)');
subplot(2,2,3); spectrogram(x, 256, 192, 512, fs, 'yaxis'); title('Original spectrogram'); caxis([-120 -20]);
subplot(2,2,4); spectrogram(y, 256, 192, 512, fs, 'yaxis'); title('Filtered spectrogram'); caxis([-120 -20]);
saveas(gcf, fullfile(outdir,'original_vs_filtered.png'));

% playback at the same gain:  g = 1/max(abs(x)); sound(g*x,fs); pause(5); sound(g*y,fs);
