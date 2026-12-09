import os
td='typedef int rs_t;'
C={}
C['p1_generic_own_scoped']=f"package p;\nclass rec #(int N = 1);\n  {td}\n  rec::rs_t m;\nendclass\nendpackage\n"
C['p2_generic_own_specialized']=f"package p;\nclass rec #(int N = 1);\n  {td}\n  rec#()::rs_t m;\nendclass\nendpackage\n"
C['p3_scope_is_class']=f"package p;\nclass pol;\n  {td}\nendclass\nclass rec;\n  typedef pol pol_t;\n  pol::rs_t m;\nendclass\nendpackage\n"
C['p4_scope_is_typedef']=f"package p;\nclass pol;\n  {td}\nendclass\nclass rec;\n  typedef pol pol_t;\n  pol_t::rs_t m;\nendclass\nendpackage\n"
C['p5_owner_in_user_pkg']=f"package q;\nclass other;\nendclass\nendpackage\npackage p;\nimport q::*;\nclass pol;\n  {td}\nendclass\nclass rec;\n  pol::rs_t m;\nendclass\nendpackage\n"
C['p6_owner_imported']=f"package q;\nclass pol;\n  {td}\nendclass\nendpackage\npackage p;\nimport q::*;\nclass other;\nendclass\nclass rec;\n  pol::rs_t m;\nendclass\nendpackage\n"
C['p7_owner_nested_in_base']=f"package q;\nclass base;\n  class pol;\n    {td}\n  endclass\nendclass\nendpackage\npackage p;\nimport q::*;\nclass rec extends base;\n  pol::rs_t m;\nendclass\nendpackage\n"
C['p8_owner_imported_base']=f"package q;\nclass base;\nendclass\nclass pol;\n  {td}\nendclass\nendpackage\npackage p;\nimport q::*;\nclass rec extends base;\n  pol::rs_t m;\nendclass\nendpackage\n"
for n,src in C.items():
    os.makedirs('R2/'+n,exist_ok=True); open(f'R2/{n}/dut.sv','w').write(src)
