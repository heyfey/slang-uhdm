#!/usr/bin/env python3
# genS.py <dir>: select writes whose right side is a call to an enum-case callee (pureSub false).
import os,sys
D=sys.argv[1]
H='''package pk;
  typedef enum logic [2:0] {F32, F64, F16, F8, F16A} fp_format_e;
  typedef struct packed { logic [3:0] m; logic [3:0] n; } c_t;
  function automatic logic [3:0] gw(int unsigned k);
    case (fp_format_e'(k))
      F32: return 4'd1; F64: return 4'd2; F16: return 4'd4;
      F8: return 4'd9; default: return 4'd6;
    endcase
  endfunction
  function automatic int unsigned gi(int unsigned k);
    case (fp_format_e'(k))
      F32: return 32; F64: return 64; F16: return 16;
      F8: return 8; default: return 0;
    endcase
  endfunction
'''
cells={
'sv_part': ("logic [7:0] s;", "s = '0;\n    s[7:4] = gw(k);\n    s[3:0] = gw(k + 1);", "logic [7:0]"),
'sv_part_asc': ("logic [0:7] s;", "s = '0;\n    s[0:3] = gw(k);\n    s[4:7] = gw(k + 1);", "logic [7:0]"),
'sv_ipart_desc': ("logic [7:0] s;", "s = '0;\n    s[7 -: 4] = gw(k);\n    s[3 -: 4] = gw(k + 1);", "logic [7:0]"),
'sv_ipart_asc': ("logic [7:0] s;", "s = '0;\n    s[4 +: 4] = gw(k);\n    s[0 +: 4] = gw(k + 1);", "logic [7:0]"),
'sv_bit_loop': ("logic [7:0] s;", "s = '0;\n    for (int i = 0; i < 8; i++) s[i] = gi(i) > 16;", "logic [7:0]"),
'sv_bit_loop_asc': ("logic [0:7] s;", "s = '0;\n    for (int i = 0; i < 8; i++) s[i] = gi(i) > 16;", "logic [7:0]"),
'sv_wide': ("logic [7:0] s;", "s = '0;\n    s[3:0] = gi(k);\n    s[7:4] = gw(k);", "logic [7:0]"),
'sv_2d': ("logic [1:0][3:0] s;", "s = '0;\n    s[1] = gw(k);\n    s[0] = gw(k + 1);", "logic [7:0]"),
'sv_unpacked': ("logic [3:0] a [2];", "a[0] = '0;\n    a[1] = '0;\n    a[1] = gw(k);\n    a[0] = gw(k + 1);\n    return {a[1], a[0]};", "logic [7:0]"),
'sv_member': ("c_t c;", "c = '0;\n    c.m = gw(k);\n    c.n = gw(k + 1);", "pk::c_t"),
'sv_member_bit': ("c_t c;", "c = '0;\n    for (int i = 0; i < 4; i++) c.m[i] = gi(i) > 16;", "pk::c_t"),
'sv_unvalued': ("logic [7:0] s;\n    automatic int unsigned u;", "s = '0;\n    s[3:0] = gw(u);\n    s[7:4] = gw(k);", "logic [7:0]"),
'sv_if': ("logic [7:0] s;", "s = '0;\n    for (int i = 0; i < 2; i++) if (i > 0) s[4*i +: 4] = gw(k + i);", "logic [7:0]"),
'sv_while': ("logic [7:0] s;\n    automatic int i;", "s = '0;\n    i = 0;\n    while (i < 2) begin\n      s[4*i +: 4] = gw(k + i);\n      i++;\n    end", "logic [7:0]"),
'sv_signed': ("logic signed [7:0] s;", "s = -8'sd3;\n    s[3:0] = gw(k);", "logic [7:0]"),
'sv_expr': ("logic [7:0] s;", "s = '0;\n    s[3:0] = gw(k) + gw(k + 1);\n    s[7:4] = ~gw(k);", "logic [7:0]"),
'sv_nested': ("logic [7:0] s;", "s = '0;\n    s[3:0] = gw(gi(k) > 16 ? 1 : 2);", "logic [7:0]"),
}
for n,(decl,body,rt) in cells.items():
    os.makedirs(f"{D}/{n}",exist_ok=True)
    ret = '' if 'return' in body else "\n    return " + ('c' if 'c_t c' in decl else 's') + ";"
    lt = 'pk::c_t' if rt=='pk::c_t' else 'logic [7:0]'
    src=H+f"  function automatic {'c_t' if rt=='pk::c_t' else 'logic [7:0]'} f(int unsigned k);\n    automatic {decl}\n    {body}{ret}\n  endfunction\nendpackage\n"
    src+=f"module top (output {lt} o);\n  localparam {lt} A = pk::f(1);\n  assign o = A;\nendmodule\n"
    open(f"{D}/{n}/dut.sv","w").write(src)
