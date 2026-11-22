// v11u506 VD/d04_gencase: attack grid of pass 506 (d04_gencase).
// The grid and its README: tools/probe/v11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
module dut #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (input logic clk, input logic [15:0] a, output logic [15:0] o);
  case (Cfg.XLEN) 8: begin : g assign o = Cfg.XLEN'(a); end default: begin : h assign o = a; end endcase
endmodule
