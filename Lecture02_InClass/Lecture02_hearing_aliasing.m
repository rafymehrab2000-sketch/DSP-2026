%% Lecture 02 In-Class - Hearing and Seeing Aliasing (7 kHz tone)
% Author: Md Mehrab Hasan Rafy
% Runs all four sampling frequencies in one go and saves one spectrum
% figure per fs. Set PLAY_SOUND = true to listen (keep volume LOW).
clear; close all; clc;
outdir = fileparts(mfilename('fullpath'));
if isempty(outdir), outdir = pwd; end
PLAY_SOUND = false;

fs_original = 48000; signal_frequency = 7000; duration = 2; amplitude = 0.20;
t = 0:1/fs_original:duration-1/fs_original;
x = amplitude*sin(2*pi*signal_frequency*t);
if PLAY_SOUND, soundsc(x, fs_original); pause(duration+1); end

fid = fopen(fullfile(outdir,'results.txt'),'w');
fprintf(fid,'fs_low (Hz) | Nyquist (Hz) | Observed peak (Hz) | Aliasing\n');

for fs_low = [24000 16000 12000 8000]
    M = fs_original/fs_low;
    x_alias = x(1:M:end);                 % downsample WITHOUT anti-alias filter
    if PLAY_SOUND, soundsc(x_alias, fs_low); pause(duration+1); end

    % find the peak frequency
    [pxx, f] = periodogram(x_alias, [], [], fs_low);
    [~, i] = max(pxx); fpeak = f(i);

    figure('Color','w');
    subplot(2,1,1);
    periodogram(x, [], [], fs_original); xlim([0 10]);
    xline(7,'--r','Original: 7 kHz','LineWidth',1.5);
    title('Original Signal: 7 kHz'); grid on;
    subplot(2,1,2);
    periodogram(x_alias, [], [], fs_low); xlim([0 fs_low/2000]);
    xline(fpeak/1000,'--m',sprintf('Peak: %.1f kHz',fpeak/1000),'LineWidth',1.5);
    title(sprintf('After downsampling: f_s = %g kHz (Nyquist %g kHz)', fs_low/1000, fs_low/2000));
    grid on;
    saveas(gcf, fullfile(outdir, sprintf('spectrum_fs_%dk.png', fs_low/1000)));

    alias = 'No'; if fs_low/2 < signal_frequency, alias = 'Yes'; end
    fprintf(fid,'%11d | %12d | %18.0f | %s\n', fs_low, fs_low/2, fpeak, alias);
end
fclose(fid);
type(fullfile(outdir,'results.txt'));
