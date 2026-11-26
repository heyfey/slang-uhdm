// rank 17 control: two packages declare the same typedef name, no import between them.
package a;
  typedef struct packed { logic [1:0] x; logic [9:0] y; } t;
endpackage
package b;
  typedef logic [11:0] t;
endpackage
module dut (input logic [11:0] i, output logic [11:0] o);
  b::t v;
  a::t w;
  assign v = i;
  assign w = i;
  assign o = v ^ w;
endmodule
