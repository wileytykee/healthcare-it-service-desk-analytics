"""Load historical model predictions into a local, private human-review queue."""
import argparse, csv, json, sqlite3, math
from pathlib import Path
here=Path(__file__).resolve().parent
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--scores',type=Path,default=here.parent/'06 - Prediction Model/heldout_scores.csv')
p.add_argument('--db',type=Path,default=here/'review.sqlite')
p.add_argument('--budget',type=int,default=20)
p.add_argument('--close',help='Mark one review ID as reviewed; no ticket is changed.')
args=p.parse_args()
if args.budget<1: p.error('Budget must be positive')
with args.scores.open(newline='') as f: src=list(csv.DictReader(f))
assert len(src)==len({r['ticket_id'] for r in src}), 'Score file must have unique ticket IDs'
def usable(r):
 v=float(r['risk_score'])
 assert math.isfinite(v) and 0<=v<=1 and r['review_flag'] in ('0','1')
 return r['review_flag']=='1'
batch=sorted((r for r in src if usable(r)),key=lambda r:(-float(r['risk_score']),r['ticket_id']))[:args.budget]
with sqlite3.connect(args.db) as c:
 c.execute("""CREATE TABLE IF NOT EXISTS review (
  review_id TEXT PRIMARY KEY, ticket_id TEXT NOT NULL, opened_at TEXT, risk REAL NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('pending','reviewed')), source TEXT NOT NULL)""")
 initial=c.total_changes
 c.executemany('INSERT OR IGNORE INTO review VALUES (?,?,?,?,?,?)',[
  ('replay-v1:'+r['ticket_id'],r['ticket_id'],r['opened_at'],float(r['risk_score']),'pending','historical simulation') for r in batch])
 added=c.total_changes-initial
 reviewed=0
 if args.close:
  touched=c.execute("UPDATE review SET status='reviewed' WHERE review_id=? AND status='pending'",(args.close,))
  reviewed=touched.rowcount
 summary={k:v for k,v in c.execute('SELECT status,count(*) FROM review GROUP BY status')}
 print(json.dumps({'added':added,'marked_reviewed':reviewed,'queue':summary,'nightly_or_live_actions':0}))
