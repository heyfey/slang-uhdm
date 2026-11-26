package a;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } t;
endpackage
package b;
  import a::*;
  typedef logic [6:0] t;
endpackage
package c;
  import b::*;
  typedef struct packed { b::t f; logic g; } u;
endpackage
module dut import c::*; (input u i, output logic [6:0] o);
  assign o = i.f;
endmodule
