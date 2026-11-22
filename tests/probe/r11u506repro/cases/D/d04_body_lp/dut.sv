// r11u506 D/d04: struct-member size cast by a body localparam struct
// The grid and its README: tools/probe/r11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  localparam cp::cfg_t Cfg = '{XLEN: 32'd8, VLEN: 32'd4};
  assign o = Cfg.XLEN'(a);
endmodule
