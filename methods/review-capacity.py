"""Compare three queue ordering rules on the same retrospective holdout.

Extract the portfolio ZIP. Supply the extracted folder containing the
numbered project directories; no packages or network access are required.

    python review-capacity.py "/path/to/Healthcare IT Portfolio"
"""
import argparse
import csv
from pathlib import Path

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("project", type=Path)
root = parser.parse_args().project


def read(relative):
    with (root / relative).open(newline="", encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


incidents = read("02 - Working Data/incidents.csv")
incident = {r["ticket_id"]: r for r in incidents}
holdout = read("06 - Prediction Model/heldout_scores.csv")
assert len(incidents) == len(incident)
assert len(holdout) == len({r["ticket_id"] for r in holdout})
assert all(incident[r["ticket_id"]]["resolution_status"] == "Valid" for r in holdout)
assert all(incident[r["ticket_id"]]["opened_at"] == r["opened_at"] for r in holdout)
priority_order = {"1 - Critical": 1, "2 - High": 2, "3 - Moderate": 3, "4 - Low": 4}


def is_delay(row):
    r = incident[row["ticket_id"]]
    value = float(r["hours_to_resolve"]) > 24
    assert value == (r["over_24h"] == "1")
    return value


flagged = [r for r in holdout if r["review_flag"] == "1"]
model = sorted(flagged, key=lambda r: (-float(r["risk_score"]), r["ticket_id"]))
priority = sorted(holdout, key=lambda r: (
    priority_order.get(incident[r["ticket_id"]]["priority"], 99),
    r["opened_at"], r["ticket_id"]))
fifo = sorted(holdout, key=lambda r: (r["opened_at"], r["ticket_id"]))

assert (len(holdout), sum(map(is_delay, holdout)), len(flagged)) == (4472, 1635, 1032)
print("budget,model_delays,priority_first_delays,oldest_first_delays")
for budget in (10, 20, 40):
    results = [sum(map(is_delay, order[:budget])) for order in (model, priority, fifo)]
    print(budget, *results, sep=",")
