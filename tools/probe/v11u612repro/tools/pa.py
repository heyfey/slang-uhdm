import sys, re
# pa.py <dump> <param name> : print every param_assign block whose lhs is that param (all listings)
dump, name = sys.argv[1], sys.argv[2]
L = open(dump).read().split('\n')
def ind(s): return len(s) - len(s.lstrip(' '))
i = 0; k = 0
while i < len(L):
    s = L[i]
    if s.lstrip().startswith('\\_param_assign:') :
        d = ind(s); j = i + 1
        while j < len(L) and (ind(L[j]) > d or (ind(L[j]) == d and L[j].lstrip().startswith('|'))):
            j += 1
        blk = L[i:j]
        lhs = [x for x in blk if re.search(r'\\_parameter: \(([^)]*)[.:]%s\)' % re.escape(name), x)]
        if lhs:
            k += 1
            print('--- block %d' % k)
            print('\n'.join(x[d:] for x in blk))
        i = j
    else:
        i += 1
