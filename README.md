# Wireless & Mobile Network Performance Analysis (GSM · CDMA · LTE)

Simulation-based test and analysis of cellular networks: capacity, handover, carrier aggregation, coverage and channel effects, with the radio models behind them. Every module follows the same steps: design the scenario, predict the result, run it, then verify against the theory.

**Tools:** NetSim (cellular / LTE networks), MATLAB · **Author:** Bhavini Verma, B.Tech ECE, VIT Vellore

![LTE throughput vs distance](04-lte-throughput-vs-distance/images/result-chart.png)

## Highlights
- **LTE carrier aggregation:** throughput scaled 34.7 → 52.1 → 69.5 Mbps for 10 / 15 / 20 MHz.
- **LTE coverage:** throughput fell 83% (70.8 → 12.1 Mbps) from 71 m to 566 m eNB–UE distance; delay grew from ~1 ms to seconds.
- **GSM capacity:** call blocking rose from 0 to 0.95 as load went from 4 to 20 mobile stations, checked by hand against Erlang B.
- **Handover:** CDMA soft handover delivered 100% of packets at ~4 ms delay, while GSM hard handover lost most packets; LTE X2 handover kept sessions intact.
- **Radio models (MATLAB):** Okumura/Hata path loss, and BER gains from selection, EGC and MRC diversity (6.7× lower BER at 10 dB with 2 antennas).

## Code
The MATLAB modules (06, 07) include runnable `.m` scripts in their `code/` folders.

## Modules
| # | Module | Tool |
|---|---|---|
| [01](01-gsm-call-blocking-erlang/) | GSM Call Blocking Probability vs Load | NetSim |
| [02](02-gsm-vs-cdma-handover/) | GSM vs CDMA: Load and Handover Performance | NetSim |
| [03](03-lte-carrier-aggregation/) | LTE-Advanced Carrier Aggregation | NetSim |
| [04](04-lte-throughput-vs-distance/) | LTE Throughput and Delay vs Distance and Channel | NetSim |
| [05](05-lte-handover-and-d2d/) | LTE X2 Handover and Device-to-Device (D2D) | NetSim |
| [06](06-path-loss-okumura-hata-matlab/) | Path-Loss Modelling: Okumura vs Hata | MATLAB |
| [07](07-diversity-ber-matlab/) | Receive Diversity: Selection, EGC and MRC (BER) | MATLAB |

## Skills demonstrated
`GSM` `CDMA` `LTE / LTE-A` `Carrier aggregation` `X2 handover` `D2D` `Erlang B / grade of service` `Throughput & delay testing` `Path-loss models` `Rayleigh fading` `Diversity combining (SC / EGC / MRC)` `BER analysis` `NetSim` `MATLAB`
