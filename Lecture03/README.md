# Lecture 03 – Discrete-Time Signal Operations and Convolution

Script: `Lecture03_convolution.m`
Figures: `signal_operations.png`, `noise_filtering.png`, `filter_comparison.png`. Numbers are in `results.txt`.

Signal: x[n] = sin(0.1πn) + 0.4·noise, n = 0…100. The sine has a period of 20 samples.

![operations](signal_operations.png)
![filtering](noise_filtering.png)
![comparison](filter_comparison.png)

## README questions
1. **Which operation changed the amplitude?** Scaling, y[n] = 2x[n]. Every sample value doubled, so the peaks went from about ±1.5 to about ±3. The frequency and the sample positions did not change.

2. **How did the 5-sample delay change the signal?** It shifted the whole signal 5 samples to the **right** (later in time). I did this by putting 5 zeros in front, so the delayed signal is 5 samples longer. The shape is unchanged. In a real system, delay comes from filter processing, buffering or transmission time.

3. **What does h[n] represent?** The impulse response: the output of the filter when the input is a single 1 at n = 0. For the 5-point moving average, h[n] = [0.2 0.2 0.2 0.2 0.2]. It fully describes the LTI filter.

4. **How did convolution change the noisy signal?** Each output sample became the average of 5 neighbouring input samples, y[n] = Σ h[k]·x[n−k]. Random noise partly cancels when averaged, but the slow sine survives, so the output is much smoother.

5. **5-point vs 15-point differences?** The 15-point output is much smoother, but its amplitude is much smaller than the clean sine.

6. **Which removed more noise?** The 15-point filter removed more of the fast noise.

7. **Did the longer filter distort useful information?** Yes. 15 samples is ¾ of the sine period (20 samples), so it averages over a large part of the positive and negative half-cycles. The theoretical gain of the filter at this frequency is only **0.30**, versus **0.90** for the 5-point filter. The 15-point output therefore keeps only about 30 % of the sine amplitude. The RMSE values in `results.txt` show this trade-off.

8. **Recommendation:** the **5-point filter**. It removes a clear part of the noise while keeping about 90 % of the signal amplitude and its shape. A filter length should be much shorter than the period of the wanted signal.

9. **Real application:** smoothing a temperature or accelerometer reading on a microcontroller before displaying it, or computing a moving average of stock prices.

## AI Usage
- **Tool used:** Claude
- **How I used it:** to explain `conv(...,'same')`, and to calculate why the 15-point filter reduces amplitude (gain |Σe^{-jωk}|/N at ω = 0.1π).
- **What I verified or changed:** I ran the script, checked that the delayed stem plot starts 5 samples later, and compared the filtered amplitudes in the plot with the calculated gains (0.90 and 0.30).
