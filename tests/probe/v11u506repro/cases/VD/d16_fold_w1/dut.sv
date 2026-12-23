// v11u506 VD/d16_fold_w1: attack grid of pass 506 (dotted fold width 1).
// The grid and its README: tools/probe/v11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; } cfg_t;
endpackage
module dut #(parameter cp::cfg_t Cfg = '{XLEN: 32'd1}) (output logic [15:0] o);
  assign o = Cfg.XLEN'(16'h3);
endmodule
