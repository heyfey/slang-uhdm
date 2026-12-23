// rank 17: the imported struct is also used (by its scoped name) in the module.
package a;
  typedef struct packed { logic [1:0] x; logic [9:0] y; } t;
endpackage
package b;
  import a::*;
  typedef logic [11:0] t;
endpackage
module dut (input logic [11:0] i, output logic [11:0] o);
  b::t v;
  a::t w;
  assign v = i;
  assign w = i;
  assign o = v ^ w;
endmodule
