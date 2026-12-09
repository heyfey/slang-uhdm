import os
kinds={'i':'typedef int rs_t;','s':'typedef struct packed { logic a; } rs_t;'}
for k,td in kinds.items():
    C={}
    C['r26_base_otherpkg_nested']=f"package q;\nclass base;\n  class pol;\n    {td}\n  endclass\nendclass\nendpackage\npackage p;\nclass rec extends q::base;\n  pol::rs_t m;\nendclass\nendpackage\n"
    C['r27_explicit_import']=f"package q;\nclass pol;\n  {td}\nendclass\nendpackage\npackage p;\nimport q::pol;\nclass rec;\n  pol::rs_t m;\nendclass\nendpackage\n"
    C['r28_base_samepkg_nested_grand']=f"package p;\nclass base;\n  class pol;\n    {td}\n  endclass\nendclass\nclass mid extends base; endclass\nclass rec extends mid;\n  pol::rs_t m;\nendclass\nendpackage\n"
    C['r29_owner_nested_in_unrel']=f"package p;\nclass holder;\n  class pol;\n    {td}\n  endclass\nendclass\nclass rec;\n  typedef holder::pol hp_t;\n  hp_t::rs_t m;\nendclass\nendpackage\n"
    C['r30_import_into_class_pkg_also_local']=f"package q;\nclass pol;\n  {td}\nendclass\nendpackage\npackage p;\nimport q::*;\nclass pol2; endclass\nclass rec extends q::pol;\n  pol::rs_t m;\nendclass\nendpackage\n"
    for n,src in C.items():
        d=f'R/{n}_{k}'; os.makedirs(d,exist_ok=True); open(d+'/dut.sv','w').write(src)
