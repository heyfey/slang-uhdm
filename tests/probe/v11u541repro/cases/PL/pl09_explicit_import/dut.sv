package a;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } t;
endpackage
package b;
  import a::*;
  typedef logic [9:0] t;
endpackage
module dut (input logic [9:0] i, output logic [9:0] o);
  import b::t;
  t v;
  assign v = i;
  assign o = v;
endmodule
