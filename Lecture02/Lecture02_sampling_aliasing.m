%% Lecture 02 - Sampling and Aliasing Investigation
% Author: Md Mehrab Hasan Rafy
clear; close all; clc;
outdir = fileparts(mfilename('fullpath'));
if isempty(outdir), outdir = pwd; end

f0 = 10;                         % signal frequency (Hz)
T  = 1;                          % duration (s)

%% Task 1 - "continuous" signal (very small time step)
tc = 0:1e-4:T;                   % 10 kHz grid -> looks continuous
xc = sin(2*pi*f0*tc);
figure('Color','w');
plot(tc, xc, 'LineWidth', 1.3);
title('Original 10 Hz signal (quasi-continuous)');
xlabel('Time (s)'); ylabel('Amplitude'); legend('x(t) = sin(2\pi 10 t)'); grid on;
saveas(gcf, fullfile(outdir, 'original_signal.png'));

%% Task 2 - sample with different fs
fsList = [15 20 25 50 100];
fid = fopen(fullfile(outdir,'results.txt'),'w');
fprintf(fid,'fs (Hz) | Nyquist fs/2 (Hz) | Apparent frequency (Hz) | Aliasing\n');
for fs = fsList
    n  = 0:1/fs:T;
    xs = sin(2*pi*f0*n);

    % apparent (aliased) frequency = distance to nearest multiple of fs
    fa = abs(f0 - fs*round(f0/fs));

    figure('Color','w');
    plot(tc, xc, 'b', 'LineWidth', 1); hold on;
    stem(n, xs, 'r', 'filled', 'LineWidth', 1.2);
    % line through the samples = what a reconstruction "sees"
    plot(n, xs, 'r--');
    title(sprintf('Sampling at f_s = %d Hz (apparent frequency %.0f Hz)', fs, fa));
    xlabel('Time (s)'); ylabel('Amplitude'); grid on;
    legend('Original 10 Hz', 'Samples', 'Joined samples', 'Location','southoutside','Orientation','horizontal');
    saveas(gcf, fullfile(outdir, sprintf('sampling_%dHz.png', fs)));

    if fs < 2*f0,       al = 'YES';
    elseif fs == 2*f0,  al = 'BORDERLINE (exactly Nyquist)';
    else,               al = 'NO';
    end
    fprintf(fid,'%7d | %17.1f | %23.0f | %s\n', fs, fs/2, fa, al);
end
fclose(fid);

%% Task 3 - Nyquist
fprintf('Minimum sampling frequency (Nyquist) = 2 x %d = %d Hz\n', f0, 2*f0);
type(fullfile(outdir,'results.txt'));
