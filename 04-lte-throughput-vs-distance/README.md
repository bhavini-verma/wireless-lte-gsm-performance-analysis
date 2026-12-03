# LTE Throughput and Delay vs Distance and Channel

**Tool:** NetSim

## Objective
Measure how eNB–UE distance and channel impairments (path loss, fading, shadowing) degrade LTE throughput and delay.

## Topology and configuration
Wired node → router → MME → eNB → UE. Case 1: the UE was moved from (50,50) to (450,450) in 50 m steps with the eNB at the origin. Case 2: 4 UEs under four channel models. Inter-arrival time 165 µs, 1460 B packets, 10 s simulation.

## Test cases
| ID | Variable |
|---|---|
| TC-4.1 | Distance 70.7 → 636 m (9 points) |
| TC-4.2 | No path loss |
| TC-4.3 | Line of sight |
| TC-4.4 | Fading |
| TC-4.5 | Fading + shadowing |

## Results
| Distance (m) | Throughput (Mbps) |
|---|---|
| 70.7 | 70.77 |
| 141.4 | 63.07 |
| 212.1 | 56.70 |
| 282.8 | 50.44 |
| 353.6 | 30.22 |
| 424.3 | 19.60 |
| 495.0 | 15.65 |
| 565.7 | 12.07 |

![result](images/result-chart.png)

- Throughput fell **83%** (70.8 → 12.1 Mbps) and delay rose from ~1 ms to several seconds as distance grew. At 636 m the link could no longer sustain the flow.
- Channel case: no path loss gave **18.63 Mbps**, while LOS, fading and fading + shadowing all dropped to **15.29 Mbps** with higher delay.

## Takeaway
Coverage-edge degradation is what drive tests and RF acceptance tests quantify.

## Evidence
**Topology and results table**

![Topology and results table](images/topology-and-table.png)

**NetSim runs per distance**

![NetSim runs per distance](images/netsim-runs.png)

**Throughput and delay vs distance**

![Throughput and delay vs distance](images/distance-graphs.png)

**Throughput and delay vs channel**

![Throughput and delay vs channel](images/channel-graphs.png)

---
[← Back to project overview](../README.md)
