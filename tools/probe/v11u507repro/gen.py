import os, sys
root = sys.argv[1]
C = {}
FP = """  function automatic int f;
    input int a;
    int k = a + 1;
    static int s = 5;
    f = k + s;
  endfunction
"""
# ---- A: import chains and mixes
C['A/a01_chain2'] = f"package p;\n{FP}endpackage\npackage q;\n  import p::*;\nendpackage\npackage r;\n  import q::*;\nendpackage\nmodule top; endmodule\n"
C['A/a02_chain2_export'] = f"package p;\n{FP}endpackage\npackage q;\n  import p::*;\n  export p::*;\nendpackage\npackage r;\n  import q::*;\nendpackage\nmodule top; endmodule\n"
C['A/a03_chain3_export'] = f"package p;\n{FP}endpackage\npackage q;\n  import p::*;\n  export p::*;\nendpackage\npackage r;\n  import q::*;\n  export q::*;\nendpackage\npackage s;\n  import r::*;\nendpackage\nmodule top; endmodule\n"
C['A/a04_chain_own_fn'] = f"package p;\n{FP}endpackage\npackage q;\n  import p::*;\n  function automatic int g;\n    input int b;\n    int m = b * 2;\n    g = m;\n  endfunction\nendpackage\npackage r;\n  import q::*;\nendpackage\nmodule top; endmodule\n"
C['A/a05_explicit_and_wild'] = f"package p;\n{FP}endpackage\npackage q;\n  import p::f;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
C['A/a06_wild_then_explicit'] = f"package p;\n{FP}endpackage\npackage q;\n  import p::*;\n  import p::f;\nendpackage\nmodule top; endmodule\n"
C['A/a07_many_importers'] = f"package p;\n{FP}endpackage\npackage q;\n  import p::*;\nendpackage\npackage r;\n  import p::*;\nendpackage\nmodule m;\n  import p::*;\n  int x;\n  initial x = f(1);\nendmodule\nmodule top; m u(); endmodule\n"
C['A/a08_iface_program'] = f"package p;\n{FP}endpackage\npackage q;\n  import p::*;\nendpackage\ninterface ifc;\n  import p::*;\nendinterface\nprogram pg;\n  import p::*;\nendprogram\nmodule top; ifc i(); pg g(); endmodule\n"
C['A/a09_q_uses_f'] = f"package p;\n{FP}endpackage\npackage q;\n  import p::*;\n  localparam int L = 3;\n  function automatic int h(int z);\n    return f(z) + L;\n  endfunction\nendpackage\nmodule top; endmodule\n"
C['A/a10_two_homes'] = f"package p;\n{FP}endpackage\npackage p2;\n  function automatic int g;\n    input int b;\n    int m = b;\n    g = m;\n  endfunction\nendpackage\npackage q;\n  import p::*;\n  import p2::*;\nendpackage\nmodule top; endmodule\n"
C['A/a11_import_in_module_chain'] = f"package p;\n{FP}endpackage\npackage q;\n  import p::*;\n  export p::*;\nendpackage\nmodule m;\n  import q::*;\n  int x;\n  initial x = f(2);\nendmodule\nmodule top; m u(); endmodule\n"
# ---- K: local kinds (package function, body port, importer q)
def kf(body, pre=""):
    return f"package p;\n{pre}  function automatic int f;\n    input int a;\n{body}    f = a;\n  endfunction\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
