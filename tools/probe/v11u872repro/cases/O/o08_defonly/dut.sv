package p;
  parameter int A = 0;
`include "def.vh"
  parameter int B = `V;
endpackage
module top;
  import p::*;
  logic [A+B:0] v;
endmodule
