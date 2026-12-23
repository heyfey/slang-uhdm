import os
kinds={'i':'typedef int rs_t;','s':'typedef struct packed { logic a; } rs_t;'}
for k,td in kinds.items():
    C={}
    C['r17_owner_in_base']=f"package p;\nclass base;\n  class pol;\n    {td}\n  endclass\nendclass\nclass rec extends base;\n  pol::rs_t m;\nendclass\nendpackage\n"
    C['r18_module_both']=f"module top;\nclass pol;\n  {td}\nendclass\nclass rec;\n  pol::rs_t m;\nendclass\nendmodule\n"
    C['r19_generic_own']=f"package p;\nclass rec #(int N = 1);\n  {td}\n  rec::rs_t m;\nendclass\nendpackage\n"
    C['r20_generic_user']=f"package p;\nclass pol;\n  {td}\nendclass\nclass rec #(int N = 1);\n  pol::rs_t m;\nendclass\nclass u; rec #(2) h; endclass\nendpackage\n"
    C['r21_unit_owner_pkg_user']=f"class pol;\n  {td}\nendclass\npackage p;\nclass rec;\n  pol::rs_t m;\nendclass\nendpackage\n"
    C['r22_pkg_owner_unit_user']=f"package p;\nclass pol;\n  {td}\nendclass\nendpackage\nimport p::*;\nclass rec;\n  pol::rs_t m;\nendclass\n"
    C['r23_interface']=f"interface ifc;\nclass pol;\n  {td}\nendclass\nclass rec;\n  pol::rs_t m;\nendclass\nendinterface\nmodule top; ifc u(); endmodule\n"
    C['r24_two_props']=f"package p;\nclass pol;\n  {td}\nendclass\nclass rec;\n  pol::rs_t m;\n  pol::rs_t m2;\nendclass\nendpackage\n"
    C['r25_late_owner']=f"package p;\nclass rec;\n  zpol::rs_t m;\nendclass\nclass zpol;\n  {td}\nendclass\nendpackage\n"
    for n,src in C.items():
        d=f'R/{n}_{k}'; os.makedirs(d,exist_ok=True); open(d+'/dut.sv','w').write(src)
