#!/usr/bin/env python3
"""gold.py <probe-rel>: print the cached golden path of a probe case (check_probe's key)."""
import os, sys
os.environ.setdefault("SURELOG", "/home/heyfey/git-repos/slang-uhdm/third_party/Surelog/build/bin/surelog")
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', 'scripts'))
import check_probe as cp, verify_golden as vg
h = vg.cache_load(cp.cache_dir(sys.argv[1]))
print(h[1] if h else '')
