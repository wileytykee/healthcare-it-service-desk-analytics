# Decision brief: Where is the simulated hospital service desk losing time?

**Decision owner:** IT Service Desk Manager  
**Recommendation:** Audit Category 46 before changing routing or staffing. Use the model only for a controlled human-review pilot, not to alter incident priority automatically.

## Evidence

| Measure | Result |
|---|---:|
| Unique incidents / source events | 24,918 / 141,712 |
| Valid time-to-resolution records | 23,362 |
| Excluded from time metrics | 1,556 |
| Median / 90th percentile | 22.1 / 381.55 elapsed hours |
| Over 24 hours | 11,290 of 23,362 (48.3%) |
| Category 46 | 1,289 delayed; 59.5% delayed; 52.87h median |
| Category 53 | 1,344 delayed; 52.4% delayed; 27.13h median |

Category 53 is the largest contributor by count. Category 46 combines nearly as many delayed tickets with a substantially higher median. Neither category code identifies a real hospital service or incident type. Verify what an equivalent tag means before proposing an operational change.

## First change to test

The manager assigns an analyst to review 20 delayed and 20 comparable timely Category 46 tickets, matching on initial priority where feasible. Look for time before assignment, handoffs, dependency waits and missing intake details. Compare a small manual routing checklist with the current process. Track valid ticket coverage, median hours, delayed share and reviewer load; report counts as well as percentages. Assign severity and urgency using existing policy rather than the model. Do not infer causation or claim staffing savings from this dataset.

## What the model can and cannot do

The chronological held-out set included 4,472 incidents. Average precision was 0.491 versus a 0.366 prevalence baseline; ROC AUC was 0.649. At the cutoff chosen using validation only, precision was 55.5%, recall 35.0%, and 23.1% of later records would be flagged. That misses many delayed incidents and creates false positives. The demo caps replay to 20 for inspection. Use rotating manual checks to monitor missed cases and only consider deploying after scores can be verified against true intake-time data from the intended environment.

## Provenance

Amaral, C., Fantinato, M., & Peres, S. (2018). [Incident management process enriched event log](https://doi.org/10.24432/C57S4H). UCI Machine Learning Repository, CC BY 4.0. These are anonymized ServiceNow records from an IT company. They are not hospital or patient data. The portfolio scenario is simulated.
