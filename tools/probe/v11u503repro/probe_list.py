#!/usr/bin/env python3
"""probe_list.py <case-list-file> [check_probe args...]: check_probe.py over the listed cases only."""
import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', 'scripts'))
import check_probe as cp
want = [l.strip() for l in open(sys.argv[1]) if l.strip()]
cp.cases = lambda pattern: [w for w in want if os.path.isfile(os.path.join(cp.ROOT, w, 'dut.sv'))]
sys.argv = [sys.argv[0]] + sys.argv[2:]
cp.main()
