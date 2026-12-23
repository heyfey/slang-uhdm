package cfgpkg;
  typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
  localparam geom_t BASE = '{width: 12, depth: 9};
  localparam geom_t DER = '{width: BASE.width, depth: BASE.width};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.depth;
endmodule
