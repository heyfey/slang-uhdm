package p;
  parameter int A = 0;
`include "inc.vh"
  parameter int B = 0;
  `DECL(C)
  parameter int D = 0;
endpackage
module top;
  import p::*;
  logic [A+I1+B+C+D:0] v;
endmodule
