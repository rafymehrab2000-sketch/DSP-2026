# Lecture 01 – Signal Visualization with MATLAB

Script: `Lecture01_signal_visualization.m`
Figures: `sine_5Hz.png`, `frequency_comparison.png`, `amplitude_comparison.png`, `clean_vs_noisy_signal.png`

## Task 1 – Sine wave
A 5 Hz sine with amplitude 1 over 1 second, so the plot shows exactly 5 full cycles. I used fs = 1000 Hz so the curve looks continuous.

## Task 2 – Frequency comparison
![frequency](frequency_comparison.png)

- **Which signal changes fastest?** The 10 Hz signal. It completes 10 cycles in one second.
- **Which signal has the lowest frequency?** The 2 Hz signal, with only 2 cycles.
- **How can you see the difference?** By counting peaks in the same 1 s window. Higher frequency means more peaks and a shorter period (T = 1/f, so 0.5 s, 0.2 s and 0.1 s).

## Task 3 – Amplitude comparison
![amplitude](amplitude_comparison.png)

- **Largest amplitude:** A = 2. Its peaks reach ±2. All plots use the same y-axis so this is visible.
- **Does amplitude change frequency?** No. All three still have 5 cycles per second. Only the height changes.
- **Real-world example:** loudness of audio. A bigger amplitude in the microphone signal means a louder sound. Another example is a vibration sensor, where a larger amplitude means stronger vibration and possibly a machine fault.

## Task 4 – Noise
![noise](clean_vs_noisy_signal.png)

- **What changed?** Random fast variations were added on top of the sine, so the line is no longer smooth.
- **Can I still recognise the signal?** Yes. The noise level (σ = 0.3) is smaller than the amplitude (1), so the 5 Hz shape is still visible.
- **Real-world noise source:** thermal noise in electronics, or 50 Hz mains interference in sensor cables.

## Task 6 – AI usage
- **AI tool used:** Claude
- **Prompt:** "Write a MATLAB script that plots 2, 5 and 10 Hz sine waves in subplots and saves the figure as PNG."
- **What AI suggested:** a `for` loop with `subplot(3,1,k)` and `saveas`.
- **Did it work immediately?** Yes, after I ran it in MATLAB.
- **What I modified:** I added the same `ylim` to the amplitude subplots so the amplitudes can be compared fairly, and `rng(1)` so the noise is repeatable.
- **How I verified:** I counted the cycles in each plot (2, 5 and 10) and checked that the peak values match the amplitudes 0.5, 1 and 2.
