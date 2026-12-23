package a;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } t;
endpackage
package b;
  import a::*;
  typedef logic [4:0] t5;
  typedef t5 tt;
endpackage
package c;
  import b::*;
  typedef logic [1:0] k;
endpackage
module dut import c::*; (input k i, output k o);
  assign o = i;
endmodule
