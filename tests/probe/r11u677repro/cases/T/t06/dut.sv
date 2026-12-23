package p;
  parameter int A = 5;
endpackage
module top(output int o);
  import p::*;
  parameter P = A;
  assign o = P;
endmodule
