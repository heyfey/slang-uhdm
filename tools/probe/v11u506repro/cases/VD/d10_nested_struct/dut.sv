// v11u506 VD/d10_nested_struct: attack grid of pass 506 (three-level dotted cast).
// The grid and its README: tools/probe/v11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned M; } in_t;
  typedef struct packed { in_t sub; int unsigned N; } cfg_t;
  localparam cfg_t DefaultCfg = '{sub: '{M: 32'd6}, N: 32'd4};
endpackage
module dut #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (input logic [15:0] a, output logic [15:0] o);
  assign o = Cfg.sub.M'(a);
endmodule
