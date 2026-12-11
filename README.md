# Healthcare IT Service Desk Analytics

**Decision:** Where should an IT service desk manager investigate first to reduce ticket delays?

**Recommendation:** Start with Category 46. Category 53 had the most delayed tickets, but Category 46 had almost as many delays (1,289 vs. 1,344) and nearly twice the median resolution time (52.87 vs. 27.13 hours). Review handoffs and queue ownership before changing routing. The delay-rate gap remains **6.8 percentage points** after applying the same priority mix to both categories.

## Power BI dashboard

![Full Power BI dashboard with four KPI cards, month, priority and category filters, a category comparison, a monthly trend and the recommendation](assets/power-bi-dashboard.png)

*Exported from Power BI Desktop with all filters cleared. The incident card rounds 24,918 to 25K. Filters work in the editable report, not in this image.*

## Results at a glance

![Results at a glance: 24,918 incidents, 22.1-hour median, 48.3% over 24 hours, and a side-by-side comparison of Categories 46 and 53](assets/results-at-a-glance.svg)

*Results summary from the verified dataset. The editable report was tested in Windows Power BI Desktop.*

## Review the case study

| Start here | What you’ll see |
|---|---|
| [Findings and recommendations](docs/decision-brief.md) | Why Category 46 is the first investigation and how to test a routing change. |
| [Technical notes](docs/technical-notes.md) | Event-to-incident transformation, definitions, and a cross-tool reconciliation example. |
| [SQL](methods/analysis.sql) · [Verification](docs/verification-results.txt) | Query logic and checks against source data, Excel, SQLite, and Power BI. |
| [Priority-mix check](docs/priority-sensitivity.md) | Tests whether the category recommendation holds when both categories get the same priority weights. |
| [Review-capacity test](docs/review-capacity.md) · [Model evaluation](methods/model-evaluation.json) | At 20 review slots, priority-first surfaced 16 later delays versus 10 for the model. Keep priority-first. |
| [Download the core project ZIP](./Tykee-Wiley-Healthcare-IT-Portfolio.zip) | Editable Power BI report, offline dashboard, Excel workbook, SQLite database, data, and scripts. The two newer decision tests are linked above. |

## Run the dashboard

Extract the ZIP. Open **05 - Power BI and Dashboard → Healthcare IT.pbip** in Power BI Desktop on Windows and select **Home → Refresh** on the first open. For a browser-only demo, open **05 - Power BI and Dashboard → Offline Dashboard → index.html** from the extracted folder.

**Scope:** A simulated hospital IT use case built with anonymized IT-company records. No patient data, actual hospital SLA, or production deployment. Source: Amaral, Fantinato & Peres, [Incident management process enriched event log](https://doi.org/10.24432/C57S4H), UCI Machine Learning Repository, CC BY 4.0.
