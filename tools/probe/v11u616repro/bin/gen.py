#!/usr/bin/env python3
# gen.py <outroot>: the held-out grid of v11u616 (set A: target forms; set B: placement x target)
import os, sys
root = sys.argv[1]

def w(grid, name, text):
    d = os.path.join(root, grid, name)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(text.strip() + '\n')

A = {
 'a01_int': 'int',
 'a02_logic8': 'logic [7:0]',
 'a03_bit': 'bit',
 'a04_string': 'string',
 'a05_real': 'real',
 'a06_enum_bit2': 'enum bit [1:0] {A0, B0}',
 'a07_enum_nobase': 'enum {A0, B0}',
 'a08_struct': 'struct packed {logic a; logic b;}',
 'a10_byte_uns': 'byte unsigned',
 'a11_longint': 'longint',
 'a12_time': 'time',
 'a13_integer': 'integer',
 'a14_logic_signed': 'logic signed [3:0]',
 'a15_int_uns': 'int unsigned',
 'a16_union': 'union packed {logic [1:0] a; bit [1:0] b;}',
 'a18_logic_asc': 'logic [0:7]',
 'a19_reg4': 'reg [3:0]',
 'a20_bit_2d': 'bit [1:0][3:0]',
 'a21_logic_hexbound': "logic [4'h7:0]",
 'a22_logic_sizedbound': "logic [32'd7:0]",
 'a23_enum_int': 'enum int {A0, B0}',
 'a24_enum_logic4_vals': "enum logic [3:0] {A0 = 4'h1, B0 = 4'hA}",
 'a25_enum_nobase_vals': 'enum {A0 = 3, B0 = 7}',
 'a26_shortint': 'shortint',
 'a29_int_signed': 'int signed',
 'a30_logic': 'logic',
 'a31_bit_uns8': 'bit unsigned [7:0]',
 'a32_enum_bit_scalar': 'enum bit {A0, B0}',
 'a33_enum_byte': 'enum byte {A0, B0}',
}
for n, t in A.items():
    w('A', n, f'''
class C;
  typedef {t} T;
endclass
class U;
  C::T x;
endclass
module top;
endmodule
''')
# a09: a typedef naming a CLASS (rank 24)
w('A', 'a09_class_handle', '''
class D;
  int k;
endclass
class C;
  typedef D T;
endclass
class U;
  C::T x;
endclass
module top;
endmodule
''')
w('A', 'a17_td_of_td', '''
class C;
  typedef int I;
  typedef I T;
endclass
class U;
  C::T x;
endclass
module top;
endmodule
''')
w('A', 'a27_param_class_handle', '''
class D #(int W = 1);
  logic [W-1:0] k;
endclass
class C;
  typedef D#(4) T;
endclass
class U;
  C::T x;
endclass
module top;
endmodule
''')
w('A', 'a28_class_handle_fwd', '''
typedef class D;
class C;
  typedef D T;
endclass
class U;
  C::T x;
endclass
class D;
  int k;
endclass
module top;
endmodule
''')

TG = {'i': 'int', 'e': 'enum bit [1:0] {A0, B0}', 's': 'struct packed {logic a; logic b;}', 'h': 'D'}
DCL = 'class D;\n  int k;\nendclass\n'
def pre(k):
    return DCL if k == 'h' else ''
