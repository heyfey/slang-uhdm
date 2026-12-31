package p;
  parameter int A = 1;
`include "pp.vh"
  parameter int C = 3;
endpackage
module top;
  import p::*;
  logic [A+B+C:0] v;
endmodule
