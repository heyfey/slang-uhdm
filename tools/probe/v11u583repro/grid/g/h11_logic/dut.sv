package cfgpkg;
  typedef struct packed { logic [15:0] width; int unsigned depth; } geom_t;
  localparam geom_t BASE = '{width: 16'd12, depth: 9};
  localparam geom_t DER = '{width: BASE.width, depth: 4};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.depth;
endmodule
