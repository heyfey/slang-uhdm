package p;
  parameter int A = 1;
`include "a.vh"
  parameter int E = 5;
endpackage
module top;
  import p::*;
  logic [A+B+C+D+E:0] v;
endmodule
