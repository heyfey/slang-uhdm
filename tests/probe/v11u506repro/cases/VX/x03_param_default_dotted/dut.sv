// v11u506 VX/x03_param_default_dotted: attack grid of pass 506 (dotted cast in a parameter default).
// The grid and its README: tools/probe/v11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
module dut #(parameter cp::cfg_t Cfg = cp::DefaultCfg, parameter logic [15:0] K = Cfg.XLEN'(16'hffff)) (output logic [15:0] o);
  assign o = K;
endmodule
