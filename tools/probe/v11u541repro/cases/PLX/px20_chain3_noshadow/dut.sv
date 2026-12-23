package a;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } t;
  typedef logic [2:0] w;
endpackage
package b;
  import a::*;
  typedef w ww;
endpackage
package c;
  import b::*;
  typedef logic [6:0] t7;
endpackage
module dut import c::*; (input t7 i, output t7 o);
  assign o = i;
endmodule
