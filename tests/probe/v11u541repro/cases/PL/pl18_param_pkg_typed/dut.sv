package a;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } t;
endpackage
package b;
  import a::*;
  typedef logic [5:0] t;
  parameter t P = 6'h2a;
endpackage
module dut (output logic [5:0] o);
  assign o = b::P;
endmodule
