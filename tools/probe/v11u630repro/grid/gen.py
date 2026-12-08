import sys, os
# lines: name | params (module param list text) | body
root=sys.argv[1]
for line in open(sys.argv[2]):
    line=line.rstrip('\n')
    if not line.strip() or line.startswith('#'): continue
    name,params,body=[x.strip() for x in line.split('|',2)]
    d=os.path.join(root,name); os.makedirs(d,exist_ok=True)
    hdr = f"module dut #({params})" if params else "module dut"
    body = body.replace(';; ', ';\n  ')
    src = f"{hdr} (output logic [127:0] w);\n  {body}\nendmodule\n" if 'MODULE' not in body else body.replace('MODULE','').replace('\\n','\n')+'\n'
    open(os.path.join(d,'dut.sv'),'w').write(src)
