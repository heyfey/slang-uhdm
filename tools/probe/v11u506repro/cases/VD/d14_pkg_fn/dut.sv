// v11u506 VD/d14_pkg_fn: attack grid of pass 506 (dotted in a package function).
// The grid and its README: tools/probe/v11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
  function automatic logic [15:0] f(input logic [15:0] x); return DefaultCfg.XLEN'(x); endfunction
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  assign o = cp::f(a);
endmodule