C['K/k01_scalar_formal'] = kf("    int x = a;\n")
C['K/k02_string'] = kf('    string s = "abc";\n')
C['K/k03_packed_struct'] = kf("    ps_t v = '{1, 2};\n", "  typedef struct packed { logic [3:0] a; logic [3:0] b; } ps_t;\n")
C['K/k04_unpacked_struct'] = kf("    us_t v = '{1, 2};\n", "  typedef struct { int a; int b; } us_t;\n")
C['K/k05_class_null'] = kf("    c h = null;\n", "  class c; int v; endclass\n")
C['K/k06_class_new'] = kf("    c h = new;\n", "  class c; int v; endclass\n")
C['K/k07_several_per_decl'] = kf("    int x = 1, y = 2, z;\n")
C['K/k08_reads_local'] = kf("    int x = a;\n    int y = x + 1;\n")
C['K/k09_static_auto_mix'] = kf("    static int s0 = 7;\n    automatic int a0 = a;\n    int b0 = 3;\n")
C['K/k10_logic_vec'] = kf("    logic [7:0] v = 8'hff;\n")
C['K/k11_enum'] = kf("    e_t e = B;\n", "  typedef enum { A, B } e_t;\n")
C['K/k12_real'] = kf("    real r = 1.5;\n")
C['K/k13_dynarr'] = kf("    int d[] = '{1, 2};\n")
C['K/k14_queue'] = kf("    int qq[$] = {1};\n")
C['K/k15_no_init_and_init'] = kf("    int u;\n    int x = 4;\n    int w;\n")
C['K/k16_static_fn'] = "package p;\n  function int f;\n    input int a;\n    static int x = 1;\n    f = a + x;\n  endfunction\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
C['K/k17_byte_bit'] = kf("    byte b = 8'd3;\n    bit [1:0] bb = 2'b10;\n")
C['K/k18_call_init'] = "package p;\n  function automatic int g(int z); return z; endfunction\n  function automatic int f;\n    input int a;\n    int x = g(a);\n    f = x;\n  endfunction\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
# ---- T: subroutine shapes
C['T/t01_task_in_out'] = "package p;\n  task automatic t;\n    input int a;\n    output int b;\n    int k = a;\n    b = k;\n  endtask\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
C['T/t02_fn_output_port'] = "package p;\n  function automatic void f;\n    input int a;\n    output int b;\n    int k = a;\n    b = k;\n  endfunction\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
C['T/t03_task_empty_body'] = "package p;\n  task automatic t;\n    input int a;\n    int k = a;\n  endtask\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
C['T/t04_fn_noport_parenless'] = "package p;\n  function automatic int f;\n    int k = 3;\n    int j = k;\n    return j;\n  endfunction\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
C['T/t05_fn_inout'] = "package p;\n  function automatic void f;\n    inout int a;\n    int k = a;\n    a = k + 1;\n  endfunction\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
C['T/t06_fn_portlist'] = "package p;\n  function automatic int f(int a);\n    int k = a;\n    return k;\n  endfunction\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
C['T/t07_task_noport_init'] = "package p;\n  task automatic t;\n    int k = 3;\n    #1 k = 4;\n  endtask\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
C['T/t08_fn_body_begin'] = "package p;\n  function automatic int f;\n    input int a;\n    int k = a;\n    begin\n      k = k + 1;\n    end\n    return k;\n  endfunction\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
C['T/t09_fn_body_for'] = "package p;\n  function automatic int f;\n    input int a;\n    int k = a;\n    for (int i = 0; i < 2; i++) k++;\n  endfunction\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
# ---- C: controls (classes)
C['C/c01_inclass_bodyport'] = "package p;\n  class c;\n    function void f;\n      input int a;\n      int k = a;\n      if (k) k = 2;\n    endfunction\n  endclass\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
C['C/c02_extern_portlist'] = "package p;\n  class c;\n    extern function void f(int a);\n  endclass\n  function void c::f(int a);\n    int k = a;\n    if (k) k = 2;\n  endfunction\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
C['C/c03_extern_task_bodyport'] = "package p;\n  class c;\n    extern task t;\n  endclass\n  task c::t;\n    input int a;\n    int k = a;\n    #1 k = 2;\n  endtask\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
C['C/c04_subclass_in_q'] = "package p;\n  class c;\n    extern virtual function void f;\n  endclass\n  function void c::f;\n    static bit first = 1;\n    if (first) first = 0;\n  endfunction\nendpackage\npackage q;\n  import p::*;\n  class d extends c;\n    extern virtual function void f;\n  endclass\n  function void d::f;\n    int k = 5;\n    if (k) k = 1;\n  endfunction\nendpackage\npackage r;\n  import q::*;\nendpackage\nmodule top; endmodule\n"
C['C/c05_param_class'] = "package p;\n  class c #(int W = 2);\n    extern function void f;\n  endclass\n  function void c::f;\n    int k = W;\n    if (k) k = 1;\n  endfunction\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
C['C/c06_extern_chain2'] = "package p;\n  class c;\n    extern function void f;\n  endclass\n  function void c::f;\n    static bit first = 1;\n    int k = 2;\n    if (first) k = 3;\n  endfunction\nendpackage\npackage q;\n  import p::*;\n  export p::*;\nendpackage\npackage r;\n  import q::*;\nendpackage\nmodule top; endmodule\n"
C['C/c07_extern_several'] = "package p;\n  class c;\n    extern function void f;\n  endclass\n  function void c::f;\n    int x = 1, y = x;\n    string s = \"a\";\n    if (y) x = 3;\n  endfunction\nendpackage\npackage q;\n  import p::*;\nendpackage\nmodule top; endmodule\n"
C['C/c08_extern_module_import'] = "package p;\n  class c;\n    extern function void f;\n  endclass\n  function void c::f;\n    static bit first = 1;\n    if (first) first = 0;\n  endfunction\nendpackage\nmodule top;\n  import p::*;\n  initial begin c o = new; o.f(); end\nendmodule\n"
for k, v in C.items():
    d = os.path.join(root, k); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(v)
    open(os.path.join(d, 'LAW'), 'w').write('tfItemInitLhsImportCopy507\n')
print(len(C))
