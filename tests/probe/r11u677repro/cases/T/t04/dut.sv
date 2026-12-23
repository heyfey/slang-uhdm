package p;
  parameter A = 1;
endpackage
module top(output int o);
  import p::*;
  parameter P = A;
  assign o = P;
endmodule
