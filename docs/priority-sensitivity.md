# Does the recommendation survive a priority-mix check?

Category 46 has a higher observed delay rate than Category 53. A possible explanation is that the categories handle different mixes of Critical, High, Moderate, and Low tickets. To test that, calculate the delay rate within each priority, then give both categories the same weights: the priority mix of all **4,731 valid tickets** in the two categories combined.

| Category | Delays / valid | Observed delay rate | Rate with the same priority mix |
|---|---:|---:|---:|
| Category 46 | 1,289 / 2,167 | 59.48% | 59.37% |
| Category 53 | 1,344 / 2,564 | 52.42% | 52.60% |
| **Gap (46 minus 53)** | | **+7.07 pp** | **+6.77 pp** |

Gaps are calculated before rounding. Calculator-level results and code: [SQLite sensitivity query](../methods/priority-sensitivity.sql).

**Interpretation:** The priority mix does not explain most of the observed gap. Moderate tickets account for **95.6%** of the combined comparison. Within Moderate alone, Category 46 is at **59.9%** (1,235 of 2,063) versus **52.4%** (1,287 of 2,458), a gap of **7.5 percentage points**. Critical, High, and Low show the reverse ordering, but the samples are much smaller. Don’t generalize the headline to those priorities.

**Decision:** Audit Category 46 first, while keeping Category 53 on the list because it has the largest delay count. Compare delayed and timely Category 46 tickets from the same initial priority and opening month where possible. Check assignment and handoffs before testing a change.

**Limit:** This adjusts only for initial priority in historical records. It does not control for case complexity, staffing, handoffs, or missing durations, and it cannot establish what caused the delays.
