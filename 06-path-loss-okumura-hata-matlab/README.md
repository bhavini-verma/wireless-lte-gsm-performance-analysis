# Path-Loss Modelling: Okumura vs Hata

**Tool:** MATLAB

## Objective
Model outdoor path loss with the Okumura and Hata empirical models, and study how frequency, antenna heights and environment affect it.

## Topology and configuration
MATLAB scripts swept frequency (150–1500 MHz), transmitter height (30–300 m) and receiver height (1–10 m) at d = 5 km and d = 10 km, for open/urban, quasi-open and suburban areas (Okumura) and small/medium/large cities (Hata and extended Hata). Key points were also worked by hand.

## Test cases
| ID | Sweep |
|---|---|
| TC-6.1 | Frequency vs loss |
| TC-6.2 | Tx antenna height vs loss |
| TC-6.3 | Rx antenna height vs loss |
| TC-6.4 | Okumura: open vs quasi-open vs suburban |
| TC-6.5 | Hata vs extended Hata (city size) |

## Results
- Path loss **rose with frequency** and **fell with taller Tx/Rx antennas**.
- Okumura at 900 MHz, d = 10 km: about 115 dB (open area) < 126 dB (quasi-open) < 138 dB (suburban).
- Hata (medium city, 900 MHz, 10 km): ~141 dB, with large cities showing the highest loss.
- The hand calculations matched the MATLAB curves.

## Takeaway
Link-budget planning starts from these models; they set cell radius and antenna design.

## Code
Run in MATLAB. Each script reproduces one set of plots.

| Script | What it does |
|---|---|
| [okumura_5km.m](code/okumura_5km.m) | Okumura: frequency, Tx height, Rx height, open / quasi / suburban (d = 5 km) |
| [hata_5km.m](code/hata_5km.m) | Hata: frequency, Tx height, Rx height, city-size comparison (d = 5 km) |
| [okumura_10km_cases.m](code/okumura_10km_cases.m) | Okumura, 4 cases at d = 10 km, urban / suburban / rural |
| [hata_10km_case1_frequency.m](code/hata_10km_case1_frequency.m) | Hata frequency sweep using MATLAB `propagationModel('hata')` |
| [hata_10km_case2_tx_height.m](code/hata_10km_case2_tx_height.m) | Hata Tx height sweep |
| [hata_10km_case3_rx_height.m](code/hata_10km_case3_rx_height.m) | Hata Rx height sweep |
| [hata_10km_case4_city_comparison.m](code/hata_10km_case4_city_comparison.m) | Hata small / medium / large city |

## Evidence
**Okumura: frequency vs loss**

![Okumura: frequency vs loss](images/okumura-freq-vs-loss.png)

**Okumura: Tx height vs loss**

![Okumura: Tx height vs loss](images/okumura-tx-height-vs-loss.png)

**Okumura: Rx height vs loss**

![Okumura: Rx height vs loss](images/okumura-rx-height-vs-loss.png)

**Okumura: urban / suburban / rural**

![Okumura: urban / suburban / rural](images/okumura-environment-comparison.png)

**Hata: frequency vs loss**

![Hata: frequency vs loss](images/hata-freq-vs-loss.png)

**Hata: Tx height vs loss**

![Hata: Tx height vs loss](images/hata-tx-height-vs-loss.png)

**Hata: Rx height vs loss**

![Hata: Rx height vs loss](images/hata-rx-height-vs-loss.png)

**Hata: city-size comparison**

![Hata: city-size comparison](images/hata-city-comparison.png)

**MATLAB editor**

![MATLAB editor](images/okumura-matlab-editor.png)

**Hand calculation used to check the code**

![Hand calculation used to check the code](images/manual-calc-hata.png)

---
[← Back to project overview](../README.md)
