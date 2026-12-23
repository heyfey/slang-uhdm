#!/usr/bin/env python3
"""gen_roots.py <out> — law 1 roots crossed with two readers (for-stop, if)."""
import os, sys
out = sys.argv[1]

BODY = {
    'fs': """    int r;
    r = 0;
    for (int i = 0; i < N; i++) r = r + x;
    return r;""",
    'if': """    int r;
    if (N > 2) r = 5;
    else r = 7;
    return r;""",
}

def fn(rd, name='f'):
    return f"""  function automatic int {name}(int x);
{BODY[rd]}
  endfunction
"""

# each root: (sub-module body text using f(2), top text)
ROOTS = {
    'r01_lp_typed': ("  localparam int Q = f(2);\n  logic [Q:0] o;\n", None),
    'r02_port_default': None,  # special
    'r03_override_actual': None,  # special
    'r04_net_range': ("  wire [f(2):0] w;\n  assign w = '0;\n", None),
    'r05_var_range': ("  logic [f(2):0] v;\n", None),
    'r06_port_range': None,  # special
    'r07_typedef_range': ("  typedef logic [f(2):0] t_t;\n  t_t v;\n", None),
    'r08_struct_member': ("  typedef struct packed { logic [f(2):0] a; logic b; } s_t;\n  s_t v;\n", None),
    'r09_genif': ("  if (f(2) > 3) begin : g1\n    logic a;\n  end else begin : g2\n    logic b;\n  end\n", None),
    'r10_genfor': ("  for (genvar g = 0; g < f(2); g++) begin : gl\n    logic a;\n  end\n", None),
    'r11_gencase': ("  case (f(2))\n    5: begin : c5 logic a; end\n    default: begin : cd logic b; end\n  endcase\n", None),
    'r12_enum_val': ("  typedef enum int { EA = f(2), EB } e_t;\n  e_t v;\n", None),
    'r13_clog2_param': ("  localparam int Q = $clog2(f(2));\n  logic [Q:0] o;\n", None),
    'r14_bits_param': ("  localparam int Q = $bits(logic [f(2):0]);\n  logic [Q:0] o;\n", None),
    'r15_genblk_lp': ("  if (1) begin : gb\n    localparam int Q = f(2);\n    logic [Q:0] o;\n  end\n", None),
    'r16_initial': ("  int y;\n  initial y = f(2);\n", None),
    'r17_always': ("  int y;\n  always_comb y = f(2);\n", None),
    'r18_untyped_lp': ("  localparam Q = f(2);\n  logic [Q:0] o;\n", None),
    'r19_op_lp': ("  localparam int Q = f(2) + 1;\n  logic [Q:0] o;\n", None),
    'r20_cont': ("  int y;\n  assign y = f(2);\n", None),
}

def write(name, text):
    d = os.path.join(out, name)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(text)

for rd in BODY:
    for rn, spec in ROOTS.items():
        for ov in ('ov', 'no'):
            top_inst = "m #(.N(4)) u();" if ov == 'ov' else "m u();"
            if rn == 'r02_port_default':
                text = f"""module m #(parameter int N = 3, parameter int Q = f(2)) ();
{fn(rd)}  logic [Q:0] o;
endmodule
module top;
  {top_inst}
endmodule
"""
            elif rn == 'r03_override_actual':
                # f lives in top; reads top's parameter N
                text = f"""module c #(parameter int Q = 1) ();
  logic [Q:0] o;
endmodule
module m #(parameter int N = 3) ();
{fn(rd)}  c #(.Q(f(2))) uc();
endmodule
module top;
  {top_inst}
endmodule
"""
            elif rn == 'r06_port_range':
                text = f"""module m #(parameter int N = 3) (input logic [f(2):0] a);
{fn(rd)}endmodule
module top;
  logic [15:0] s;
  {top_inst[:-3]}(.a(s));
endmodule
"""
            else:
                body = spec[0]
                text = f"""module m #(parameter int N = 3) ();
{fn(rd)}{body}endmodule
module top;
  {top_inst}
endmodule
"""
            write(f"R/{rd}_{rn}_{ov}", text)
