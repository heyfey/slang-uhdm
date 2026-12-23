// v11u506 VX/x10_mask_dotted_wide: attack grid of pass 506 (dotted fold wider than dst).
// The grid and its README: tools/probe/v11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
module dut #(parameter cp::cfg_t Cfg = '{XLEN: 32'd40, VLEN: 32'd4}) (output logic [15:0] o);
  assign o = Cfg.XLEN'(16'hffff);
endmodule
