%% Lecture 06 - Practical Digital Filtering (FIR vs IIR, 50 Hz hum)
% Author: Md Mehrab Hasan Rafy
% Requires Signal Processing Toolbox (fir1, butter, freqz, filtfilt).
clear; close all; clc;
outdir = fileparts(mfilename('fullpath'));
if isempty(outdir), outdir = pwd; end
PLAY_SOUND = false;
fid = fopen(fullfile(outdir,'results.txt'),'w');
fprintf(fid,'MATLAB version: %s\n', version);
fprintf(fid,'Signal Processing Toolbox: %d\n\n', license('test','Signal_Toolbox'));

%% ===================== PART A: sensor signal ============================
Fs = 1000;
t = (0:1/Fs:2-1/Fs)';
rng(7);
clean = sin(2*pi*5*t) + 0.35*sin(2*pi*12*t);
noise = 0.35*sin(2*pi*50*t) + 0.20*sin(2*pi*137*t) + 0.25*randn(size(t));
x = clean + noise;

fc = 20;
bFIR = fir1(60, fc/(Fs/2), 'low');
[bIIR,aIIR] = butter(4, fc/(Fs/2), 'low');
yFIR = filtfilt(bFIR, 1, x);
yIIR = filtfilt(bIIR, aIIR, x);

% A1: time domain, short 0.2 s section
idx = t >= 0.9 & t < 1.1;
figure('Color','w');
plot(t(idx), x(idx), 'Color',[0.7 0.7 0.7]); hold on;
plot(t(idx), clean(idx), 'k', 'LineWidth', 2);
plot(t(idx), yFIR(idx), 'b--', 'LineWidth', 1.5);
plot(t(idx), yIIR(idx), 'r:', 'LineWidth', 1.8);
xlabel('Time (s)'); ylabel('Amplitude'); grid on;
title('Part A: sensor signal, 0.2 s section');
legend('Noisy','Clean','FIR (order 60)','IIR (Butterworth 4)');
saveas(gcf, fullfile(outdir,'A1_sensor_time.png'));

% A1b: edges (first 0.15 s) to show edge effects
idx2 = t < 0.15;
figure('Color','w');
plot(t(idx2), clean(idx2), 'k', 'LineWidth', 2); hold on;
plot(t(idx2), yFIR(idx2), 'b--', 'LineWidth', 1.5);
plot(t(idx2), yIIR(idx2), 'r:', 'LineWidth', 1.8);
xlabel('Time (s)'); ylabel('Amplitude'); grid on;
title('Part A: start of the signal (edge effects)'); legend('Clean','FIR','IIR');
saveas(gcf, fullfile(outdir,'A1b_sensor_edges.png'));

% A2: magnitude responses
[hF, f] = freqz(bFIR, 1, 4096, Fs);
[hI, ~] = freqz(bIIR, aIIR, 4096, Fs);
figure('Color','w');
plot(f, 20*log10(abs(hF)), 'b', 'LineWidth', 1.4); hold on;
plot(f, 20*log10(abs(hI)), 'r', 'LineWidth', 1.4);
xline(fc, '--k', '20 Hz cutoff'); xline(50,':m','50 Hz'); xline(137,':m','137 Hz');
xlim([0 200]); ylim([-100 5]); grid on;
xlabel('Frequency (Hz)'); ylabel('Magnitude (dB)');
title('Part A: filter magnitude responses (single pass)');
legend('FIR order 60','Butterworth order 4','Location','southwest');
saveas(gcf, fullfile(outdir,'A2_frequency_response.png'));

% A3: spectra
[fa, Px] = ssa(x, Fs); [~, PF] = ssa(yFIR, Fs); [~, PI] = ssa(yIIR, Fs);
figure('Color','w');
plot(fa, Px, 'Color',[0.6 0.6 0.6]); hold on;
plot(fa, PF, 'b', 'LineWidth', 1.2); plot(fa, PI, 'r--', 'LineWidth', 1.2);
xlim([0 160]); grid on; xlabel('Frequency (Hz)'); ylabel('Amplitude');
title('Part A: single-sided amplitude spectra'); legend('Noisy','FIR output','IIR output');
saveas(gcf, fullfile(outdir,'A3_sensor_spectra.png'));

% A4: RMSE + attenuation numbers
rmse = @(a) sqrt(mean((a-clean).^2));
fprintf(fid,'PART A\nRMSE noisy = %.4f | FIR = %.4f | IIR = %.4f\n', rmse(x), rmse(yFIR), rmse(yIIR));
fprintf(fid,'RMSE without first/last 0.1 s: FIR = %.4f | IIR = %.4f\n', ...
    sqrt(mean((yFIR(101:end-100)-clean(101:end-100)).^2)), sqrt(mean((yIIR(101:end-100)-clean(101:end-100)).^2)));
for fq = [5 12 50 137]
    [~,k] = min(abs(fa-fq));
    fprintf(fid,'%3d Hz amplitude: noisy %.3f | FIR %.4f | IIR %.4f\n', fq, Px(k), PF(k), PI(k));
