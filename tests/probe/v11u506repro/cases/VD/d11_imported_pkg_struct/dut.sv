// v11u506 VD/d11_imported_pkg_struct: attack grid of pass 506 (dotted base is imported package localparam).
// The grid and its README: tools/probe/v11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
module dut import cp::*; (input logic [15:0] a, output logic [15:0] o);
  assign o = DefaultCfg.XLEN'(a);
endmodule
