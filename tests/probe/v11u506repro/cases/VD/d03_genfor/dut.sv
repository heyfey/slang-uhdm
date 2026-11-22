// v11u506 VD/d03_genfor: attack grid of pass 506 (d03_genfor).
// The grid and its README: tools/probe/v11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
module dut #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (input logic clk, input logic [15:0] a, output logic [15:0] o);
  for (genvar i = 0; i < 1; i++) begin : g assign o = Cfg.XLEN'(a); end
endmodule
