# LTE X2 Handover and Device-to-Device (D2D)

**Tool:** NetSim

## Objective
Check seamless LTE handover between eNBs, and measure the effect of D2D communication on throughput and delay.

## Topology and configuration
Part A: 2 eNBs connected to an MME, with UEs moving between cells (X2 handover: measurement report → handover request/ack → RRC reconfiguration → path switch). Part B: the same LTE network run with and without D2D enabled between UEs.

## Test cases
| ID | Scenario |
|---|---|
| TC-5.1 | Inter-eNB handover with moving UEs |
| TC-5.2 | Traffic without D2D |
| TC-5.3 | Traffic with D2D |

## Results
- Handover: packets sent and received were nearly equal, with minimal loss and no collisions. The handover kept the session going across cells.
- D2D: direct UE-to-UE transfer improved throughput and cut delay compared with routing through the eNB.

## Takeaway
Handover success and session continuity are standard mobility test cases. D2D offload is a 5G feature for cutting core and RAN load.

## Evidence
**Handover scenario**

![Handover scenario](images/handover-netsim.png)

**Handover metrics**

![Handover metrics](images/handover-metrics.png)

**D2D network**

![D2D network](images/d2d-network.png)

**With vs without D2D**

![With vs without D2D](images/d2d-vs-no-d2d-metrics.png)

**Throughput and delay**

![Throughput and delay](images/d2d-graphs.png)

---
[← Back to project overview](../README.md)
