package p;
  parameter logic [7:0] A = 3'h1;
endpackage
module top(output int o);
  import p::*;
  parameter P = A;
  assign o = P;
endmodule
