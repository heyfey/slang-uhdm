// v11u506 VD/d17_genif_func: attack grid of pass 506 (dotted in function inside generate-if).
// The grid and its README: tools/probe/v11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
module dut2 #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (input logic [15:0] a, output logic [15:0] o);
  if (Cfg.VLEN > 1) begin : g
    always_comb o = Cfg.VLEN'(a) + 1;
  end
endmodule
module dut (input logic [15:0] a, output logic [15:0] o);
  dut2 #(.Cfg('{XLEN: 32'd8, VLEN: 32'd6})) u (.a(a), .o(o));
endmodule
