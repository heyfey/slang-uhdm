package a;
  typedef struct packed { logic [1:0] x; logic [5:0] y; } t;
endpackage
package b;
  typedef logic [7:0] t;
  import a::*;
  typedef struct packed { t f; logic g; } u;
endpackage
module dut import b::*; (input logic [8:0] i, output logic [7:0] o);
  u v;
  assign v = i;
  assign o = v.f;
endmodule
