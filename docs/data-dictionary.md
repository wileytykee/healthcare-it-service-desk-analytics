# Clean incident data contract

Grain: exactly one row per incident ID. The raw file is event-grain and untouched.
The clean extract deliberately omits caller identifiers, user identifiers, free text and service names.

| Field | Meaning |
|---|---|
| ticket_id | Anonymized UCI incident identifier; primary key |
| opened_at / opened_month | Open timestamp and YYYY-MM month. Source timezone not documented. |
| first_recorded_update_at | Timestamp of earliest observed source row for the incident. Row order breaks ties. |
| priority, category, contact_type, impact, urgency | First observed row values; missing code becomes Unknown. These are approximate intake features. |
| resolved_at / closed_at | Latest observed known times for each field across source rows. Closing is administrative and is not used as resolution. |
| hours_to_resolve | Elapsed time between recorded open and last observed resolution, rounded to five decimals; empty when invalid. |
| resolution_status | Valid, missing open, missing resolution, or negative duration. Invalid durations remain in incident counts. |
| over_24h | 1 if strictly more than 24 hours, 0 if valid and at most 24, empty if invalid. Not an actual service-level agreement. |
| event_count | Number of source rows for the incident, used for reconciliation. Identical event rows are retained. |
| reopen_count / reassignment_count | Maximum recorded count across events; outcome-era facts, never used for prediction. |

**Cleaning workflow:** verify raw file against SHA-256 in Data Quality; retain it unchanged; normalize sentinels; parse day-first timestamps; order events; reduce to incident grain; reconcile incident/event counts; hold invalid durations out of time KPIs. To inspect in Excel, open the analysis workbook and import the clean CSV as a separate table using **Data → From Text/CSV**. Set ticket ID/category/priority/month to Text; check the row count and blank duration reasons against the quality sheet.

**Model design:** training and validation labels must have matured before each following split; the test set is later and not used for threshold selection. The data source may have backfilled fields into early snapshots; timestamp ordering alone cannot guarantee original availability. Delayed and non-delayed resolved episodes are scored for a held-out replay, not used to train on future fields. Unresolved cases are excluded in evaluation; the approach would require a prospective study in a real service desk before use.
