import os, sys
root = sys.argv[1]
P = "package p;\n  function int f(int a); $display(a); return a; endfunction\n  function int f2(int a, int b); $display(a); return a; endfunction\nendpackage\n"
def cell(props="    int v;\n", ret="f(v)", base="", imports=("s",), qimp="  import p::*;\n", extra_pkg="", pre=""):
    q = f"""package q;
{qimp}{base}  class C{(' extends ' + 'BB') if base else ''};
{props}    extern function int g();
  endclass
  function int C::g(); return {ret}; endfunction
endpackage
"""
    imps = ""
    for i, s in enumerate(imports):
        imps += f"""package {s};
  import q::*;
  class D{i};
    C c;
    function int h(); c = new; return c.g(); endfunction
  endclass
endpackage
"""
    top = "module top;\n" + "".join(f"  import {s}::*;\n" for s in imports) + "".join(f"  D{i} d{i};\n" for i in range(len(imports))) + \
          "  initial begin\n" + "".join(f"    d{i} = new; $display(d{i}.h());\n" for i in range(len(imports))) + "  end\nendmodule\n"
    return pre + P + extra_pkg + q + imps + top
cells = {}
cells["c01_plain"] = cell()
cells["c02_two_importers"] = cell(imports=("s", "t"))
cells["c03_static"] = cell(props="    static int v;\n")
cells["c04_const"] = cell(props="    const int v = 3;\n")
cells["c05_local"] = cell(props="    local int v;\n")
cells["c06_protected"] = cell(props="    protected int v;\n")
cells["c07_this"] = cell(ret="f(this.v)")
cells["c08_unary_neg"] = cell(ret="f(-v)")
cells["c09_binary"] = cell(ret="f(v + 1)")
cells["c10_cond"] = cell(ret="f(v > 0 ? v : 0)")
cells["c11_two_calls_add"] = cell(ret="f(v) + f(v)")
cells["c12_call_plus_lit"] = cell(ret="f(v) + 1")
cells["c13_unary_of_call"] = cell(ret="-f(v)")
cells["c14_two_formals"] = cell(ret="f2(v, 1)")
cells["c15_qualified"] = cell(ret="p::f(v)")
cells["c16_other_pkg_callee"] = cell(ret="p2::g2(v)", extra_pkg="package p2;\n  function int g2(int a); $display(a); return a; endfunction\nendpackage\n", qimp="  import p::*;\n")
cells["c17_inherited"] = cell(props="    int w;\n", ret="f(u)", base="  class BB;\n    int u;\n  endclass\n")
cells["c18_byte_prop"] = cell(props="    byte v;\n")
cells["c19_logic8_prop"] = cell(props="    logic [7:0] v;\n")
cells["c20_two_props"] = cell(props="    int v;\n    int w;\n", ret="f(w)")
cells["c21_chain"] = P + """package q;
  import p::*;
  class C;
    int v;
    extern function int g();
  endclass
  function int C::g(); return f(v); endfunction
endpackage
package s;
  import q::*;
  class D0;
    C c;
    function int h(); c = new; return c.g(); endfunction
  endclass
endpackage
package t;
  import s::*;
  import q::*;
  class E;
    D0 d;
    function int k(); d = new; return d.h(); endfunction
  endclass
endpackage
module top;
  import t::*;
  E e;
  initial begin e = new; $display(e.k()); end
endmodule
"""
cells["c22_importer_imports_p_too"] = cell(imports=("s",)).replace("package s;\n  import q::*;", "package s;\n  import p::*;\n  import q::*;")
cells["c23_explicit_import"] = cell().replace("package s;\n  import q::*;", "package s;\n  import q::C;")
cells["c24_task_display"] = cell(ret="f(v)").replace("$display(a); return a;", "return a;", 1)
cells["c25_local_formal_mix"] = P + """package q;
  import p::*;
  class C;
    int v;
    extern function int k(int x);
  endclass
  function int C::k(int x); return f(x) + f(v); endfunction
endpackage
package s;
  import q::*;
  class D0;
    C c;
    function int h(); c = new; return c.k(1); endfunction
  endclass
endpackage
module top;
  import s::*;
  D0 d0;
  initial begin d0 = new; $display(d0.h()); end
endmodule
"""
cells["c26_no_importer_ctrl"] = P + """package q;
  import p::*;
  class C;
    int v;
    extern function int g();
  endclass
  function int C::g(); return f(v); endfunction
endpackage
module top;
  import q::*;
  C c;
  initial begin c = new; $display(c.g()); end
endmodule
"""
cells["c27_module_importer"] = P + """package q;
  import p::*;
  class C;
    int v;
    extern function int g();
  endclass
  function int C::g(); return f(v); endfunction
endpackage
module top;
  import q::*;
  import p::*;
  C c;
  initial begin c = new; $display(c.g() + f(2)); end
endmodule
"""
cells["c28_inline_method_ctrl"] = cell().replace("    extern function int g();\n  endclass\n  function int C::g(); return f(v); endfunction\n", "    function int g(); return f(v); endfunction\n  endclass\n")
for n, s in cells.items():
    os.makedirs(f"{root}/{n}", exist_ok=True)
    open(f"{root}/{n}/dut.sv", "w").write(s)
print(len(cells))
