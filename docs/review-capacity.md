# Does the model earn a spot in the review queue?

The model beat a prevalence baseline on held-out data. That doesn’t show that it ranks work better than a simple priority rule. This test asks a practical question: **How many eventual delays surface when the reviewer can inspect only a small batch?**

## Same pool, three ways to rank it

The same retrospective holdout contains **4,472 tickets**, of which **1,635** eventually took more than 24 hours. The risk threshold flags **1,032**.

- **Score-first:** Among flagged tickets, review highest score first. Break ties by ticket ID.
- **Priority-first:** Review highest initial priority first. Break ties by oldest opening time, then ticket ID.
- **Oldest-first:** Review by earliest opening time, then ticket ID.

| Review slots | Score-first | Priority-first | Oldest-first |
|---:|---:|---:|---:|
| 10 | 8 delays | 7 delays | 2 delays |
| 20 | 10 delays | **16 delays** | 8 delays |
| 40 | 21 delays | **31 delays** | 11 delays |

At the 20-ticket budget used in the demo, priority-first surfaced six more eventual delays (80% of slots vs. 50% for score-first). Score-first did slightly better at 10, but the order changed when the reviewer could take 20 or 40.

**Decision:** Keep priority-first as the default. If testing continues, log scores alongside existing triage and test whether scores add value within priority groups before changing the queue.

**Limit:** This ranks a fixed historical pool, not a live sequence of arrivals. The priority comparator is a benchmark, not proof of how the source organization triaged tickets. It measures which historical delays would surface, not whether a review would prevent them. Use the [replay script](../methods/review-capacity.py) with the extracted [portfolio ZIP](../Tykee-Wiley-Healthcare-IT-Portfolio.zip) to reproduce the counts.
