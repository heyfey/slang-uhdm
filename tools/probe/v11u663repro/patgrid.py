#!/usr/bin/env python3
import sys, os
out=sys.argv[1]
B=dict(formal="bit [7:0]", st="logic [3:0] a; logic [3:0] b;", pat="'{a: 4'h3, b: 4'hC}", act="pk::SV", extra_pkg="", imp="", mod_extra="", inst="once")
V={
 'base':{},
 'f_2d':dict(formal="bit [1:0][3:0]"),
 'f_td':dict(formal="b8_t"),
 'f_sgn':dict(formal="bit signed [7:0]"),
 'f_asc':dict(formal="bit [0:7]"),
 'f_untyped':dict(formal=""),
 'f_bit1':dict(formal="bit"),
 'f_wide':dict(formal="bit [11:0]"),
 's_three':dict(st="logic [3:0] a; logic [1:0] b; logic [1:0] c;", pat="'{a: 4'h3, b: 2'b01, c: 2'b10}"),
 's_enum':dict(st="e_t a; logic [5:0] b;", pat="'{a: E1, b: 6'h2A}"),
 's_narrow':dict(st="logic [2:0] a; logic [2:0] b;", pat="'{a: 3'h3, b: 3'h5}"),
 's_bitmem':dict(st="bit [3:0] a; bit [3:0] b;"),
 'k_reord':dict(pat="'{b: 4'hC, a: 4'h3}"),
 'k_default':dict(pat="'{default: 4'h7}"),
 'k_mixdef':dict(pat="'{a: 4'h3, default: 4'h7}"),
 'v_unsz':dict(pat="'{a: 'h3, b: 'hC}"),
 'v_dec':dict(pat="'{a: 3, b: 12}"),
 'v_fill':dict(pat="'{a: '1, b: '0}"),
 'v_bin':dict(pat="'{a: 4'b0011, b: 4'b1100}"),
 'v_xz':dict(pat="'{a: 4'b0x1z, b: 4'hC}"),
 'v_cast':dict(pat="'{a: 4'(3), b: 4'(12)}"),
 'v_sgndec':dict(pat="'{a: 4'sd3, b: 4'hC}"),
 'v_str':dict(pat="'{a: \"\", b: 4'hC}"),
 'v_concat':dict(pat="'{a: {2'b00, 2'b11}, b: 4'hC}"),
 'v_repl':dict(pat="'{a: {2{2'b01}}, b: 4'hC}"),
 'v_sysf':dict(pat="'{a: $bits(logic [2:0]), b: 4'hC}"),
 'v_lparam':dict(pat="'{a: LP, b: 4'hC}"),
 'a_bare':dict(act="SV", imp="import pk::*; "),
 'a_qualimp':dict(act="pk::SV", imp="import pk::*; "),
 'a_modlp':dict(act="MLP", mod_extra="  localparam pk::s_t MLP = '{a: 4'h3, b: 4'hC};\n"),
 'a_parent':dict(act="PP"),
 'a_member':dict(act="pk::SW.x"),
 'a_idx':dict(act="pk::SA[1]"),
 'i_twice':dict(inst="twice"),
 'i_gen3':dict(inst="gen3"),
 'i_genif':dict(inst="genif"),
 'i_pos':dict(inst="pos"),
 'x_asc_reord_bare':dict(formal="bit [0:7]", pat="'{b: 4'hC, a: 4'h3}", act="SV", imp="import pk::*; "),
 'x_2d_default_gen3':dict(formal="bit [1:0][3:0]", pat="'{default: 4'h7}", inst="gen3"),
}
for k,v in V.items():
    c=dict(B); c.update(v)
    d=os.path.join(out,f"r_{k}"); os.makedirs(d,exist_ok=True)
    pkg=f"""package pk;
  typedef enum logic [1:0] {{E0, E1, E2}} e_t;
  localparam logic [3:0] LP = 4'h5;
  typedef struct packed {{ {c['st']} }} s_t;
  parameter s_t SV = {c['pat']};
  typedef struct packed {{ s_t x; logic [3:0] y; }} w_t;
  parameter w_t SW = '{{x: '{{a: 4'h3, b: 4'hC}}, y: 4'h1}};
  parameter s_t SA [2] = '{{'{{a: 4'h1, b: 4'h2}}, '{{a: 4'h3, b: 4'hC}}}};
  typedef bit [7:0] b8_t;
endpackage
"""
    f=c['formal']; fdecl=f"parameter {f} R = '0" if f else "parameter R = '0"
    ow = "[7:0]"
    sub=f"""module ch #({fdecl}) (output logic {ow} q);
  assign q = R;
endmodule
"""
    a=c['act']; ov=f"#(.R({a}))" if c['inst']!='pos' else f"#({a})"
    if c['inst'] in ('once','pos'): body=f"  ch {ov} c0 (.q(o));\n"
    elif c['inst']=='twice': body=f"  ch {ov} c0 (.q(o));\n  ch {ov} c1 (.q());\n"
    elif c['inst']=='gen3': body=f"  for (genvar j = 0; j < 3; j++) begin : gl\n    ch {ov} c0 (.q());\n  end\n  assign o = '0;\n"
    else: body=f"  if (1) begin : gi\n    ch {ov} c0 (.q(o));\n  end\n"
    top=f"""module dut {c['imp']}#(parameter pk::s_t PP = '{{a: 4'h3, b: 4'hC}}) (output logic [7:0] o);
{c['mod_extra']}{body}endmodule
"""
    open(os.path.join(d,'dut.sv'),'w').write(pkg+sub+top)
