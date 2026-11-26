package a;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } t;
  typedef logic [2:0] k;
endpackage
package b;
  import a::*;
  typedef logic [9:0] t;
endpackage
module dut import a::*; import b::*; (input k i, output k o);
  assign o = i;
endmodule
