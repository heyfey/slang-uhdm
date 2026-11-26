package a;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } t;
endpackage
package b;
  import a::*;
  typedef logic [9:0] t;
endpackage
import b::*;
module dut (input t i, output t o);
  assign o = i;
endmodule