INIT = {'i': '3', 'e': 'C::A0', 's': "'0", 'h': 'null'}
for k, t in TG.items():
    P = pre(k)
    def own(name='C', extra=''):
        return f'class {name};\n  typedef {t} T;\n{extra}endclass\n'
    cells = {
     'b01_two_declarators': P + own() + 'class U;\n  C::T x, y;\nendclass\n',
     'b02_two_decls': P + own() + 'class U;\n  C::T x;\n  C::T y;\nendclass\n',
     'b03_two_users': P + own() + 'class U;\n  C::T x;\nendclass\nclass V;\n  C::T z;\nendclass\n',
     'b04_static': P + own() + 'class U;\n  static C::T x;\nendclass\n',
     'b05_rand': P + own() + 'class U;\n  rand C::T x;\nendclass\n',
     'b06_init': P + own() + f'class U;\n  C::T x = {INIT[k]};\nendclass\n',
     'b07_queue': P + own() + 'class U;\n  C::T x[$];\nendclass\n',
     'b08_dyn': P + own() + 'class U;\n  C::T x[];\nendclass\n',
     'b09_assoc': P + own() + 'class U;\n  C::T x[int];\nendclass\n',
     'b10_fixed': P + own() + 'class U;\n  C::T x[2];\nendclass\n',
     'b12_param_user': P + own() + 'class U #(int N = 2);\n  C::T x;\nendclass\n',
     'b13_user_extends_owner': P + own() + 'class U extends C;\n  C::T x;\nendclass\n',
     'b13u_user_extends_owner_unq': P + own() + 'class U extends C;\n  T x;\nendclass\n',
     'b14_three_seg_nested': P + f'class O;\n  class C;\n    typedef {t} T;\n  endclass\nendclass\n' + 'class U;\n  O::C::T x;\nendclass\n',
     'b15_owner_nested_in_user': P + f'class U;\n  class C;\n    typedef {t} T;\n  endclass\n  C::T x;\nendclass\n',
     'b16_pkg_both': 'package P;\n' + P + own() + 'class U;\n  C::T x;\nendclass\nendpackage\n',
     'b17_pkg_import_wild': 'package P;\n' + P + own() + 'endpackage\npackage Q;\nimport P::*;\nclass U;\n  C::T x;\nendclass\nendpackage\n',
     'b18_pkg_import_name': 'package P;\n' + P + own() + 'endpackage\npackage Q;\nimport P::C;\nclass U;\n  C::T x;\nendclass\nendpackage\n',
     'b19_pkg_qual_three': 'package P;\n' + P + own() + 'endpackage\nclass U;\n  P::C::T x;\nendclass\n',
     'b20_user_in_module': P + own() + 'module top;\n  class U;\n    C::T x;\n  endclass\nendmodule\n',
     'b21_both_in_module': 'module top;\n' + P + own() + '  class U;\n    C::T x;\n  endclass\nendmodule\n',
     'b22_fwd_owner_after': P + 'typedef class C;\nclass U;\n  C::T x;\nendclass\n' + own(),
     'b24_const': P + own() + f'class U;\n  const C::T x = {INIT[k]};\nendclass\n',
     'b25_in_interface': 'interface top;\n' + P + own() + 'class U;\n  C::T x;\nendclass\nendinterface\n',
     'b26_two_deep_extends': P + own() + 'class M extends C;\nendclass\nclass U extends M;\n  C::T x;\nendclass\n',
     'b27_static_queue': P + own() + 'class U;\n  static C::T x[$];\nendclass\n',
     'b29_prop_and_local': P + own() + 'class U;\n  C::T x;\n  function void f();\n    C::T y;\n  endfunction\nendclass\n',
     'b30_owner_has_prop': P + own(extra='  T o;\n') + 'class U;\n  C::T x;\nendclass\n',
     'b31_owner_pkg_user_unit_import': 'package P;\n' + P + own() + 'endpackage\nimport P::*;\nclass U;\n  C::T x;\nendclass\n',
     'b32_unit_owner_pkg_user': P + own() + 'package Q;\nclass U;\n  C::T x;\nendclass\nendpackage\n',
     'b33_local_qual': P + own() + 'class U;\n  local C::T x;\n  protected C::T y;\nendclass\n',
     'b34_owner_param': P + f'class C #(int W = 1);\n  typedef {t} T;\nendclass\n' + 'class U;\n  C#()::T x;\nendclass\n',
     'b35_user_order_before_owner_in_pkg': 'package P;\n' + P + 'typedef class C;\nclass U;\n  C::T x;\nendclass\n' + own() + 'endpackage\n',
     'b36_two_owners_same_T': P + own() + own('C2') + 'class U;\n  C::T x;\n  C2::T y;\nendclass\n',
     'b37_nested_owner_from_sibling': P + f'class O;\n  class C;\n    typedef {t} T;\n  endclass\n  class U;\n    C::T x;\n  endclass\nendclass\n',
    }
    for n, body in cells.items():
        top = '' if ('module top' in body or 'interface top' in body) else 'module top;\nendmodule\n'
        w('B', f'{n}_{k}', body + top)
