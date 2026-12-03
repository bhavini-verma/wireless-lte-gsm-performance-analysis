# Receive Diversity: Selection, EGC and MRC (BER)

**Tool:** MATLAB

## Objective
Simulate the bit-error-rate gain from receive diversity for BPSK over a Rayleigh fading channel.

## Topology and configuration
Monte-Carlo MATLAB simulation: 10^6 BPSK symbols over Rayleigh fading with AWGN, Eb/N0 swept from 0 to 35 dB. Part A: selection diversity with 1 vs 2 receive antennas, compared with theory. Part B: 1 Rx vs 2-Rx maximal-ratio combining (MRC). Part C: 2-branch equal-gain combining (EGC) vs maximal-ratio combining (MRC).

## Test cases
| ID | Scheme |
|---|---|
| TC-7.1 | No diversity (1 antenna) |
| TC-7.2 | Selection diversity (2 antennas) |
| TC-7.3 | EGC (2 branches) |
| TC-7.4 | MRC (2 branches) |

## Results
- At Eb/N0 = 10 dB, theoretical BER fell from **0.0233** (1 antenna) to **0.0035** (2-antenna selection), about **6.7× lower**.
- The simulated curves matched theory. MRC gave the best BER, with EGC close behind, and both beat selection diversity.

## Takeaway
Multi-antenna combining is the base of MIMO in LTE and 5G radios.

## Code
| Script | What it does |
|---|---|
| [selection_diversity.m](code/selection_diversity.m) | Selection diversity, 1 vs 2 Rx, simulation vs theory |
| [selection_diversity_vectorized.m](code/selection_diversity_vectorized.m) | Same test with vectorized antenna selection (faster) |
| [mrc_2rx_diversity.m](code/mrc_2rx_diversity.m) | 1 Rx vs 2-Rx maximal-ratio combining, 10^6 bits |
| [egc_vs_mrc.m](code/egc_vs_mrc.m) | Monte-Carlo EGC vs MRC, 10,000 trials per Eb/N0 |

## Evidence
**1 Rx vs 2-Rx MRC: simulation vs theory**

![1 Rx vs 2-Rx MRC: simulation vs theory](images/mrc-ber-plot.png)

**EGC vs MRC**

![EGC vs MRC](images/egc-vs-mrc-ber-plot.png)

**Selection diversity BER and hand calculation**

![Selection diversity BER and hand calculation](images/selection-diversity-ber-and-manual-calc.png)

**MATLAB editor: MRC**

![MATLAB editor: MRC](images/mrc-matlab-editor.png)

**MATLAB editor: EGC/MRC**

![MATLAB editor: EGC/MRC](images/egc-mrc-matlab-editor.png)

---
[← Back to project overview](../README.md)
