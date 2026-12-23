#!/usr/bin/env python3
"""gen583.py <leaves.tsv> <out dir> : one cell <out>/<name>/dut.sv per line
`<name> TAB <template> TAB <leaf>` (# comments).  Every template is one
source with the base's member value `<leaf>` the only thing that varies:

  P0   cases/H/n6c_pos (a package BASE and DER)
  P0W  P0 with two int parameters WW, WS declared before BASE
  M0   cases/H/h02_mod_one (a module's BASE port, DER read in the instance)
  PH   P0 with helper declarations in the package (parameters, enum, typedef,
       function, a second struct parameter)
  MH   M0 with the same helpers in a package the module imports
  PT:<type>  PH with the member `width` declared <type> (`real`: the struct
       unpacked); `u_t` and `e_t` are the helpers' typedef and enum
  PB   PH with the whole value of BASE given as <leaf> (pattern shapes)
  MB   MH with the whole value of BASE given as <leaf>
"""
import os, sys

HELP = """  typedef enum int unsigned {EA = 3, EB = 12} e_t;
  typedef int unsigned u_t;
  typedef logic [7:0] b8_t;
  localparam int PI = 12;
  localparam logic [7:0] PL = 8'd12;
  localparam int signed PS = -12;
  localparam e_t PE = EB;
  localparam real PR = 12.0;
  localparam logic [15:0] PV = 16'h0C0C;
  localparam u_t PU = 12;
  typedef struct packed { int unsigned a; int unsigned b; } ab_t;
  localparam ab_t PAB = '{a: 12, b: 3};
  function automatic int unsigned fn(int unsigned x); return x + 1; endfunction
"""

P0 = """package cfgpkg;
  typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
  localparam geom_t BASE = '{width: @LEAF@, depth: 9};
  localparam geom_t DER = '{width: BASE.width, depth: 4};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.depth;
endmodule
"""

P0W = """package cfgpkg;
  typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
  localparam int unsigned WW = 12;
  localparam int signed WS = -12;
  localparam geom_t BASE = '{width: @LEAF@, depth: 9};
  localparam geom_t DER = '{width: BASE.width, depth: 4};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.depth;
endmodule
"""

M0 = """typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
module child #(parameter geom_t BASE = '{width: @LEAF@, depth: 9})(output logic [31:0] o);
  localparam geom_t DER = '{width: BASE.width, depth: 4};
  assign o = DER.depth;
endmodule
module top(output logic [31:0] o, output logic [31:0] p);
  child  u1(.o(o));
  assign p = 0;
endmodule
"""

PH = """package cfgpkg;
""" + HELP + """  typedef struct @PK@ { @T@ width; int unsigned depth; } geom_t;
  localparam geom_t BASE = '{width: @LEAF@, depth: 9};
  localparam geom_t DER = '{width: BASE.width, depth: 4};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.depth;
endmodule
"""

PB = """package cfgpkg;
""" + HELP + """  typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
  localparam geom_t BASE = @LEAF@;
  localparam geom_t DER = '{width: BASE.width, depth: 4};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.depth;
endmodule
"""

MH = """package hp;
""" + HELP + """endpackage
typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
module child import hp::*; #(parameter geom_t BASE = '{width: @LEAF@, depth: 9})(output logic [31:0] o);
  localparam geom_t DER = '{width: BASE.width, depth: 4};
  assign o = DER.depth;
endmodule
module top(output logic [31:0] o, output logic [31:0] p);
  child  u1(.o(o));
  assign p = 0;
endmodule
"""


MB = MH.replace("BASE = '{width: @LEAF@, depth: 9}", "BASE = @LEAF@")


def src(tpl, leaf):
    if tpl == 'P0':
        t = P0
    elif tpl == 'P0W':
        t = P0W
    elif tpl == 'M0':
        t = M0
    elif tpl == 'MH':
        t = MH
    elif tpl == 'PB':
        t = PB
    elif tpl == 'MB':
        t = MB
    elif tpl == 'PH' or tpl.startswith('PT:'):
        ty = tpl[3:] if tpl.startswith('PT:') else 'int unsigned'
        t = PH.replace('@T@', ty).replace('@PK@', 'packed' if ty != 'real' else '')
    else:
        raise SystemExit('unknown template ' + tpl)
    return t.replace('@LEAF@', leaf)


if __name__ == '__main__':
    out = sys.argv[2]
    for ln in open(sys.argv[1]):
        ln = ln.rstrip('\n')
        if not ln.strip() or ln.startswith('#'):
            continue
        name, tpl, leaf = ln.split('\t', 2)
        d = os.path.join(out, name)
        os.makedirs(d, exist_ok=True)
        with open(os.path.join(d, 'dut.sv'), 'w') as f:
            f.write(src(tpl, leaf))
