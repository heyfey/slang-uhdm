package cfgpkg;
  typedef struct packed { int unsigned width; int unsigned depth; logic [63:0] pad; } geom_t;
  localparam geom_t BASE = '{width: 32'sd12, depth: 9, pad: 0};
  localparam geom_t DER = '{width: BASE.width, depth: 4, pad: 0};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.depth;
endmodule
