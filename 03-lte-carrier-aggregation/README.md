# LTE-Advanced Carrier Aggregation

**Tool:** NetSim

## Objective
Measure how LTE throughput scales with aggregated channel bandwidth using inter-band non-contiguous carrier aggregation.

## Topology and configuration
Wired node → router → MME → eNB → 3 UEs. Two component carriers were configured; inter-arrival time 146 µs, 1460 B packets, UE velocity 0, no path loss, 10 s simulation.

## Test cases
| ID | Aggregated bandwidth |
|---|---|
| TC-3.1 | 10 MHz |
| TC-3.2 | 15 MHz |
| TC-3.3 | 20 MHz |

## Results
| Bandwidth | Total throughput (Mbps) |
|---|---|
| 10 MHz | 34.72 |
| 15 MHz | 52.08 |
| 20 MHz | 69.49 |

![result](images/result-chart.png)

Throughput scaled almost linearly with bandwidth, at about 3.47 Mbps per MHz.

## Takeaway
Bandwidth is the dominant capacity lever under ideal channel conditions. Carrier aggregation is how LTE-A and 5G operators reach headline speeds.

## Evidence
**Procedure and topology**

![Procedure and topology](images/procedure-and-topology.png)

**10 MHz**

![10 MHz](images/bw-10mhz.png)

**15 MHz**

![15 MHz](images/bw-15mhz.png)

**20 MHz**

![20 MHz](images/bw-20mhz.png)

**Comparison**

![Comparison](images/comparison.png)

---
[← Back to project overview](../README.md)
