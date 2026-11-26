package a;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } t;
endpackage
package b;
  import a::*;
  typedef enum logic [1:0] { P0, P1, P2 } t;
  localparam t DEF = P1;
endpackage
module dut import b::*; (input logic [1:0] i, output logic [1:0] o);
  t v;
  assign v = t'(i);
  assign o = (v == DEF) ? 2'd3 : v;
endmodule
