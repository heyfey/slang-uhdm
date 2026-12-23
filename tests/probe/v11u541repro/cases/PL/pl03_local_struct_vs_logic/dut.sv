package a;
  typedef logic [3:0] t;
endpackage
package b;
  import a::*;
  typedef struct packed { logic [2:0] p; logic q; } t;
endpackage
module dut import b::*; (input t i, output logic [2:0] o);
  assign o = i.p;
endmodule
