package cfgpkg;
  typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
  localparam int unsigned K = 6;
  localparam geom_t BASE = '{width: K * 2, depth: 9};
  localparam geom_t DER = '{width: BASE.width, depth: 4};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.depth;
endmodule
