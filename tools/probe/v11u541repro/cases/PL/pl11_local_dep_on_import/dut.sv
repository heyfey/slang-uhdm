package a;
  localparam int W = 5;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } t;
endpackage
package b;
  import a::*;
  typedef logic [W-1:0] t;
  typedef struct packed { t lo; t hi; } pair_t;
endpackage
module dut import b::*; (input pair_t i, output t o);
  assign o = i.lo ^ i.hi;
endmodule
