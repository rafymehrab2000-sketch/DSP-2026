%% Lecture 05 - Fourier Series, DTFT and DFT (all four exercises)
% Author: Md Mehrab Hasan Rafy
% Saves each exercise's figure into its own exercise-N folder.
clear; close all; clc;
root = fileparts(mfilename('fullpath'));
if isempty(root), root = pwd; end
for k = 1:4, if ~exist(fullfile(root,sprintf('exercise-%d',k)),'dir'), mkdir(fullfile(root,sprintf('exercise-%d',k))); end, end
fid = fopen(fullfile(root,'results.txt'),'w');

%% ---------------- Exercise 1: square wave from odd harmonics ----------
t = linspace(-1, 1, 4000);
Hs = [1 3 9 25];
figure('Color','w','Position',[100 100 900 650]);
for i = 1:4
    H = Hs(i); x = zeros(size(t));
    for k = 1:2:H
        x = x + (4/pi)*sin(2*pi*k*t)/k;
    end
    subplot(2,2,i); plot(t, x, 'LineWidth', 1.1); grid on; ylim([-1.5 1.5]);
    xlabel('Time (s)'); ylabel('Amplitude');
    title(sprintf('Highest harmonic H = %d', H));
    fprintf(fid,'Ex1: H = %2d -> max overshoot = %.3f\n', H, max(x));
end
sgtitle('Exercise 1: Square wave approximation with odd harmonics');
saveas(gcf, fullfile(root,'exercise-1','square-wave-comparison.png'));

%% ---------------- Exercise 2: two frequencies with FFT -----------------
fs = 200; T = 1; t = 0:1/fs:T-1/fs;
x = 0.8*sin(2*pi*15*t) + 0.4*sin(2*pi*40*t);
[f, P1] = ssa(x, fs, length(x));
figure('Color','w','Position',[100 100 900 600]);
subplot(2,1,1); plot(t, x); grid on;
xlabel('Time (s)'); ylabel('Amplitude'); title('Exercise 2: x(t) = 0.8 sin(2\pi15t) + 0.4 sin(2\pi40t)');
subplot(2,1,2); stem(f, P1, 'Marker','none','LineWidth',1.2); grid on;
xlabel('Frequency (Hz)'); ylabel('Amplitude'); title('Single-sided amplitude spectrum');
saveas(gcf, fullfile(root,'exercise-2','two-frequency-spectrum.png'));
[pk, loc] = maxk(P1, 2);
fprintf(fid,'Ex2: N = %d, bin spacing = fs/N = %.2f Hz\n', length(x), fs/length(x));
fprintf(fid,'Ex2: peaks at %s Hz with amplitudes %s\n', mat2str(f(loc)), mat2str(round(pk,3)));

%% ---------------- Exercise 3: spectral leakage -------------------------
d = 0;                              % <-- TODO: last digit of YOUR student number (0-9)
f2 = 13.2 + 0.17*d;
fprintf(fid,'Ex3: d = %d, f2 = %.2f Hz\n', d, f2);
figure('Color','w','Position',[100 100 900 800]);
cases = {1, 'one-second recording'; 4, 'four-second recording'};
for i = 1:2
    T = cases{i,1}; t = 0:1/fs:T-1/fs;
    x = 0.8*sin(2*pi*15*t) + 0.4*sin(2*pi*f2*t);
    [f, P1] = ssa(x, fs, length(x));
    subplot(3,1,i); plot(f, P1, '.-'); grid on; xlim([0 30]);
    xline(f2,'--r',sprintf('f_2 = %.2f Hz',f2));
    xlabel('Frequency (Hz)'); ylabel('Amplitude');
    title(sprintf('%s: N = %d, bin spacing %.2f Hz', cases{i,2}, length(x), fs/length(x)));
    fprintf(fid,'Ex3: T = %d s -> bin spacing %.2f Hz\n', T, fs/length(x));
end
% zero padding of the 1-s recording
t = 0:1/fs:1-1/fs; x = 0.8*sin(2*pi*15*t) + 0.4*sin(2*pi*f2*t);
[f, P1] = ssa(x, fs, 4*length(x));
subplot(3,1,3); plot(f, P1, '.-'); grid on; xlim([0 30]);
xline(f2,'--r'); xlabel('Frequency (Hz)'); ylabel('Amplitude');
title('One-second recording, zero-padded to 4N (fft(x, 4N))');
saveas(gcf, fullfile(root,'exercise-3','leakage-comparison.png'));

%% ---------------- Exercise 4: DTFT vs DFT ------------------------------
x = [1 1 1 1]; n = 0:length(x)-1;
w = linspace(-pi, pi, 1000);
X = x*exp(-1j*(n.'*w));
figure('Color','w','Position',[100 100 900 500]);
plot(w, abs(X), 'k', 'LineWidth', 1.5); hold on; grid on;
for Nf = [4 64]
    Xk = fft(x, Nf);
    wk = 2*pi*(0:Nf-1)/Nf; wk(wk>=pi) = wk(wk>=pi) - 2*pi;   % map to [-pi, pi)
    if Nf == 4
        stem(wk, abs(Xk), 'r', 'filled', 'LineWidth', 1.5);
    else
        plot(wk, abs(Xk), 'bo', 'MarkerSize', 4);
    end
end
xlabel('Angular frequency (rad/sample)'); ylabel('Magnitude');
title('Exercise 4: DTFT of [1 1 1 1] and its DFT samples');
legend('DTFT (continuous)','fft(x,4)','fft(x,64)');
saveas(gcf, fullfile(root,'exercise-4','dtft-dft-comparison.png'));
fprintf(fid,'Ex4: |fft(x,4)| = %s\n', mat2str(round(abs(fft(x,4)),3)));
fclose(fid);
type(fullfile(root,'results.txt'));

%% helper: single-sided amplitude spectrum (normalised by the REAL length)
function [f, P1] = ssa(x, fs, Nfft)
    N  = length(x);
    Y  = fft(x, Nfft);
    P2 = abs(Y/N);
    P1 = P2(1:floor(Nfft/2)+1);
    P1(2:end-1) = 2*P1(2:end-1);
    f  = fs*(0:floor(Nfft/2))/Nfft;
end
