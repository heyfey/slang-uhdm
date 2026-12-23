import os
kinds={'i':'typedef int rs_t;','s':'typedef struct packed { logic a; } rs_t;','l':'typedef logic [3:0] rs_t;'}
for k,td in kinds.items():
    pre=f"package p;\nclass pol;\n  {td}\nendclass\n"
    C={}
    C['s01_local']=pre+"class rec;\n  function void f();\n    pol::rs_t x;\n  endfunction\nendclass\nendpackage\n"
    C['s02_formal']=pre+"class rec;\n  function void f(pol::rs_t a);\n  endfunction\nendclass\nendpackage\n"
    C['s03_return']=pre+"class rec;\n  function pol::rs_t f();\n  endfunction\nendclass\nendpackage\n"
    C['s04_task_out']=pre+"class rec;\n  task t(output pol::rs_t a);\n  endtask\nendclass\nendpackage\n"
    C['s05_extern_local']=pre+"class rec;\n  extern function void f();\nendclass\nfunction void rec::f();\n  pol::rs_t x;\nendfunction\nendpackage\n"
    C['s06_alias']=pre+"class rec;\n  typedef pol::rs_t my_t;\n  my_t m;\nendclass\nendpackage\n"
    C['s08_struct_member']=pre+"class rec;\n  typedef struct packed { pol::rs_t a; } st_t;\n  st_t m;\nendclass\nendpackage\n"
    C['s09_cast']=pre+"class rec;\n  int y;\n  function void f();\n    y = int'(pol::rs_t'(3));\n  endfunction\nendclass\nendpackage\n"
    C['s10_bits']=pre+"class rec;\n  int y;\n  function void f();\n    y = $bits(pol::rs_t);\n  endfunction\nendclass\nendpackage\n"
    C['s11_pkg_var']=pre+"pol::rs_t pv;\nendpackage\n"
    C['s12_module_var']=f"class pol;\n  {td}\nendclass\nmodule top;\n  pol::rs_t mv;\nendmodule\n"
    C['s13_block_local']=pre+"class rec;\n  function void f();\n    begin\n      pol::rs_t x;\n    end\n  endfunction\nendclass\nendpackage\n"
    C['s14_formal_dir']=pre+"class rec;\n  function void f(input pol::rs_t a);\n  endfunction\nendclass\nendpackage\n"
    for n,src in C.items():
        d=f'S/{n}_{k}'; os.makedirs(d,exist_ok=True); open(d+'/dut.sv','w').write(src)
