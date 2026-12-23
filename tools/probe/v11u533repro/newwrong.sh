#!/usr/bin/env bash
# newwrong.sh <gwdir>: lines of N.dump differing from golden that P.dump did not have (multiset of diff '>' lines)
d=$1
comm -13 <(diff $d/g.dump $d/P.dump | grep '^>' | sort) <(diff $d/g.dump $d/N.dump | grep '^>' | sort)
