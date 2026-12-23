#!/usr/bin/env python3
"""moved.py OLD.json NEW.json: per pass-528 head, where its rows stand in this census
(same head, another head, or gone = equal or not censused), and the heads new since 528."""
import json, sys, collections
old = {(r[0], r[2], r[3]): tuple(r[4:8]) for r in json.load(open(sys.argv[1]))}
new = {(r[0], r[2], r[3]): tuple(r[4:8]) for r in json.load(open(sys.argv[2]))}
hk = lambda k: f'{k[0]} / {k[1]} / `{k[2].replace("|", chr(92) + "|")}` / {k[3]}'
byold = collections.defaultdict(list)
for k, h in old.items(): byold[h].append(k)
print('| head at 5da6720e2 (pass 528) | rows then | same head now | other head now | gone (equal) | tests gone |')
print('|---|---|---|---|---|---|')
tot = collections.Counter()
for h, ks in sorted(byold.items(), key=lambda kv: -len(kv[1]))[:40]:
    same = sum(1 for k in ks if new.get(k) == h); gone = [k for k in ks if k not in new]
    other = len(ks) - same - len(gone)
    gt = sorted({k[1] for k in gone}, key=str.lower)
    print(f'| {hk(h)} | {len(ks)} | {same} | {other} | {len(gone)} | {", ".join(gt[:4])}{" ..." if len(gt) > 4 else ""} |')
for k, h in old.items():
    tot['same' if new.get(k) == h else ('gone' if k not in new else 'other')] += 1
newrows = [k for k in new if k not in old]
print(f'\nAll {len(old)} pass-528 rows: same head {tot["same"]}, other head {tot["other"]}, gone {tot["gone"]}; '
      f'rows not in pass 528\'s census: {len(newrows)} ({len({k[1] for k in newrows})} tests)')
