# Healthcare IT Service Desk Analytics

A portfolio simulation using **Power BI, Excel, SQL, and Python** to find where IT support tickets take longest to resolve and recommend where to investigate first.

| Incidents | Valid durations | Median resolution | Over 24 hours |
|---:|---:|---:|---:|
| 24,918 | 23,362 | 22.1 hours | 11,290 (48.3% of valid durations) |

**Recommendation:** Investigate Category 46 first. It had 1,289 delays, a 59.5% delay rate, and a 52.87-hour median. Review tickets for gaps in ownership and handoffs before piloting a routing change. The analysis does not establish what caused the delays.

## Open the project

[**Download the complete portfolio ZIP**](./Tykee-Wiley-Healthcare-IT-Portfolio.zip) and extract it. Start with `START HERE.md`.

- **No Power BI?** Open `05 - Power BI and Dashboard/Offline Dashboard/index.html` for the interactive dashboard.
- **Power BI Desktop:** Open `05 - Power BI and Dashboard/Healthcare IT.pbip`, then select **Home → Refresh** on the first open. The headline measures and three slicers were verified in Windows Power BI Desktop.
- **Reproduce the analysis:** Open the Excel workbook, run the SQLite queries, or read the decision brief and verification results in the numbered folders.

The project includes a chronological delay-model evaluation and a tested offline human-review queue. It does not claim to be deployed in a hospital or in Microsoft Power Automate.

**Data:** Amaral, Fantinato & Peres, [Incident management process enriched event log](https://doi.org/10.24432/C57S4H), UCI Machine Learning Repository, CC BY 4.0. The hospital setting is simulated using anonymized IT-company support records. No patient data. Twenty-four hours is a project benchmark, not a service-level agreement.
