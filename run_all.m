function run_all
% RUN_ALL  Runs every DSP assignment script and saves all figures/results.
% Usage: open this folder in MATLAB and type  run_all
root = fileparts(mfilename('fullpath'));
addpath(root);
files = {
    'Lecture01/Lecture01_signal_visualization.m'
    'Lecture02/Lecture02_sampling_aliasing.m'
    'Lecture02_InClass/Lecture02_hearing_aliasing.m'
    'Lecture03/Lecture03_convolution.m'
    'Lecture04_ZTransform/Lecture04_ztransform.m'
    'Lecture05_Fourier/lecture05_fourier.m'
    'Lecture06_Filtering/Lecture06_filtering.m'
    'Lecture06_InClass_WAV/Lecture06_wav_filter.m'
    'ImageLabs/Lab1_Image_as_2D_Signal/Lab1_image_as_2d_signal.m'
    'ImageLabs/Lab2_2D_Convolution/Lab2_2d_convolution.m'
    'ImageLabs/Lab3_FFT2_Filtering/Lab3_fft2_filtering.m'
    'ImageLabs/Lab4_Noise_Filtering/Lab4_noise_filtering.m'
    'ImageLabs/Lab5_Edges_Segmentation/Lab5_edges_segmentation.m'
    'ImageLabs/Lab7_Traditional_vs_AI/Lab7_traditional_vs_ai.m'
    'Image_Fundamentals_Assignment/analysis.m'
    'Image_InClass_Exercises/exercises/exercises.m'
    };
ok = false(numel(files),1);
for k = 1:numel(files)
    fprintf('\n===== (%d/%d) %s =====\n', k, numel(files), files{k});
    ok(k) = runone(fullfile(root, files{k}));
    close all;
end
fprintf('\n===== SUMMARY =====\n');
for k = 1:numel(files)
    s = 'OK'; if ~ok(k), s = 'FAILED'; end
    fprintf('%-7s %s\n', s, files{k});
end
end

function ok = runone(f)
% separate workspace, so "clear" inside a script cannot break the loop
try
    run(f); ok = true;
catch err
    fprintf(2, 'ERROR: %s\n', err.message); ok = false;
end
end
