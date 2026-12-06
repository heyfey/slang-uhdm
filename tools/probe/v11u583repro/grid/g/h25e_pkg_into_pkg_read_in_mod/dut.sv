package basepkg;
  typedef struct packed { int unsigned width; int unsigned depth; } geom_t;
  localparam geom_t BASE = '{width: 12, depth: 9};
endpackage
module child import basepkg::*; #(parameter geom_t DER = '{width: BASE.width, depth: 4})(output logic [31:0] o);
  assign o = DER.depth;
endmodule
module top(output logic [31:0] o, output logic [31:0] p);
  child u1(.o(o));
  child u2(.o(p));
endmodule
