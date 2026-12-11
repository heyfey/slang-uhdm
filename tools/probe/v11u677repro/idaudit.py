#!/usr/bin/env python3
"""idaudit.py IDLIST CELLDIR... -- the object audit of a grid cell.

For each cell directory holding g.uhdm (golden), p.uhdm (base) and n.uhdm
(patched), list every object with IDLIST (kind, name, line, parent kind and
name per line, after the leading object number) and print one line:

  <cell> tot=G/P/N keydist=<g vs p>/<g vs n> new=<k> [<key> ...]

keydist counts the keys whose count differs between golden and ours; new
counts the keys whose patched count exceeds both golden's and the base's (an
object neither has: a break unless named).
"""
import collections
import subprocess
import sys


def ids(idlist, db):
    out = subprocess.run([idlist, db], capture_output=True, text=True).stdout
    c = collections.Counter()
    for line in out.splitlines():
        parts = line.split(' ', 1)
        if len(parts) == 2:
            c[parts[1]] += 1
    return c


def dist(a, b):
    return sum(1 for k in set(a) | set(b) if a[k] != b[k])


def main():
    idlist = sys.argv[1]
    for cell in sys.argv[2:]:
        try:
            g, p, n = (ids(idlist, f"{cell}/{x}.uhdm") for x in "gpn")
        except OSError as e:
            print(cell, "ERR", e)
            continue
        new = sorted(k for k in n if n[k] > max(g[k], p[k]))
        print(f"{cell.rstrip('/').split('/')[-1]} tot={sum(g.values())}/"
              f"{sum(p.values())}/{sum(n.values())} keydist={dist(g, p)}/"
              f"{dist(g, n)} new={len(new)}", *[f"[{k}]" for k in new])


if __name__ == "__main__":
    main()
