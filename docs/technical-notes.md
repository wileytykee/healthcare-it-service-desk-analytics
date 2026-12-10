# Technical notes

## From source events to incidents

The source has 141,712 events for 24,918 incident IDs. Use the earliest recorded update for intake fields and the latest valid recorded resolution time for the duration. The time measure is elapsed hours from open to resolution. Records with missing timestamps or a negative duration remain in ticket volume, but do not count as either timely or delayed. An incident at exactly 24 hours is not delayed.

| Check | Result |
|---|---:|
| Time records eligible | 23,362 of 24,918 |
| Excluded from time measures | 1,556 |
| Strictly over 24 hours | 11,290 of 23,362 (48.3%) |
| Typical / long-tail duration | 22.1-hour median / 381.55-hour nearest-rank P90 |
| Power BI filter spot check | April 2016 × Moderate × Category 46: 737 total, 728 valid, 445 delayed |

## Reproducible work

- [SQLite queries](../methods/analysis.sql): views for KPI reconciliation, month, category and priority.
- [Priority-mix check](priority-sensitivity.md): compare the categories at the same pooled priority weights.
- [Data dictionary](data-dictionary.md): field definitions and data-grain notes.
- [Verification results](verification-results.txt): independent raw-data reconciliation and Windows Power BI Desktop checks.
- [Complete project](../Tykee-Wiley-Healthcare-IT-Portfolio.zip): data, Excel workbook, SQLite database, editable Power BI report, and offline dashboard. Extract the ZIP before opening; in Power BI Desktop, select **Home → Refresh** on first open.

## Model and review queue

A logistic regression uses five categorical fields available or approximated at intake. Training, validation, and test data are split in time order. A threshold selected on validation flagged 23.1% of later records: 55.5% of the flags were real delays, but only 35.0% of delays were caught. Average precision was 0.491 versus a prevalence baseline of 0.366. This is evidence for a limited human-review pilot, not an automatic routing decision.

- [Review-capacity test](review-capacity.md): compare model ranking with simple priority and oldest-first rules at different review budgets.
- [Held-out evaluation](../methods/model-evaluation.json)
- [Review-queue replay script](../methods/review-queue.py): adds up to 20 historical flags for inspection. A replay adds no duplicates and preserves reviewed entries. It sends no messages and does not change ticket priority. No Microsoft Power Automate cloud flow was deployed.

## What the analysis cannot establish

The 24-hour threshold is a project benchmark, not a hospital SLA. Category labels are anonymized and do not identify clinical services. The recorded delays support where to investigate, not why the delays occurred or what a change would save.
