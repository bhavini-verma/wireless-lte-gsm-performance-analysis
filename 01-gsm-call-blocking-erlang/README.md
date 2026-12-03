# GSM Call Blocking Probability vs Load

**Tool:** NetSim

## Objective
Measure how call blocking probability (grade of service) in a GSM cell grows as the number of subscribers rises, and check the result against the Erlang B model.

## Topology and configuration
One BTS and one MSC, with all mobile stations inside the BTS coverage. The number of mobile stations went from 4 to 20 in steps of 4. Call blocking probability was calculated by hand as calls blocked / calls generated and compared with the simulator's per-MS table.

## Test cases
| ID | Mobile stations |
|---|---|
| TC-1.1 | 4 |
| TC-1.2 | 8 |
| TC-1.3 | 12 |
| TC-1.4 | 16 |
| TC-1.5 | 20 |

## Results
| Mobile stations | Calls generated | Calls blocked | Blocking probability |
|---|---|---|---|
| 4 | 2 | 0 | 0.000 |
| 8 | 16 | 13 | 0.812 |
| 12 | 42 | 38 | 0.904 |
| 16 | 65 | 61 | 0.938 |
| 20 | 84 | 80 | 0.952 |

![result](images/result-chart.png)

Blocking rose sharply once the offered traffic went past the cell's channel capacity, as Erlang B predicts.

## Takeaway
Blocking probability is the core capacity KPI in cellular network planning and acceptance testing.

## Evidence
**Setup and Erlang B theory**

![Setup and Erlang B theory](images/setup.png)

**MS → BSC → MSC → PSTN**

![MS → BSC → MSC → PSTN](images/block-diagram.png)

**4 MS**

![4 MS](images/case-4-users.png)

**12 MS**

![12 MS](images/case-12-users.png)

**20 MS**

![20 MS](images/case-20-users.png)

**Summary table**

![Summary table](images/summary-table.png)

---
[← Back to project overview](../README.md)
