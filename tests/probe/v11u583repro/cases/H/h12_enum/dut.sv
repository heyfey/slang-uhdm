package cfgpkg;
  typedef enum logic [3:0] {W0, W12 = 12} wenum_t;
  typedef struct packed { wenum_t width; int unsigned depth; } geom_t;
  localparam geom_t BASE = '{width: W12, depth: 9};
  localparam geom_t DER = '{width: BASE.width, depth: 4};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.depth;
endmodule
