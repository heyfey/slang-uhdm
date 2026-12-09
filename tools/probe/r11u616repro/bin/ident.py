import sys,os,collections
# for each cell: objects (multiset) in new not in golden and not in pristine-ours
pt, nt = sys.argv[1], sys.argv[2]
def ms(f):
    try: return collections.Counter(open(f).read().splitlines())
    except: return None
for c in sorted(os.listdir(nt)):
    g=ms(f'{nt}/{c}/id.g'); o=ms(f'{nt}/{c}/id.o'); p=ms(f'{pt}/{c}/id.o')
    if g is None or o is None or p is None: continue
    extra = o - g - p
    if extra: print(c, 'BREAK', dict(extra))
    moved = o != p
    print(c, 'moved' if moved else 'same', 'gl-ours-missing', sum((g-o).values()), 'ours-extra', sum((o-g).values()), '| pristine', sum((g-p).values()), sum((p-g).values()))
