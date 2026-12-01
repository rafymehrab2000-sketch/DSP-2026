# Lecture 02 In-Class – Hearing and Seeing Aliasing

Script: `Lecture02_hearing_aliasing.m`. It loops over all four sampling rates and saves `spectrum_fs_24k.png`, `spectrum_fs_16k.png`, `spectrum_fs_12k.png`, `spectrum_fs_8k.png` and `results.txt`. Set `PLAY_SOUND = true` to listen.

## Results table
| Sampling frequency | Nyquist frequency | Observed peak | Aliasing |
|---|---|---|---|
| 24 kHz | 12 kHz | 7 kHz | No |
| 16 kHz | 8 kHz | 7 kHz | No |
| 12 kHz | 6 kHz | 5 kHz | Yes |
| 8 kHz | 4 kHz | 1 kHz | Yes |

(The measured peaks are also written to `results.txt`.)

## Questions
1. **Which fs represented 7 kHz correctly?** 24 kHz and 16 kHz. Both have a Nyquist frequency above 7 kHz.
2. **When did 7 kHz appear as another frequency?** At 12 kHz it appeared at 12 − 7 = **5 kHz**, and at 8 kHz it appeared at 8 − 7 = **1 kHz**.
3. **What happened when Nyquist < 7 kHz?** The tone folded back below the Nyquist frequency, mirrored around fs/2: f_alias = fs − 7 kHz.
4. **Did it sound different?** Yes. The 12 kHz version sounds clearly lower, and the 8 kHz version is a low 1 kHz beep instead of a sharp high tone.
5. **Why can't MATLAB recover 7 kHz?** After sampling, the samples of a 7 kHz tone at fs = 12 kHz are identical to the samples of a 5 kHz tone. The information that distinguishes them is gone, so no algorithm can tell which one was original. Aliasing must be prevented *before* sampling, with an anti-aliasing low-pass filter.

## AI Usage
Tool: Claude. I used it to turn the starter code into a loop that saves one figure per fs and measures the peak automatically. I verified the measured peaks against the formula fs − 7 kHz.
