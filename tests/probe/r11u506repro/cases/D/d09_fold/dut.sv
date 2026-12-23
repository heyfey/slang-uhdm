// r11u506 D/d09: struct-member size cast of a literal, folded in a cont assign
// The grid and its README: tools/probe/r11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
module dut #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (output logic [15:0] o);
  assign o = Cfg.XLEN'(16'h1ff);
endmodule
