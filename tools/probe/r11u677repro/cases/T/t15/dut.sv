package p;
  parameter A = 3'h1;
endpackage
module top(output int o);
  import p::*;
  parameter P = A;
  assign o = P;
endmodule
