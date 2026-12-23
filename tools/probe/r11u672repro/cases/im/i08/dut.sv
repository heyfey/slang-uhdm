package p;
  parameter int A = 3;
endpackage
module top(output int o);
  import p::*;
  parameter int P = A;
  assign o = P;
endmodule
