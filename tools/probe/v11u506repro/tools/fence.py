import re
def names():
    t = open('/tmp/wt_v11u506/tools/probe/r11u107repro/canaudit.sh').read()
    m = re.search(r'^FENCED="([^"]*)"', t, re.M)
    return [x for x in re.split(r'[\s|]+', m.group(1)) if x]
_N = names()
_RX = re.compile(r'\b(' + '|'.join(re.escape(n) for n in _N) + r')\b')
def fenced(s): return bool(_RX.search(s))
