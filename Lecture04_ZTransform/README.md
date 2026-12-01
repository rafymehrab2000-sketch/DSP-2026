# Lecture 04 – Z-Transform and Sample Delays

Script: `Lecture04_ztransform.m`
Figures: `original_and_delayed.png`, `output_05_05.png`, `output_08_02.png`

![delay](original_and_delayed.png)

## Part 1
**1. Which sample does each term represent?** X(z) = 1 + 2z⁻¹ + z⁻². The power of z⁻¹ is the sample index and the coefficient is the sample value:
- 1·z⁰ is x[0] = 1
- 2·z⁻¹ is x[1] = 2
- 1·z⁻² is x[2] = 1

**2. Z-transform of the delayed signal:** x[n−1] = [0 1 2 1], so its transform is z⁻¹ + 2z⁻² + z⁻³ = **z⁻¹·X(z)**.

**3. Why does delay multiply by z⁻¹?** Each sample moves one index later, so every power of z⁻¹ goes up by one. Raising every power by one is the same as multiplying the whole polynomial by z⁻¹. That's why z⁻¹ is called the unit-delay operator.

## Part 2 – y[n] = 0.5x[n] + 0.5x[n−1]
![output](output_05_05.png)

**4. By hand** (x = [1 2 1 0], x[−1] = 0):
- y[0] = 0.5·1 + 0.5·0 = **0.5**
- y[1] = 0.5·2 + 0.5·1 = **1.5**
- y[2] = 0.5·1 + 0.5·2 = **1.5**
- y[3] = 0.5·0 + 0.5·1 = **0.5**

MATLAB gives `[0.5 1.5 1.5 0.5]`, which matches.

**5. How does b = [0.5 0.5] represent H(z)?** `b(1)` is the coefficient of z⁰, the current input x[n]. `b(2)` is the coefficient of z⁻¹, the previous input x[n−1]. `a = 1` means there is no feedback, so it is an FIR filter.

**6. H(z) = 0.8 + 0.2z⁻¹:** b = [0.8 0.2], and the output is y = [0.8 1.8 1.2 0.2].

![output2](output_08_02.png)

The **current input sample x[n]** now has more influence (weight 0.8), and the previous sample only 0.2. The output follows the input more closely and smooths less. For example, y[3] dropped to 0.2 because the old sample matters less.

## AI Usage
Tool: Claude. I used it to check my hand calculations and the meaning of `b` in `filter()`. I ran the script and compared the printed outputs with my hand results.
