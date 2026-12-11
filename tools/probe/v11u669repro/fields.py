import re,sys
save=open(sys.argv[1]).read(); lis=open(sys.argv[2]).read()
def blocks(text, head_re):
    out={}
    for m in re.finditer(head_re, text):
        name=m.group(1); start=m.end()
        # block ends at next line starting with "  }\n\n" or "}\n\n"
        end=text.find('\n  void operator()', start) if 'operator' in head_re else text.find('\nvoid UhdmListener::', start)
        out[name]=text[start: end if end>0 else len(text)]
    return out
sb=blocks(save, r'void operator\(\)\(const (\w+) \*const obj, Serializer')
lb=blocks(lis, r'void UhdmListener::listen(\w+)_\(const \w+\* const object\)')
lb={k.lower():v for k,v in lb.items()}
rows=[];total=0
for cls,body in sorted(sb.items()):
    sf=set(re.findall(r'GetId\(\(?\*?obj->(\w+)\(\)',body))
    sbase=re.findall(r'operator\(\)\(static_cast<const (\w+)\*>\(obj\)',body)
    lbody=lb.get(cls.lower())
    if lbody is None:
        print("NOLISTENER",cls,sorted(sf)); continue
    lf=set(re.findall(r'object->(\w+)\(\)',lbody))
    lbase=re.findall(r'^  listen(\w+)_\(object\);',lbody,re.M)
    total+=len(sf)
    miss=sf-lf; extra=lf-sf
    bb=(sbase[0] if sbase else None, lbase[0].lower() if lbase else None)
    if miss or (bb[0] or '').lower()!=(bb[1] or ''): print("CLASS",cls,"base",bb,"written-not-walked",sorted(miss),"walked-not-written",sorted(extra))
print("classes",len(sb),"ref fields written",total)