end
fprintf(fid,'Coefficients: FIR %d (b only) | IIR %d b + %d a\n\n', numel(bFIR), numel(bIIR), numel(aIIR));

%% ===================== PART B: 50 Hz hum in audio =======================
load handel                       % gives y and Fs (8192 Hz)
xClean = y(:);
tAudio = (0:numel(xClean)-1)'/Fs;
xHum   = xClean + 0.15*sin(2*pi*50*tAudio);
assert(Fs > 102);

[bN,aN]   = butter(2, [49 51]/(Fs/2), 'stop');   % narrow
[bW,aW]   = butter(2, [45 55]/(Fs/2), 'stop');   % wide
yAudio    = filtfilt(bN,aN,xHum);
yAudioW   = filtfilt(bW,aW,xHum);

% B1: waveforms (same axes)
idx = tAudio >= 1 & tAudio < 1.2;
figure('Color','w');
subplot(3,1,1); plot(tAudio(idx), xClean(idx)); ylim([-1 1]); grid on; title('Clean audio'); ylabel('Amplitude');
subplot(3,1,2); plot(tAudio(idx), xHum(idx));   ylim([-1 1]); grid on; title('With 50 Hz hum'); ylabel('Amplitude');
subplot(3,1,3); plot(tAudio(idx), yAudio(idx)); ylim([-1 1]); grid on; title('Filtered (49-51 Hz band-stop)');
xlabel('Time (s)'); ylabel('Amplitude');
saveas(gcf, fullfile(outdir,'B1_audio_waveforms.png'));

% B2: low-frequency spectra
[fb, Pc] = ssa(xClean, Fs); [~, Ph] = ssa(xHum, Fs);
[~, Pn] = ssa(yAudio, Fs);  [~, Pw] = ssa(yAudioW, Fs);
figure('Color','w');
plot(fb, Ph, 'r', 'LineWidth', 1.2); hold on;
plot(fb, Pc, 'k', 'LineWidth', 1.0);
plot(fb, Pn, 'b--', 'LineWidth', 1.2);
plot(fb, Pw, 'g:', 'LineWidth', 1.4);
xline(50, '--m', '50 Hz'); xlim([0 150]); grid on;
xlabel('Frequency (Hz)'); ylabel('Amplitude');
title('Part B: spectra 0-150 Hz'); legend('Hum added','Clean','Notch 49-51 Hz','Notch 45-55 Hz');
saveas(gcf, fullfile(outdir,'B2_audio_spectra.png'));

% B3: notch responses
[hN, fN] = freqz(bN, aN, 2^16, Fs); [hW, ~] = freqz(bW, aW, 2^16, Fs);
figure('Color','w');
plot(fN, 20*log10(abs(hN)), 'b', 'LineWidth', 1.3); hold on;
plot(fN, 20*log10(abs(hW)), 'g', 'LineWidth', 1.3);
xlim([0 120]); ylim([-80 5]); grid on; xline(50,'--m');
xlabel('Frequency (Hz)'); ylabel('Magnitude (dB)');
title('Part B: band-stop responses (single pass)'); legend('49-51 Hz','45-55 Hz','Location','southwest');
saveas(gcf, fullfile(outdir,'B3_notch_response.png'));

% B4: measure 50 Hz amplitude (FFT bin nearest 50 Hz)
[~,k50] = min(abs(fb-50));
fprintf(fid,'PART B (Fs = %d Hz)\n50 Hz amplitude: clean %.4f | hum %.4f | narrow notch %.4f | wide notch %.4f\n', ...
    Fs, Pc(k50), Ph(k50), Pn(k50), Pw(k50));
fprintf(fid,'Notch attenuation at 50 Hz (single pass): narrow %.1f dB | wide %.1f dB\n', ...
    20*log10(abs(hN(find(fN>=50,1)))), 20*log10(abs(hW(find(fN>=50,1)))));
fprintf(fid,'Energy change 30-70 Hz vs clean (excluding 50 Hz bin): narrow %.2f %% | wide %.2f %%\n', ...
    bandloss(fb,Pc,Pn,k50), bandloss(fb,Pc,Pw,k50));
fclose(fid);
type(fullfile(outdir,'results.txt'));

if PLAY_SOUND
    g = 1/max(abs(xHum));
    sound(g*xHum, Fs); pause(numel(xHum)/Fs + 1);
    sound(g*yAudio, Fs);
end

%% helpers
function [f, P1] = ssa(x, fs)
    N = length(x); Y = fft(x); P2 = abs(Y/N);
    P1 = P2(1:floor(N/2)+1); P1(2:end-1) = 2*P1(2:end-1);
    f = fs*(0:floor(N/2))'/N;
end
function p = bandloss(f, Pc, Pf, k50)
    m = f>30 & f<70; m(max(k50-2,1):k50+2) = false;
    p = 100*(sum(Pf(m).^2) - sum(Pc(m).^2))/sum(Pc(m).^2);
end
