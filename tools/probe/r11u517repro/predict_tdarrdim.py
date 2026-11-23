# predict1.py <root>... : files with a module/interface/program typedef of a packed
# array over a named type or an anonymous struct/union/enum with a non-literal bound
import os, re, sys
KW = {'logic','bit','reg','int','integer','byte','shortint','longint','signed','unsigned','wire'}
def scan(path):
    try: src = open(path, errors='replace').read()
    except OSError: return False
    src = re.sub(r'//[^\n]*', '', src); src = re.sub(r'/\*.*?\*/', '', src, flags=re.S)
    scope = []
    hit = False
    for m in re.finditer(r'\b(module|interface|program|package|class|endmodule|endinterface|endprogram|endpackage|endclass|typedef)\b', src):
        w = m.group(1)
        if w.startswith('end'):
            if scope: scope.pop()
            continue
        if w != 'typedef':
            if w == 'interface' and re.match(r'interface\s+class', src[m.start():]): w = 'class'
            scope.append(w); continue
        if not scope or scope[-1] not in ('module', 'interface', 'program'): continue
        body = src[m.end():src.find(';', m.end())+1] if '{' not in src[m.end():src.find(';', m.end())] else None
        rest = src[m.end():]
        mm = re.match(r'\s*(struct|union|enum)\b', rest)
        if mm:
            # find matching close brace
            i = rest.find('{');
            if i < 0: continue
            d = 0
            for j in range(i, len(rest)):
                if rest[j] == '{': d += 1
                elif rest[j] == '}':
                    d -= 1
                    if d == 0: break
            tail = rest[j+1:rest.find(';', j)]
        else:
            mm = re.match(r'\s*([A-Za-z_][\w$]*(?:\s*::\s*[A-Za-z_][\w$]*)?)\s*(\[.*?)\s*[A-Za-z_]\w*\s*;', rest, re.S)
            if not mm or mm.group(1) in KW: continue
            tail = mm.group(2)
        dims = re.findall(r'\[([^\]]*)\]', tail.split(';')[0])
        for dd in dims:
            if ':' in dd and re.search(r'[A-Za-z_$]', dd):
                hit = True
    return hit
for root in sys.argv[1:]:
    for dp, _, fs in os.walk(root):
        for f in fs:
            if f.endswith(('.sv', '.v', '.svh')) and scan(os.path.join(dp, f)):
                print(os.path.join(dp, f))
