# GSM vs CDMA: Load and Handover Performance

**Tool:** NetSim

## Objective
Compare GSM hard handover with CDMA soft handover, and test GSM under heavy and many-to-one load.

## Topology and configuration
Case 1: 20 GSM users at the maximum uplink (~890–891 MHz band). Case 2: 10 users, many-to-one (9 MS calling one destination). Case 3: 2 base stations and 1 MSC, with 2 mobile stations per BS moving at 100 m/s; call duration 1000 s, inter-arrival time 1 s, simulated for 250 s.

## Test cases
| ID | Scenario |
|---|---|
| TC-2.1 | GSM, 20 users |
| TC-2.2 | GSM, 10 users many-to-one |
| TC-2.3 | GSM handover |
| TC-2.4 | CDMA handover |

## Results
| Handover type | Packets sent | Packets received | Throughput (Mbps) | Delay (ms) | Handover requests |
|---|---|---|---|---|---|
| GSM (hard) | 12,449 | 2,247 | 0.0079 | 11,571 | 10 |
| CDMA (soft) | 4,156 | 4,156 | 0.0110 | 4.3 | 10 |

- With 20 users and enough bandwidth there was **no call blocking**.
- In the many-to-one case, blocking probability was **0.947**: 18 of 19 calls to the single destination were blocked.
- CDMA soft handover delivered **every packet** with ~4 ms delay, while GSM hard handover lost most packets during break-before-make.

## Takeaway
Make-before-break (soft) handover keeps sessions intact during mobility. This is why later standards moved to it and to X2-based LTE handover.

## Evidence
**Setup**

![Setup](images/setup.png)

**GSM, 20 users**

![GSM, 20 users](images/gsm-20-users.png)

**GSM, many-to-one**

![GSM, many-to-one](images/gsm-many-to-one.png)

**Handover metrics and comparison**

![Handover metrics and comparison](images/cdma-handover-metrics.png)

**Throughput and delay**

![Throughput and delay](images/throughput-delay-graphs.png)

---
[← Back to project overview](../README.md)
