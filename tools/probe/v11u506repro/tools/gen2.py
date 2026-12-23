import os, sys
OUT=sys.argv[1]; C={}
def m(n,d,b): C[n]=(d,b.strip('\n')+'\n')
CP='''package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
'''
m('VX/x01_iface_port_fold','interface-port dotted cast of a literal','''interface ifc #(parameter int W = 8);
  logic [15:0] d;
endinterface
module m (ifc bus, output logic [15:0] o);
  assign o = bus.W'(16'h1ff);
endmodule
module dut (output logic [15:0] o);
  ifc #(.W(4)) u ();
  m mm (.bus(u), .o(o));
endmodule''')
m('VX/x02_gen_struct_lp','dotted cast by a generate-local struct localparam',CP+'''module dut (input logic [15:0] a, output logic [15:0] o);
  if (1) begin : g
    localparam cp::cfg_t L = '{XLEN: 32'd5, VLEN: 32'd3};
    assign o = L.XLEN'(a);
  end
endmodule''')
m('VX/x03_param_default_dotted','dotted cast in a parameter default',CP+'''module dut #(parameter cp::cfg_t Cfg = cp::DefaultCfg, parameter logic [15:0] K = Cfg.XLEN'(16'hffff)) (output logic [15:0] o);
  assign o = K;
endmodule''')
m('VX/x04_enum_param','size cast by an enum-typed parameter','''typedef enum int {E4 = 4, E8 = 8} e_t;
module dut #(parameter e_t W = E8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule''')
m('VX/x05_unit_import_pkg_fn','package function, other package imported at file scope','''package p;
  parameter int W = 8;
endpackage
import p::*;
package q;
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  assign o = q::f(a);
endmodule''')
m('VX/x06_iface_comp_lp','interface computed localparam in always','''interface ifc #(parameter int A = 3) (input logic [15:0] a);
  localparam int W = A + 4;
  logic [15:0] d;
  always_comb d = W'(a);
endinterface
module dut (input logic [15:0] a, output logic [15:0] o);
  ifc u (.a(a));
  assign o = u.d;
endmodule''')
m('VX/x07_logic4_value','param of type logic [3:0] valued 4hF','''module dut #(parameter logic [3:0] W = 4'hf) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule''')
m('VX/x08_pkg_cast_in_module_by_pkg','module cast of package param via pkg import, also in package param','''package p;
  parameter int W = 4;
  parameter logic [7:0] K = W'(8'hff) + 1;
endpackage
module dut import p::*; (input logic [15:0] a, output logic [15:0] o, output logic [7:0] k);
  assign o = W'(a);
  assign k = K;
endmodule''')
m('VX/x09_dotted_in_task','dotted cast in a task',CP+'''module dut #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (input logic [15:0] a, output logic [15:0] o);
  task automatic t(output logic [15:0] r); r = Cfg.XLEN'(a); endtask
  always_comb t(o);
endmodule''')
m('VX/x10_mask_dotted_wide','dotted fold wider than dst',CP+'''module dut #(parameter cp::cfg_t Cfg = '{XLEN: 32'd40, VLEN: 32'd4}) (output logic [15:0] o);
  assign o = Cfg.XLEN'(16'hffff);
endmodule''')
m('VX/x11_bare_name_operand_wide','W prime V with V wider than W','''module dut #(parameter int W = 12, parameter logic [15:0] V = 16'hffff) (output logic [15:0] o);
  assign o = W'(V);
endmodule''')
m('VX/x12_two_modules_same_param_name','two modules with W of different value','''module a1 #(parameter int W = 4) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o, output logic [15:0] p);
  assign o = W'(a);
  a1 u (.a(a), .o(p));
endmodule''')
for k,(d,b) in C.items():
    p=os.path.join(OUT,k); os.makedirs(p,exist_ok=True)
    open(os.path.join(p,'dut.sv'),'w').write(f'// v11u506 {k}: attack grid of pass 506 ({d}).\n// The grid and its README: tools/probe/v11u506repro/README.md.\n'+b)
print(len(C))
