package a;
  typedef struct packed { logic [2:0] x; logic y; } s_t;
endpackage
package b;
  localparam a::s_t Z = '{x: 3'd5, y: 1'b0};
endpackage
module top(output logic [7:0] o);
  a::s_t v [2];
  always_comb v = '{default: b::Z};
  assign o = {v[1], v[0]};
endmodule
