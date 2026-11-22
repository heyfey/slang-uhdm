// v11u506 VD/d12_localparam_struct: attack grid of pass 506 (dotted base is module localparam struct).
// The grid and its README: tools/probe/v11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  localparam cp::cfg_t L = '{XLEN: 32'd5, VLEN: 32'd3};
  assign o = L.XLEN'(a);
endmodule
