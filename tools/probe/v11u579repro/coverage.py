#!/usr/bin/env python3
"""coverage.py <fires file> <work dir> [<baseline rhs name>]

Per law, from fires.sh output: of the cells where golden folds (golden's
elaborated cont_assign Rhs holds more top-level constants than the
baseline binary's, default pri.rhs, or the law fired with Rhs equal to
golden), how many the law reproduces; and the count of cells where the law
fires and the Rhs is not golden's (must be 0).  The law of a cell is the
switch that fired, else the group letter of the case: B, E -> ELEMSELVAL;
P -> MEMBERPS; S, M -> MEMBERBS; C -> BITCALLWORD.
"""
import os
import re
import sys

GROUP = {"B": "ELEMSELVAL", "E": "ELEMSELVAL", "P": "MEMBERPS",
         "S": "MEMBERBS", "M": "MEMBERBS", "C": "BITCALLWORD"}


def consts(path):
    try:
        return sum(1 for l in open(path) if re.match(r"^  \\_constant", l))
    except OSError:
        return None


def main():
    fires, work = sys.argv[1], sys.argv[2]
    base = sys.argv[3] if len(sys.argv) > 3 else "pri.rhs"
    stat = {}
    for line in open(fires):
        f = line.split()
        case, fired, rhs = f[0], f[1][6:], f[2][4:]
        laws = [s.replace("_OFF", "") for s in fired.split(",") if s and s != "none"]
        grp = case.split("/")[0][0]
        wd = os.path.join(work, case.replace("/", "_"))
        g = consts(os.path.join(wd, "g.rhs"))
        b = consts(os.path.join(wd, base))
        for law in laws or [GROUP.get(grp, "?")]:
            s = stat.setdefault(law, {"folds": [], "hit": [], "wrong": []})
            if laws and rhs == "DIFF":
                s["wrong"].append(case)
            golden_folds = (laws and rhs == "golden") or (
                g is not None and b is not None and g > b)
            if golden_folds:
                s["folds"].append(case)
                if laws and rhs == "golden":
                    s["hit"].append(case)
    for law, s in sorted(stat.items()):
        print(f"{law}: golden folds {len(s['folds'])}, law reproduces "
              f"{len(s['hit'])}, fires and Rhs not golden {len(s['wrong'])}")
        miss = sorted(set(s["folds"]) - set(s["hit"]))
        if miss:
            print("  gaps: " + " ".join(miss))
        if s["wrong"]:
            print("  fires-not-golden: " + " ".join(s["wrong"]))


if __name__ == "__main__":
    main()
