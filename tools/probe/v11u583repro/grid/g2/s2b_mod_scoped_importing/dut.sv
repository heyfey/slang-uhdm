package cfgpkg;
  typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
  localparam geom_t BASE = '{width: 12, depth: 9};
endpackage
module child import cfgpkg::*; (output logic [31:0] o);
  localparam cfgpkg::geom_t DER = '{width: cfgpkg::BASE.width, depth: 4};
  assign o = DER.depth;
endmodule
module top(output logic [31:0] o);
  child u1(.o(o));
endmodule
