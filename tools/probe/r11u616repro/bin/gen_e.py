import os
kinds={'i':'typedef int rs_t;','l':'typedef logic [3:0] rs_t;','s':'typedef struct packed { logic a; } rs_t;',
       'e':'typedef enum {A, B} rs_t;','b':'typedef enum bit [1:0] {A, B} rs_t;','c':'typedef other rs_t;','t':'typedef string rs_t;'}
dims={'q':'[$]','d':'[]','a':'[string]','f':'[2]','aa':'[other][int]'}
for k,td in kinds.items():
    for dn,dm in dims.items():
        src=f"package p;\nclass other;\nendclass\nclass pol;\n  {td}\nendclass\nclass rec;\n  pol::rs_t m{dm};\nendclass\nendpackage\n"
        d=f'E/e_{k}_{dn}'; os.makedirs(d,exist_ok=True); open(d+'/dut.sv','w').write(src)
    # controls: inherited bare (form 0) and imported owner (unresolved)
    src=f"package p;\nclass pol;\n  {td}\nendclass\nclass rec extends pol;\n  rs_t m[$];\nendclass\nendpackage\n"
    if k=='c': src=src.replace('package p;\n','package p;\nclass other;\nendclass\n')
    d=f'E/x_{k}_inhbare'; os.makedirs(d,exist_ok=True); open(d+'/dut.sv','w').write(src)
    src=f"package q;\nclass other;\nendclass\nclass pol;\n  {td}\nendclass\nendpackage\npackage p;\nimport q::*;\nclass rec;\n  pol::rs_t m[$];\nendclass\nendpackage\n"
    d=f'E/x_{k}_import'; os.makedirs(d,exist_ok=True); open(d+'/dut.sv','w').write(src)
