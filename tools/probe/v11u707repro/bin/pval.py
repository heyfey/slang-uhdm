# pval.py <dump> [param name]: the vpiRhs subtree of each param_assign whose
# lhs is the named parameter (default P), condensed to one line per object.
import sys, re
lines = open(sys.argv[1]).read().split('\n')
name = sys.argv[2] if len(sys.argv) > 2 else 'P'
out = []
i = 0
while i < len(lines):
    l = lines[i]
    m = re.match(r'^(\s*)\\_param_assign:', l)
    if m:
        ind = len(m.group(1))
        j = i + 1
        blk = []
        while j < len(lines) and (len(lines[j]) - len(lines[j].lstrip()) > ind):
            blk.append(lines[j]); j += 1
        lhs = [b for b in blk if re.search(r'\\_parameter: \(([^)]*\.)?%s\)' % re.escape(name), b)]
        if lhs and any('vpiLhs' in b for b in blk):
            # print rhs objects (skip parent links)
            cur = []
            skip = False
            for b in blk:
                s = b.strip()
                if s.startswith('|vpiLhs'): break
                if s.startswith('|vpiParent') or s.startswith('|vpiFullName'):
                    skip = True; continue
                if skip: skip = False; continue
                if s.startswith('\\_'):
                    cur.append('\n' + ' ' * ((len(b) - len(b.lstrip())) // 2) + s.split(', file:')[0])
                elif s.startswith('|vpi') or s.startswith('|BIN') or s.startswith('|UINT') or s.startswith('|INT') or s.startswith('|HEX'):
                    if not s.startswith('|vpiOperand') and not s.startswith('|vpiRhs') and not s.startswith('|vpiTypespec') and not s.startswith('|vpiActual'):
                        cur.append(' ' + s[1:])
            out.append(''.join(cur))
        i = j
    else:
        i += 1
print('\n====='.join(out))
