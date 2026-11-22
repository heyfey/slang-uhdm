// v11u506 VX/x02_gen_struct_lp: attack grid of pass 506 (dotted cast by a generate-local struct localparam).
// The grid and its README: tools/probe/v11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  if (1) begin : g
    localparam cp::cfg_t L = '{XLEN: 32'd5, VLEN: 32'd3};
    assign o = L.XLEN'(a);
  end
endmodule
