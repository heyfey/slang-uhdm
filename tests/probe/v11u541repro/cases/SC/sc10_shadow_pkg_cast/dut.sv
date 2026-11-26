package a;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } t;
endpackage
package pk;
  import a::*;
  typedef logic [2:0] t;
endpackage
module dut (input logic [7:0] a, output logic [2:0] o);
  assign o = pk::t'(a);
endmodule
