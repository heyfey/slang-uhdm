package otherpkg;
  localparam int unsigned UNUSED = 1;
endpackage
package cfgpkg;
  import otherpkg::*;
  typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
  localparam geom_t BASE = '{width: 12, depth: 9};
  localparam geom_t DER = '{width: BASE.width, depth: 4};
endpackage
module top(output logic [31:0] o);
  assign o = cfgpkg::DER.depth;
endmodule
