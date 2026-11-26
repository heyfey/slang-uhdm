package a;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } t;
endpackage
package a2;
  typedef enum logic [2:0] { E0, E1 } t;
endpackage
package b;
  import a::*;
  import a2::*;
  typedef logic [5:0] t;
endpackage
module dut import b::*; (input t i, output t o);
  assign o = i;
endmodule
