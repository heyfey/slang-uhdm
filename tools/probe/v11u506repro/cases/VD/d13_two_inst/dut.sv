// v11u506 VD/d13_two_inst: attack grid of pass 506 (dotted two instances different override).
// The grid and its README: tools/probe/v11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
module sub #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (input logic [15:0] a, output logic [15:0] o);
  assign o = Cfg.XLEN'(a);
endmodule
module dut (input logic [15:0] a, output logic [15:0] o1, output logic [15:0] o2);
  sub #(.Cfg('{XLEN: 32'd4, VLEN: 32'd2})) u1 (.a(a), .o(o1));
  sub u2 (.a(a), .o(o2));
endmodule
