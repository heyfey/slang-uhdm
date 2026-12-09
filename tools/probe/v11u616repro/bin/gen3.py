#!/usr/bin/env python3
# gen3.py <outroot>: cells D (keyword target as an array element, signing), F (names, shadowing, mixed forms), c19
import os, sys
root = sys.argv[1]
def w(p, b):
    os.makedirs(os.path.join(root, p), exist_ok=True)
    if 'module top' not in b: b += 'module top;\nendmodule\n'
    open(os.path.join(root, p, 'dut.sv'), 'w').write(b)
D = {'d01_int_signed_q': ('int signed', '[$]'), 'd02_time_unsigned_dyn': ('time unsigned', '[]'),
     'd03_integer_signed_fixed': ('integer signed', '[2]'), 'd04_int_unsigned_q': ('int unsigned', '[$]'),
     'd05_byte_signed_assoc': ('byte signed', '[int]'), 'd06_string_q': ('string', '[$]'), 'd07_real_dyn': ('real', '[]')}
for n, (t, d) in D.items():
    w('A/' + n, f'class C;\n  typedef {t} T;\nendclass\nclass U;\n  C::T x{d};\nendclass\n')
w('A/c19_dec_bound', "class C;\n  typedef logic [3'd7:0] T;\nendclass\nclass U;\n  C::T x;\nendclass\n")
F = {
 'f01_user_shadow_T': 'class C;\n  typedef int T;\nendclass\nclass U;\n  typedef bit T;\n  C::T x;\n  T y;\nendclass\n',
 'f02_base_owner_shadow': 'class C;\n  typedef int T;\nendclass\nclass U extends C;\n  typedef byte T;\n  C::T x;\n  T y;\nendclass\n',
 'f03_td_of_other_cls_td': 'class D;\n  typedef struct packed {logic a;} S;\nendclass\nclass C;\n  typedef D::S T;\nendclass\nclass U;\n  C::T x;\nendclass\n',
 'f04_two_typedefs_mixed': 'class C;\n  typedef int T;\n  typedef enum bit [1:0] {A0, B0} E;\n  typedef logic [3:0] L;\nendclass\nclass U;\n  C::T x;\n  C::E e;\n  C::L l;\n  C::E ea[$];\nendclass\n',
 'f05_same_name_cls_and_td': 'class C;\n  typedef int C_t;\nendclass\nclass C_t;\n  C::C_t x;\nendclass\n',
 'f06_user_instantiated': 'class C;\n  typedef int T;\nendclass\nclass U;\n  C::T x;\nendclass\nmodule top;\n  U u = new;\n  initial u.x = 1;\nendmodule\n',
 'f08_enum_init_member': 'class C;\n  typedef enum bit [1:0] {A0, B0} T;\nendclass\nclass U;\n  C::T x = C::B0;\nendclass\n',
 'f09_param_value_bound': 'class C;\n  localparam int W = 4;\n  typedef logic [W-1:0] T;\nendclass\nclass U;\n  C::T x;\nendclass\n',
 'f10_virtual_user': 'class C;\n  typedef int T;\nendclass\nvirtual class U;\n  C::T x;\n  pure virtual function void f();\nendclass\n',
}
for n, b in F.items():
    w('F/' + n, b)
