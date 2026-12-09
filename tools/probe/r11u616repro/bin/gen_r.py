import os
kinds={'i':'typedef int rs_t;','s':'typedef struct packed { logic a; } rs_t;','e':'typedef enum bit [1:0] {A, B} rs_t;'}
def cells(td):
    C={}
    C['r01_unrel']=f"package p;\nclass pol;\n  {td}\nendclass\nclass rec;\n  pol::rs_t m;\nendclass\nendpackage\n"
    C['r02_derived']=f"package p;\nclass pol;\n  {td}\nendclass\nclass rec extends pol;\n  pol::rs_t m;\nendclass\nendpackage\n"
    C['r03_otherpkg_import']=f"package q;\nclass pol;\n  {td}\nendclass\nendpackage\npackage p;\nimport q::*;\nclass rec;\n  pol::rs_t m;\nendclass\nendpackage\n"
    C['r04_otherpkg_qual']=f"package q;\nclass pol;\n  {td}\nendclass\nendpackage\npackage p;\nclass rec;\n  q::pol::rs_t m;\nendclass\nendpackage\n"
    C['r05_unit']=f"class pol;\n  {td}\nendclass\nclass rec;\n  pol::rs_t m;\nendclass\n"
    C['r06_nested_in_user']=f"package p;\nclass rec;\n  class pol;\n    {td}\n  endclass\n  pol::rs_t m;\nendclass\nendpackage\n"
    C['r07_nested_sibling']=f"package p;\nclass outer;\n  class pol;\n    {td}\n  endclass\n  class rec;\n    pol::rs_t m;\n  endclass\nendclass\nendpackage\n"
    C['r08_own_scoped']=f"package p;\nclass rec;\n  {td}\n  rec::rs_t m;\nendclass\nendpackage\n"
    C['r09_param_default']=f"package p;\nclass pol #(type T = int);\n  {td}\nendclass\nclass rec;\n  pol#()::rs_t m;\nendclass\nendpackage\n"
    C['r10_param_spec']=f"package p;\nclass pol #(type T = int);\n  {td}\nendclass\nclass rec;\n  pol#(bit)::rs_t m;\nendclass\nendpackage\n"
    C['r11_fwd']=f"package p;\ntypedef class pol;\nclass rec;\n  pol::rs_t m;\nendclass\nclass pol;\n  {td}\nendclass\nendpackage\n"
    C['r12_static']=f"package p;\nclass pol;\n  {td}\nendclass\nclass rec;\n  static pol::rs_t m;\nendclass\nendpackage\n"
    C['r13_rand']=f"package p;\nclass pol;\n  {td}\nendclass\nclass rec;\n  rand pol::rs_t m;\nendclass\nendpackage\n"
    C['r14_init']=f"package p;\nclass pol;\n  {td}\nendclass\nclass rec;\n  pol::rs_t m = 0;\nendclass\nendpackage\n"
    C['r15_unit_in_module']=f"class pol;\n  {td}\nendclass\nmodule top;\nclass rec;\n  pol::rs_t m;\nendclass\nendmodule\n"
    C['r16_unpacked_use']=f"package p;\nclass pol;\n  {td}\nendclass\nclass rec;\n  pol::rs_t m[$];\nendclass\nendpackage\n"
    return C
for k,td in kinds.items():
    for n,src in cells(td).items():
        if k=='s' and n=='r14_init': src=src.replace('= 0','= \'0')
        if k=='e' and n=='r14_init': src=src.replace('= 0','= pol::A')
        d=f'R/{n}_{k}'; os.makedirs(d,exist_ok=True); open(d+'/dut.sv','w').write(src)
