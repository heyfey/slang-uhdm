// rank 17: as r01, the local typedef is not used by anything else.
package a;
  typedef struct packed { logic [1:0] x; logic [9:0] y; } t;
endpackage
package b;
  import a::*;
  typedef logic [11:0] t;
endpackage
module dut import b::*; (input logic [11:0] i, output logic [11:0] o);
  t v;
  assign v = i;
  assign o = v;
endmodule
