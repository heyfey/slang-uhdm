// r11u506 D/d01: size cast by a member of a struct parameter, cont assign
// The grid and its README: tools/probe/r11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
module dut #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (input logic [15:0] a, output logic [15:0] o);
  assign o = Cfg.XLEN'(a);
endmodule
