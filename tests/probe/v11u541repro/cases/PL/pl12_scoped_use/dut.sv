package a;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } t;
endpackage
package b;
  import a::*;
  typedef logic [9:0] t;
endpackage
module dut (input b::t i, output b::t o, output a::t o2);
  assign o = i;
  assign o2 = a::t'(i[3:0]);
endmodule
