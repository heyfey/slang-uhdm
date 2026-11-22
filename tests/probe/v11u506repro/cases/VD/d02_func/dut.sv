// v11u506 VD/d02_func: attack grid of pass 506 (d02_func).
// The grid and its README: tools/probe/v11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
module dut #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (input logic clk, input logic [15:0] a, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x); return Cfg.VLEN'(x); endfunction
  assign o = f(a);
endmodule
